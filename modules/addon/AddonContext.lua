local _, LIB = ...

-- Localization
local L = LIB.Localization
local slashHelpLocalization = LIB.SlashHelpLocalization

-- Current module
local AddonContextMixin = {}

-- Module imports
local Errors = LIB.Internal.Errors
local AddonLauncher = LIB.Internal.AddonLauncher
local profileDefaults = ArcaneWizardLibrary.PROFILE_DEFAULTS
local debugHistoryLimit = LIB.CommonData.debugHistoryLimit

-- Variables
local addonContexts = {}
local addonOptions = {}
local debugClockOffsetMs = nil

-----------------------
--- Local Functions ---
-----------------------

local function PrintChatMessage(addonName, message)
	local prefix = NORMAL_FONT_COLOR:WrapTextInColorCode(addonName .. ": ")
	DEFAULT_CHAT_FRAME:AddMessage(prefix .. message)
end

local function SampleDebugClock()
	local seconds = time()
	local ticksMs = math.floor(GetTimePreciseSec() * 1000)
	local minimumOffsetMs = seconds * 1000 - ticksMs

	if not debugClockOffsetMs or debugClockOffsetMs < minimumOffsetMs
		or debugClockOffsetMs >= minimumOffsetMs + 1000 then
		debugClockOffsetMs = minimumOffsetMs
	end

	return seconds, debugClockOffsetMs - minimumOffsetMs
end

local function GetDebugTimestamp()
	local firstSample = debugClockOffsetMs == nil
	local seconds, milliseconds = SampleDebugClock()

	if firstSample then
		C_Timer.NewTicker(0.01, function(ticker)
			if SampleDebugClock() ~= seconds then
				ticker:Cancel()
			end
		end, 110)
	end

	return date("[%Y-%m-%d %H:%M:%S", seconds) .. (".%03d] "):format(milliseconds)
end

local function GetDebugHistory(addonName)
	if type(ArcaneWizardLibrary_DebugHistory) ~= "table" then return end

	local history = ArcaneWizardLibrary_DebugHistory[addonName]

	if type(history) == "table" and type(history.last) == "number" and history.last >= 1
		and history.last <= debugHistoryLimit and history.last % 1 == 0 then
		return history
	end
end

local function RecordDebugMessage(addonName, message)
	if issecretvalue and issecretvalue(message) then return end

	local history = GetDebugHistory(addonName)

	if not history then
		if type(ArcaneWizardLibrary_DebugHistory) ~= "table" then
			ArcaneWizardLibrary_DebugHistory = {}
		end

		history = {last = 0}
		ArcaneWizardLibrary_DebugHistory[addonName] = history
	end

	local slot = history.last % debugHistoryLimit + 1
	local line = GetDebugTimestamp() .. message

	if history[slot] and not history[debugHistoryLimit] then
		table.insert(history, slot, line)
	else
		history[slot] = line
	end

	history.last = slot
end

local function GetOptions(context)
	local options = addonOptions[context]
	Errors:Assert(options, context.name, "GetOptions", "Options are not initialized.")

	return options
end

local function EnsureOptionsTable(parent, key, defaults)
	if type(parent[key]) == "table" then return false end

	parent[key] = defaults and ArcaneWizardLibrary.Utils:CopyTable(defaults) or {}

	return true
end

local function SyncOptions(target, defaults, reservedKey)
	for key in pairs(target) do
		if key ~= reservedKey and defaults[key] == nil then
			target[key] = nil
		end
	end

	for key, value in pairs(defaults) do
		if key ~= reservedKey then
			if type(target[key]) ~= type(value) then
				target[key] = type(value) == "table" and ArcaneWizardLibrary.Utils:CopyTable(value) or value
			elseif type(value) == "table" then
				SyncOptions(target[key], value)
			end
		end
	end
end

local function CreateAddonContext(addonName)
	if addonContexts[addonName] then
		return addonContexts[addonName]
	end

	local context = {
		name = addonName,
		version = C_AddOns.GetAddOnMetadata(addonName, "Version"),
		buildDate = C_AddOns.GetAddOnMetadata(addonName, "X-BuildDate"),
		mediaPath = "Interface\\AddOns\\" .. addonName .. "\\assets\\"
	}

	setmetatable(context, {__index = AddonContextMixin})
	addonContexts[addonName] = context

	return context
end

--------------------------
--- Internal Functions ---
--------------------------

function LIB.Internal.GetActiveProfileText(addon)
	if not addonOptions[addon] or addon.initializationAborted then return end

	local strings = slashHelpLocalization and slashHelpLocalization[addon.name] or L
	local mode = addon:IsAccountProfile() and strings["settings.profiles.mode.account"]
		or strings["settings.profiles.mode.character"]

	return strings["settings.profiles.profile-mode"] .. ": " .. mode
end

function LIB.Internal.GetVersionInfo(addonName, strings, addonLabel)
	local AWL = ArcaneWizardLibrary
	local gameVersion = strings["settings.about.game-version.value"]:format(
		AWL.GAME_VERSION, AWL.GAME_BUILD, AWL.GAME_FLAVOR
	)

	return strings["debug.history.header"]:format(
		addonLabel or addonName, C_AddOns.GetAddOnMetadata(addonName, "Version") or "?",
		AWL.ADDON_VERSION or "?", AWL.ADDON_REVISION, gameVersion
	)
end

function LIB.Internal.GetDebugHistoryText(addonName)
	local history = GetDebugHistory(addonName)

	if not history then
		return ""
	end

	local lines = {}

	for offset = 0, debugHistoryLimit - 1 do
		local slot = (history.last - 1 - offset) % debugHistoryLimit + 1
		local line = history[slot]

		if type(line) == "string" then
			lines[#lines + 1] = line
		end
	end

	return table.concat(lines, "\n")
end

-------------------------
--- Addon Context API ---
-------------------------

--- Returns the addon media path or a file path below it.
---
--- @param fileName string|nil The optional file name relative to the addon media path.
---
--- @return string path The addon media path or the requested file path.
function AddonContextMixin:GetMediaPath(fileName)
	return self.mediaPath .. (fileName or "")
end

--- Prints a debug message and retains it in the addon's bounded history.
---
--- @param msg any The message or format string to print.
--- @param ... any Optional format values; non-string, non-number values are converted to text.
function AddonContextMixin:PrintDebug(msg, ...)
	local argumentCount = select("#", ...)

	if argumentCount > 0 then
		local arguments = {...}

		for index = 1, argumentCount do
			local value = arguments[index]

			if type(value) ~= "string" and type(value) ~= "number" then
				arguments[index] = tostring(value)
			end
		end

		msg = string.format(msg, unpack(arguments, 1, argumentCount))
	end

	local prefix = ORANGE_FONT_COLOR:WrapTextInColorCode(self.name .. " (Debug): ")
	local message = tostring(msg)
	DEFAULT_CHAT_FRAME:AddMessage(prefix .. message)
	RecordDebugMessage(self.name, message)
end

--- Prints the available slash commands or a hint to use the help command.
---
--- @param alias string The addon's primary slash command, including the leading slash.
--- @param subcommands string[]|nil Additional supported commands, or nil to print only the help hint.
function AddonContextMixin:PrintSlashHelp(alias, subcommands)
	local strings = slashHelpLocalization and slashHelpLocalization[self.name] or L
	local help = alias .. " help"
	local message = nil

	if subcommands then
		local commands = {alias, help}

		for _, command in ipairs(subcommands) do
			commands[#commands + 1] = alias .. " " .. command
		end

		message = strings["chat.slash.help"]:format(table.concat(commands, ", "))
	else
		message = strings["chat.slash.unknown"]:format(help)
	end

	PrintChatMessage(self.name, message)
end

--- Prints the addon, library and game versions in chat.
function AddonContextMixin:PrintVersion()
	local strings = slashHelpLocalization and slashHelpLocalization[self.name] or L
	local info = LIB.Internal.GetVersionInfo(self.name, strings, strings["settings.about.addon-version"])
	PrintChatMessage(self.name, (info:gsub("\n", " - ")))
end

--- Prints the active profile without changing the character's settings.
function AddonContextMixin:PrintActiveProfile()
	local profile = LIB.Internal.GetActiveProfileText(self)

	if profile then
		PrintChatMessage(self.name, profile)
	end
end

--- Initializes GUID-based options after SavedVariables have loaded.
--- Recreates missing or invalid profile tables from independent copies of the defaults.
--- On addon version changes, fills defaults and removes obsolete keys from global settings and all profiles.
--- cleanedOptions reports whether existing option tables were synchronized.
---
--- @param config table databaseName, defaults; optional globalDefaults, requireCharacterRealmKey and onOpenSettings.
---
--- @return table|nil result Active settings, global settings and profile metadata; nil if the required identity is unavailable.
function AddonContextMixin:InitializeOptions(config)
	local Utils = ArcaneWizardLibrary.Utils
	local characterGUID = Utils:GetCharacterGUID()

	if not characterGUID or config.requireCharacterRealmKey and not Utils:GetCharacterRealmKey() then
		addonOptions[self] = nil

		return nil
	end

	local cleanedOptions = false
	local defaults = config.defaults
	local globalDefaults = config.globalDefaults or {}

	EnsureOptionsTable(_G, config.databaseName)
	local database = _G[config.databaseName]
	local createdAccount = EnsureOptionsTable(database, "account", defaults)
	local createdGlobal = EnsureOptionsTable(database, "global", globalDefaults)
	local versionChanged = self.version and (createdGlobal or database.global.version ~= self.version)

	EnsureOptionsTable(database, "profiles")
	EnsureOptionsTable(database, "profileKeys")
	local createdProfile = EnsureOptionsTable(database.profiles, characterGUID, defaults)
	local createdProfileKey = EnsureOptionsTable(database.profileKeys, characterGUID, profileDefaults)

	if versionChanged then
		if not createdGlobal then
			SyncOptions(database.global, globalDefaults, "version")
			cleanedOptions = true
		end

		if not createdAccount then
			SyncOptions(database.account, defaults)
			cleanedOptions = true
		end

		for guid, profile in pairs(database.profiles) do
			if EnsureOptionsTable(database.profiles, guid, defaults) then
				cleanedOptions = true
			elseif guid ~= characterGUID or not createdProfile then
				SyncOptions(profile, defaults)
				cleanedOptions = true
			end
		end
	end

	local profileKey = database.profileKeys[characterGUID]

	for key, default in pairs(profileDefaults) do
		if type(profileKey[key]) ~= type(default) then
			profileKey[key] = default
		end
	end

	addonOptions[self] = {
		database = database,
		characterGUID = characterGUID,
		onOpenSettings = config.onOpenSettings
	}

	local useAccountProfile = profileKey["use-account"]

	if self.version then
		database.global.version = self.version
	end

	return {
		characterGUID = characterGUID,
		createdProfile = createdProfile,
		createdProfileKey = createdProfileKey,
		cleanedOptions = cleanedOptions,
		activeProfile = useAccountProfile and "account" or "character",
		settings = useAccountProfile and database.account or database.profiles[characterGUID],
		global = database.global
	}
end

--- Returns whether the current character uses account settings.
---
--- @return boolean useAccountProfile Whether the account profile is selected.
function AddonContextMixin:IsAccountProfile()
	local options = GetOptions(self)

	return options.database.profileKeys[options.characterGUID]["use-account"]
end

--- Opens settings if requested; clears the request only on success.
---
--- @return boolean opened Whether settings were opened.
function AddonContextMixin:OpenSettingsOnLoading()
	local options = GetOptions(self)
	local profileKey = options.database.profileKeys[options.characterGUID]

	if not profileKey["open-settings"] then
		return false
	end

	local opened = nil

	if options.onOpenSettings then
		opened = options.onOpenSettings()
	else
		opened = self:OpenCategory()
	end

	if not opened then
		return false
	end

	profileKey["open-settings"] = false

	return true
end

--- Switches the profile selection and requests settings to reopen after the caller reloads the UI.
function AddonContextMixin:ToggleProfileMode()
	local options = GetOptions(self)
	local profileKey = options.database.profileKeys[options.characterGUID]

	profileKey["use-account"] = not profileKey["use-account"]
	profileKey["open-settings"] = true
end

--- Clears all character profiles and selections, preserving account and global settings.
--- Requests settings to reopen after the caller reloads the UI.
function AddonContextMixin:ResetAllCharacterProfiles()
	local options = GetOptions(self)
	local database = options.database

	database.profiles = {}
	database.profileKeys = {}
	database.profileKeys[options.characterGUID] = ArcaneWizardLibrary.Utils:CopyTable(profileDefaults)
	database.profileKeys[options.characterGUID]["open-settings"] = true
end

--- Stores the settings category ID.
---
--- @param categoryId number The settings category ID.
function AddonContextMixin:SetMainCategoryId(categoryId)
	self.mainCategoryId = categoryId
end

--- Opens the settings category registered with SetMainCategoryId.
---
--- @return boolean opened False during combat or after initialization was aborted.
function AddonContextMixin:OpenCategory()
	if self.initializationAborted then
		return false
	end

	local categoryId = self.mainCategoryId

	assert(
		categoryId,
		Errors:Format(self.name, "OpenCategory", "No options category ID has been defined. The options menu cannot be opened.")
	)

	if not InCombatLockdown() then
		Settings.OpenToCategory(categoryId)

		return true
	end

	return false
end

--- Stops the startup event frame and blocks launcher actions until reload.
--- Does not unload Lua files or disable the addon.
---
--- @param frame Frame The addon's startup event frame.
--- @param reason string|nil The reason to report when a specific startup requirement is missing.
function AddonContextMixin:AbortInitialization(frame, reason)
	self.initializationAborted = true
	frame:UnregisterAllEvents()
	frame:SetScript("OnEvent", nil)

	geterrorhandler()(Errors:Format(
		self.name,
		"AbortInitialization",
		reason or "Startup aborted because the player GUID, name or realm is unavailable."
	))
end

--- Registers or refreshes the addon's minimap button.
---
--- @param config table|nil Optional db, iconFileName, tooltip and onLeftClick settings.
---
--- @return table minimapButton The LibDBIcon instance.
function AddonContextMixin:RegisterMinimapButton(config)
	return AddonLauncher:RegisterMinimapButton(self, config)
end

--- Maps a visibility checkbox to the inverse hide flag used by LibDBIcon.
---
--- @param db table The active profile's minimap button settings.
--- @param minimapButton table The LibDBIcon instance returned by RegisterMinimapButton.
---
--- @return table proxy The checkbox variable table for the hide key.
function AddonContextMixin:CreateMinimapButtonProxy(db, minimapButton)
	return setmetatable({}, {
		__index = function(_, key)
			if key == "hide" then
				return not db.hide
			end
		end,
		__newindex = function(_, key, visible)
			if key ~= "hide" then return end

			db.hide = not visible

			if visible then
				minimapButton:Show(self.name)
			else
				minimapButton:Hide(self.name)
			end
		end
	})
end

--- Creates the addon's compartment handlers.
---
--- @param config table|nil Optional tooltip and onLeftClick settings.
---
--- @return table handlers The OnEnter, OnLeave and OnClick handlers.
function AddonContextMixin:CreateCompartmentHandlers(config)
	return AddonLauncher:CreateCompartmentHandlers(self, config)
end

------------------------
--- Public Functions ---
------------------------

--- Creates an addon context.
---
--- @param addonName string The addon name.
---
--- @return ArcaneWizardLibraryAddon context The addon context.
function ArcaneWizardLibrary:NewAddon(addonName)
	assert(
		type(addonName) == "string" and addonName ~= "",
		Errors:Format(addonName, "NewAddon", "No addon name has been defined.")
	)

	return CreateAddonContext(addonName)
end

--- Returns a registered addon context.
---
--- @param addonName string The addon name.
---
--- @return ArcaneWizardLibraryAddon context The registered addon context.
function ArcaneWizardLibrary:GetAddon(addonName)
	local context = addonContexts[addonName]

	assert(context, Errors:Format(addonName, "GetAddon", "The addon context is not initialized."))

	return context
end

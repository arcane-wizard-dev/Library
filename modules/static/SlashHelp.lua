local _, LIB = ...

-- Library
local AWL = ArcaneWizardLibrary

-- Module imports
local HelpConfig = LIB.UIConfig.TextWindow
local ContentPadding = HelpConfig.contentPadding

-- Variables
local searchLowercase = {
	["Ä"] = "ä", ["Ö"] = "ö", ["Ü"] = "ü", ["ẞ"] = "ss", ["ß"] = "ss",
	["А"] = "а", ["Б"] = "б", ["В"] = "в", ["Г"] = "г", ["Д"] = "д", ["Е"] = "е", ["Ё"] = "ё", ["Ж"] = "ж",
	["З"] = "з", ["И"] = "и", ["Й"] = "й", ["К"] = "к", ["Л"] = "л", ["М"] = "м", ["Н"] = "н", ["О"] = "о",
	["П"] = "п", ["Р"] = "р", ["С"] = "с", ["Т"] = "т", ["У"] = "у", ["Ф"] = "ф", ["Х"] = "х", ["Ц"] = "ц",
	["Ч"] = "ч", ["Ш"] = "ш", ["Щ"] = "щ", ["Ъ"] = "ъ", ["Ы"] = "ы", ["Ь"] = "ь", ["Э"] = "э", ["Ю"] = "ю", ["Я"] = "я"
}

--------------
--- Frames ---
--------------

local HelpFrames = {}

-----------------------
--- Local Functions ---
-----------------------

local function NormalizeSearch(text)
	local normalized = text:gsub("[A-Z]+", string.lower)

	return (normalized:gsub("[\194-\244][\128-\191]*", searchLowercase))
end

local function AddSection(sections, area, title)
	local header = CreateFrame("Frame", nil, area.content, "ArcaneWizardLibrary_SettingsExpandTemplate")
	header.Button:ClearAllPoints()
	header.Button:SetAllPoints(header)
	header.Button.Text:SetText(title)

	local body = CreateFrame("Frame", nil, area.content)
	body:SetPoint("TOPLEFT", header, "BOTTOMLEFT", HelpConfig.indent, -HelpConfig.groupSpacing)
	body:Hide()

	local section = {header = header, body = body, entries = {}, expanded = false, searchTitle = NormalizeSearch(title)}
	sections[#sections + 1] = section

	return section
end

local function CreateLine(section, value, fontTemplate)
	local text = section.body:CreateFontString(nil, "OVERLAY", fontTemplate)
	text:SetJustifyH("LEFT")
	text:SetJustifyV("TOP")
	text:SetWordWrap(true)
	text:SetSpacing(HelpConfig.lineSpacing)

	text:SetText(value)
	return text
end

local function AddEntry(section, title, description, id)
	local displayTitle = title

	if id then
		local label = "[" .. id .. "]"
		displayTitle = "|c" .. HelpConfig.questionIdColor .. label .. "|r " .. title
		title = label .. " " .. title
	end

	section.entries[#section.entries + 1] = {
		title = CreateLine(section, displayTitle, "GameFontNormal"),
		description = CreateLine(section, description, "GameFontHighlight"),
		searchText = NormalizeSearch(title .. "\n" .. description)
	}
end

local function AddSharedSections(sections, area, strings)
	local profiles = AddSection(sections, area, strings["settings.profiles.section-header"])
	AddEntry(profiles, strings["help.profiles.mode.question"], strings["settings.profiles.help.mode"], "PRF-001")
	AddEntry(profiles, strings["help.profiles.switch.question"], strings["help.profiles.switch.answer"], "PRF-002")
	AddEntry(profiles, strings["help.profiles.delete.question"], strings["help.profiles.delete.answer"], "PRF-003")

	local troubleshooting = AddSection(sections, area, strings["help.troubleshooting"])
	local copyAnswer = strings["help.troubleshooting.copy.answer"]:format(
		strings["debug.history.button"],
		LIB.CommonData.debugHistoryLimit,
		strings["debug.history.select-all"]
	)
	AddEntry(troubleshooting, strings["help.troubleshooting.level.question"], strings["help.troubleshooting.level.answer"], "DBG-001")
	AddEntry(troubleshooting, strings["help.troubleshooting.copy.question"], copyAnswer, "DBG-002")
end

local function CreateSections(area, strings, aliases, extraCommands, questions)
	local sections = {}
	local faq

	for _, entry in ipairs(questions or {}) do
		if entry.available ~= false then
			if not faq then
				faq = AddSection(sections, area, strings["help.faq"])
			end

			AddEntry(faq, entry.question, entry.answer, entry.id)
		end
	end

	AddSharedSections(sections, area, strings)

	local commands = AddSection(sections, area, strings["help.commands"])
	AddEntry(commands, aliases[1], strings["help.settings"])

	for _, command in ipairs(extraCommands or {}) do
		local description = command.description or strings["help." .. command.name]
		AddEntry(commands, aliases[1] .. " " .. command.name, description)
	end

	AddEntry(commands, aliases[1] .. " changelog", strings["help.changelog"])
	AddEntry(commands, aliases[1] .. " help", strings["help.open"])

	return sections
end

local function FilterSections(sections, query)
	local found = false

	for _, section in ipairs(sections) do
		local showAll = query == "" or section.searchTitle:find(query, 1, true) ~= nil
		local hasMatches = false

		for _, entry in ipairs(section.entries) do
			local matches = showAll or entry.searchText:find(query, 1, true) ~= nil
			entry.title:SetShown(matches)
			entry.description:SetShown(matches)
			hasMatches = hasMatches or matches
		end

		section.header:SetShown(hasMatches)
		section.body:SetShown(hasMatches and (query ~= "" or section.expanded))
		found = found or hasMatches
	end

	return found
end

local function LayoutLine(text, body, width, offset)
	text:SetWidth(width)
	text:SetPoint("TOPLEFT", body, "TOPLEFT", 0, -offset)

	return offset + math.ceil(text:GetStringHeight())
end

local function LayoutSection(section, width, height)
	local header, body = section.header, section.body
	header:SetPoint("TOPLEFT", ContentPadding.x, -height)
	header:SetWidth(width)
	header:EvaluateVisibility(body:IsShown())
	height = height + header:GetHeight()

	if not body:IsShown() then
		return height + HelpConfig.bottomPadding
	end

	local textWidth = math.max(1, width - HelpConfig.indent)
	local offset = 0
	body:SetWidth(textWidth)

	for _, entry in ipairs(section.entries) do
		if entry.title:IsShown() then
			if offset > 0 then
				offset = offset + HelpConfig.groupSpacing
			end

			offset = LayoutLine(entry.title, body, textWidth, offset)
			offset = LayoutLine(entry.description, body, textWidth, offset + HelpConfig.lineSpacing)
		end
	end

	body:SetHeight(offset)

	return height + HelpConfig.groupSpacing + offset + HelpConfig.groupSpacing
end

local function CreateSearchInput(frame, area, placeholder, onTextChanged)
	local inset = HelpConfig.buttonInset
	local config = HelpConfig.helpSearch
	local input = AWL.Controls:CreateInput({
		parent = frame.content,
		width = frame:GetWidth() / 2 - HelpConfig.insets.right - inset - config.leftBorderOverhang,
		text = "",
		placeholder = placeholder,
		onTextChanged = onTextChanged
	})
	input:SetPoint("TOPRIGHT", frame.content, "TOPRIGHT", -inset, 0)
	input:SetTextInsets(config.textLeftInset, LIB.UIConfig.Control.input.textRightInset, 0, 0)
	input.Placeholder:SetPoint("LEFT", config.textLeftInset, 0)

	local icon = input:CreateTexture(nil, "OVERLAY")
	icon:SetAtlas(config.iconAtlas)
	icon:SetSize(config.iconSize, config.iconSize)
	icon:SetPoint("LEFT", config.iconX, config.iconY)

	area:SetPoint("TOPLEFT", frame.content, "TOPLEFT", inset, -input:GetHeight() - HelpConfig.groupSpacing)

	local function ClearSearch()
		input:ClearFocus()

		if input:GetText() ~= "" then
			input:SetText("")
		end
	end

	input:HookScript("OnEscapePressed", ClearSearch)
	frame:HookScript("OnHide", ClearSearch)
end

local function CreateHelpWindow(addonName, aliases, extraCommands, questions)
	local strings = LIB.SlashHelpLocalization and LIB.SlashHelpLocalization[addonName] or LIB.Localization
	local title = strings["help.title"]:format(addonName)
	local frame, area = LIB.Internal.CreateTextWindow(addonName, title, strings["window.close"])
	local introText = strings["help.intro"]:format(addonName)
	local intro = area.content:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	intro:SetPoint("TOPLEFT", ContentPadding.x, -ContentPadding.y)
	intro:SetJustifyH("LEFT")
	intro:SetWordWrap(true)
	intro:SetText(introText)

	local sections = CreateSections(area, strings, aliases, extraCommands, questions)
	local query = ""
	local previousScroll = 0

	local function UpdateLayout()
		local width = math.max(1, area.scrollFrame:GetWidth() - 2 * ContentPadding.x)
		local height = ContentPadding.y

		if intro:IsShown() then
			intro:SetWidth(width)
			height = height + math.ceil(intro:GetStringHeight()) + HelpConfig.introSpacing
		end

		for _, section in ipairs(sections) do
			if section.header:IsShown() then
				height = LayoutSection(section, width, height)
			end
		end

		area:SetContentHeight(height)
	end

	local function Search(text)
		local nextQuery = NormalizeSearch(text:match("^%s*(.-)%s*$"))

		if nextQuery == query then return end

		if query == "" then
			previousScroll = area:GetVerticalScroll()
		end

		query = nextQuery
		local found = FilterSections(sections, query)
		intro:SetText(found and introText or strings["help.search.empty"])
		intro:SetShown(query == "" or not found)
		UpdateLayout()
		area:SetVerticalScroll(query == "" and previousScroll or 0)
	end

	local function FinishLayout()
		frame:SetScript("OnUpdate", nil)
		UpdateLayout()
	end

	CreateSearchInput(frame, area, strings["help.search.placeholder"], Search)
	area.scrollFrame:HookScript("OnSizeChanged", UpdateLayout)

	for _, section in ipairs(sections) do
		local body = section.body
		section.header.Button:SetScript("OnClick", function()
			body:SetShown(not body:IsShown())

			if query == "" then
				section.expanded = body:IsShown()
			end

			UpdateLayout()
		end)
	end

	frame:SetScript("OnShow", function()
		UpdateLayout()
		area:ScrollToTop()
		frame:SetScript("OnUpdate", FinishLayout)
	end)

	return frame
end

------------------------
--- Public Functions ---
------------------------

--- Shows searchable addon FAQs, profile and troubleshooting help, and slash commands.
--- @param addonName string The addon whose help window to open.
--- @param aliases string[] Registered slash aliases, with the primary alias first.
--- @param extraCommands? ArcaneWizardLibrarySlashCommand[] Additional rows in display order.
--- @param questions? ArcaneWizardLibraryHelpQuestion[] Optional questions in display order.
--- @return ArcaneWizardLibraryWindowFrame frame The addon's help window.
function ArcaneWizardLibrary.Frames:OpenSlashHelp(addonName, aliases, extraCommands, questions)
	local frame = HelpFrames[addonName]

	if not frame then
		frame = CreateHelpWindow(addonName, aliases, extraCommands, questions)
		HelpFrames[addonName] = frame
	end

	frame:Show()

	return frame
end

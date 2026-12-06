local _, LIB = ...

-- Library
local AWL = ArcaneWizardLibrary

-- Module imports
local TextWindowConfig = LIB.UIConfig.TextWindow
local ContentPadding = TextWindowConfig.contentPadding

-----------------------
--- Local Functions ---
-----------------------

local function CreateHistoryViewer(addonName, strings)
	local title = strings["debug.history.title"]:format(addonName)
	local gameVersion = strings["settings.about.game-version.value"]:format(
		AWL.GAME_VERSION, AWL.GAME_BUILD, AWL.GAME_FLAVOR
	)
	local header = strings["debug.history.header"]:format(
		addonName, C_AddOns.GetAddOnMetadata(addonName, "Version") or "?",
		AWL.ADDON_VERSION or "?", AWL.ADDON_REVISION, gameVersion
	)
	local prefix = header .. "\n" .. string.rep("=", 32) .. "\n"
	local window, area = LIB.Internal.CreateTextWindow(addonName, title, strings["window.close"])
	local textBox = CreateFrame("EditBox", nil, area.content)
	textBox:SetAutoFocus(false)
	textBox:SetMultiLine(true)
	textBox:SetMaxLetters(0)
	textBox:EnableMouse(true)
	textBox:SetFontObject(GameFontHighlight)
	textBox:SetPoint("TOPLEFT", area.content, "TOPLEFT", ContentPadding.x, -ContentPadding.y)
	textBox:SetPoint("TOPRIGHT", area.content, "TOPRIGHT", -ContentPadding.x, -ContentPadding.y)

	local selectAllButton = AWL.Controls:CreateButton({
		parent = window,
		width = TextWindowConfig.selectAllButtonWidth,
		label = strings["debug.history.select-all"],
		onClick = function()
			textBox:SetFocus()
			textBox:HighlightText()
		end
	})
	selectAllButton:SetPoint("TOPLEFT", area, "BOTTOMLEFT", 0, -TextWindowConfig.buttonInset)

	local snapshot = ""
	textBox:SetScript("OnSizeChanged", function(_, _, height)
		area:SetContentHeight(math.ceil(height) + 2 * ContentPadding.y)
	end)
	textBox:SetScript("OnTextChanged", function(self, userInput)
		if userInput then
			self:SetText(snapshot)
		end
	end)
	textBox:SetScript("OnEscapePressed", function()
		window:Hide()
	end)
	window:SetScript("OnHide", function()
		textBox:ClearFocus()
	end)
	return function()
		local history = LIB.Internal.GetDebugHistoryText(addonName)

		if history == "" then
			history = strings["debug.history.empty"]
		end

		snapshot = prefix .. history
		window:Show()
		textBox:SetText(snapshot)
		textBox:SetCursorPosition(0)
		area:ScrollToTop()
	end
end

------------------------
--- Public Functions ---
------------------------

--- Adds a button that opens the addon's saved debug history, even when logging is disabled.
--- @param layout table The settings layout.
--- @param addonName string The addon whose messages to display.
function ArcaneWizardLibrary.Settings:AddDebugHistoryButton(layout, addonName)
	local strings = LIB.SlashHelpLocalization and LIB.SlashHelpLocalization[addonName] or LIB.Localization
	local showHistory = nil

	self:AddButton(layout, {
		name       = strings["debug.history.name"],
		buttonText = strings["debug.history.button"],
		tooltip    = strings["debug.history.tooltip"]:format(LIB.CommonData.debugHistoryLimit),
		onClick    = function()
			if not showHistory then
				showHistory = CreateHistoryViewer(addonName, strings)
			end

			showHistory()
		end
	})
end

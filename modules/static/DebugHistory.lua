local _, LIB = ...

-- Library
local AWL = ArcaneWizardLibrary

-- Module imports
local TextWindowConfig = LIB.UIConfig.TextWindow
local ContentPadding = TextWindowConfig.contentPadding

-- Variables
local historyViewers = {}

-----------------------
--- Local Functions ---
-----------------------

local function CreateHistoryViewer(addonName, strings)
	local title = strings["debug.history.title"]:format(addonName)
	local header = LIB.Internal.GetVersionInfo(addonName, strings)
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

--- Opens the saved debug history and refreshes its contents.
--- @param addonName string The addon whose messages to display.
function ArcaneWizardLibrary.Frames:OpenDebugHistory(addonName)
	local showHistory = historyViewers[addonName]

	if not showHistory then
		local strings = LIB.SlashHelpLocalization and LIB.SlashHelpLocalization[addonName] or LIB.Localization
		showHistory = CreateHistoryViewer(addonName, strings)
		historyViewers[addonName] = showHistory
	end

	showHistory()
end

--- Adds a button that opens the addon's saved debug history, even when logging is disabled.
--- @param layout table The settings layout.
--- @param addonName string The addon whose messages to display.
function ArcaneWizardLibrary.Settings:AddDebugHistoryButton(layout, addonName)
	local strings = LIB.SlashHelpLocalization and LIB.SlashHelpLocalization[addonName] or LIB.Localization

	self:AddButton(layout, {
		name       = strings["debug.history.name"],
		buttonText = strings["debug.history.button"],
		tooltip    = strings["debug.history.tooltip"]:format(LIB.CommonData.debugHistoryLimit),
		onClick    = function()
			AWL.Frames:OpenDebugHistory(addonName)
		end
	})
end

local _, LIB = ...

LIB.Localization = setmetatable({}, {
	__index=function(self, key)
		rawset(self, key, key)

		geterrorhandler()(LIB.CommonData.errorPrefix .. ": Missing entry for '" .. tostring(key) .. "'")

		return key
	end
})

local L = LIB.Localization

-- Slash Commands

L["chat.slash.help"] = "Available commands: %s"
L["chat.slash.unknown"] = "Unknown command. Type %s to open help."

-- Dialog

L["dialog.link.text"] = "To copy the link, press CTRL + C."

-- Debug History

L["debug.history.name"] = "Debug History"
L["debug.history.button"] = "Show Debug History"
L["debug.history.select-all"] = "Select All"
L["debug.history.tooltip"] = "Opens the last %d debug messages saved for this addon. Select text in the window to copy it."
L["debug.history.title"] = "%s – Debug History"
L["debug.history.header"] = "%s %s\nArcane Wizard: Library %s (revision %d)\nWorld of Warcraft %s"
L["debug.history.empty"] = "No debug messages recorded yet."

-- Help

L["help.button"] = "Help"
L["settings.help.name"] = "Using the Addon"
L["help.title"] = "%s – Help"
L["help.intro"] = "This window explains how to use %s and what each chat command does. Clicking a heading expands or collapses that section."
L["help.commands"] = "Chat Commands"
L["help.faq"] = "Frequently Asked Questions"
L["help.settings"] = "Opens the addon settings."
L["help.changelog"] = "Opens the changelog."
L["help.open"] = "Opens this help window."

-- Changelog

L["changelog.window.title"] = "%s - Changelog"
L["window.close"] = "Close"
L["settings.changelog.name"] = "Version Notes"
L["settings.changelog.button"] = "Changelog"
L["settings.changelog.tooltip"] = "Opens the changelog window."

-- Settings

L["settings.dropdown.no-selection"] = "No selection"
L["settings.defaults.confirm"] = "Do you want to reset all settings on this page to their default values?"

-- Profiles

L["settings.profiles.section-header"] = "Profiles"
L["settings.profiles.help.mode"] = "Characters using the account profile share this addon's settings. A character profile keeps separate settings for one character."
L["settings.profiles.help.switch"] = "Switching profiles affects only the current character. The interface reloads after confirmation."
L["settings.profiles.help.delete"] = "Deletes all character profiles for this addon after confirmation. All characters then use the account profile."
L["settings.profiles.profile-mode"] = "Active Profile"
L["settings.profiles.mode.account"] = "Account Profile"
L["settings.profiles.mode.character"] = "Character Profile"
L["settings.profiles.switch.name"] = "Switch Profile Type"
L["settings.profiles.switch.tooltip"] = "Switches between the account profile and character profile."
L["settings.profiles.switch.button.account-to-character"] = "Use Character Profile"
L["settings.profiles.switch.button.character-to-account"] = "Use Account Profile"
L["settings.profiles.switch.confirm.account-to-character"] = "This character will use its own character profile after this. This change requires a UI reload. Do you want to continue?"
L["settings.profiles.switch.confirm.character-to-account"] = "This character will use the account profile after this. This change requires a UI reload. Do you want to continue?"
L["settings.profiles.delete-character-profiles.name"] = "Delete Character Profiles"
L["settings.profiles.delete-character-profiles.button"] = "Delete Character Profiles"
L["settings.profiles.delete-character-profiles.tooltip"] = "Deletes all character profiles and sets all characters to the account profile."
L["settings.profiles.delete-character-profiles.confirm"] = "All character profiles will be deleted and all characters will use the account profile after this. Do you want to continue?"

-- About

L["settings.about"] = "About"
L["settings.about.game-version"] = "Game Version"
L["settings.about.game-version.value"] = "%s Build %s (%s)"
L["settings.about.addon-version"] = "Addon Version"
L["settings.about.lib-version"] = "Library Version"
L["settings.about.author"] = "Author"
L["settings.about.button-curseforge.name"] = "CurseForge Project Page"
L["settings.about.button-curseforge.tooltip"] = "Opens a popup window with a link to CurseForge."
L["settings.about.button-curseforge.button"] = "CurseForge"
L["settings.about.button-wago.name"] = "Wago Project Page"
L["settings.about.button-wago.tooltip"] = "Opens a popup window with a link to Wago."
L["settings.about.button-wago.button"] = "Wago"
L["settings.about.button-github.name"] = "Feedback & Bug Reports"
L["settings.about.button-github.tooltip"] = "Opens a popup window with a link to GitHub."
L["settings.about.button-github.button"] = "GitHub"

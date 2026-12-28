local _, LIB = ...

if GetLocale() ~= "deDE" then return end

local L = LIB.Localization

-- Slash Commands

L["chat.slash.help"] = "Verfügbare Befehle: %s"
L["chat.slash.unknown"] = "Unbekannter Befehl. %s öffnet die Hilfe."

-- Dialog

L["dialog.link.text"] = "Um den Link zu kopieren, drücke STRG + C."

-- Debug History

L["debug.history.name"] = "Debugverlauf"
L["debug.history.button"] = "Debugverlauf anzeigen"
L["debug.history.select-all"] = "Alles markieren"
L["debug.history.tooltip"] = "Öffnet die letzten %d gespeicherten Debugmeldungen dieses Addons. Text lässt sich im Fenster markieren und kopieren."
L["debug.history.title"] = "%s – Debugverlauf"
L["debug.history.header"] = "%s %s\nArcane Wizard: Library %s (Revision %d)\nWorld of Warcraft %s"
L["debug.history.empty"] = "Bisher wurden keine Debugmeldungen aufgezeichnet."

-- Help

L["help.button"] = "Hilfe"
L["settings.help.name"] = "Bedienung des Addons"
L["help.title"] = "%s – Hilfe"
L["help.intro"] = "Hier stehen Hinweise zur Bedienung von %s und kurze Erklärungen zu den verfügbaren Chatbefehlen. Ein Klick auf eine Überschrift klappt den Abschnitt auf oder zu."
L["help.search.placeholder"] = "Hilfe durchsuchen"
L["help.search.empty"] = "Keine passenden Einträge gefunden."
L["help.commands"] = "Chatbefehle"
L["help.faq"] = "Häufige Fragen"
L["help.settings"] = "Öffnet die Addon-Einstellungen."
L["help.log"] = "Öffnet den Debugverlauf."
L["help.version"] = "Zeigt die Versionen von Addon, Bibliothek und Spiel im Chat an."
L["help.profile"] = "Zeigt das aktive Profil im Chat an."
L["help.changelog"] = "Öffnet das Changelog."
L["help.open"] = "Öffnet das Hilfefenster."

L["help.profiles.mode.question"] = "Was ist der Unterschied zwischen Accountprofil und Charakterprofil?"
L["help.profiles.switch.question"] = "Gehen beim Profilwechsel Einstellungen verloren?"
L["help.profiles.switch.answer"] = "Nein. Beide Profile behalten ihre Einstellungen. Der Wechsel gilt nur für den aktuellen Charakter."
L["help.profiles.delete.question"] = "Was passiert beim Löschen der Charakterprofile?"
L["help.profiles.delete.answer"] = "Alle Charakterprofile dieses Addons werden gelöscht. Danach verwenden alle Charaktere wieder das Accountprofil. Dessen Einstellungen bleiben erhalten."

L["help.troubleshooting"] = "Fehlersuche"
L["help.troubleshooting.level.question"] = "Was ist der Unterschied zwischen den Debugstufen „Einfach“ und „Erweitert“?"
L["help.troubleshooting.level.answer"] = "„Einfach“ zeigt wichtige Meldungen zu den Abläufen des Addons. „Erweitert“ zeigt zusätzlich technische Details, die bei der Fehlersuche helfen."
L["help.troubleshooting.copy.question"] = "Wie lassen sich Debugmeldungen für einen Fehlerbericht kopieren?"
L["help.troubleshooting.copy.answer"] = "In den Addon-Einstellungen öffnet „%s“ die letzten %d gespeicherten Meldungen dieses Addons. Mit „%s“ und Strg+C lässt sich der gesamte Verlauf samt Versionsangaben kopieren."

-- Changelog

L["changelog.window.title"] = "%s - Changelog"
L["window.close"] = "Schließen"
L["settings.changelog.name"] = "Versionshinweise"
L["settings.changelog.button"] = "Changelog"
L["settings.changelog.tooltip"] = "Öffnet das Changelog-Fenster."

-- Settings

L["settings.dropdown.no-selection"] = "Keine Auswahl"
L["settings.defaults.confirm"] = "Möchtest du alle Einstellungen auf dieser Seite auf die Standardwerte zurücksetzen?"

-- Profiles

L["settings.profiles.section-header"] = "Profile"
L["settings.profiles.help.mode"] = "Charaktere mit Accountprofil nutzen dieselben Einstellungen für dieses Addon. Ein Charakterprofil enthält eigene Einstellungen für einen einzelnen Charakter."
L["settings.profiles.help.switch"] = "Der Wechsel gilt nur für den aktuellen Charakter. Nach der Bestätigung wird die Benutzeroberfläche neu geladen."
L["settings.profiles.help.delete"] = "Löscht nach Bestätigung alle Charakterprofile dieses Addons. Danach verwenden alle Charaktere wieder das Accountprofil."
L["settings.profiles.profile-mode"] = "Aktives Profil"
L["settings.profiles.mode.account"] = "Accountprofil"
L["settings.profiles.mode.character"] = "Charakterprofil"
L["settings.profiles.switch.name"] = "Profiltyp wechseln"
L["settings.profiles.switch.tooltip"] = "Wechselt zwischen Accountprofil und Charakterprofil."
L["settings.profiles.switch.button.account-to-character"] = "Charakterprofil nutzen"
L["settings.profiles.switch.button.character-to-account"] = "Accountprofil nutzen"
L["settings.profiles.switch.confirm.account-to-character"] = "Dieser Charakter nutzt danach ein eigenes Charakterprofil. Diese Änderung erfordert ein Neuladen der Benutzeroberfläche. Möchtest du fortfahren?"
L["settings.profiles.switch.confirm.character-to-account"] = "Dieser Charakter nutzt danach das Accountprofil. Diese Änderung erfordert ein Neuladen der Benutzeroberfläche. Möchtest du fortfahren?"
L["settings.profiles.delete-character-profiles.name"] = "Charakterprofile löschen"
L["settings.profiles.delete-character-profiles.button"] = "Charakterprofile löschen"
L["settings.profiles.delete-character-profiles.tooltip"] = "Löscht alle Charakterprofile und setzt alle Charaktere auf das Accountprofil."
L["settings.profiles.delete-character-profiles.confirm"] = "Alle Charakterprofile werden gelöscht und alle Charaktere nutzen danach das Accountprofil. Möchtest du fortfahren?"

-- About

L["settings.about"] = "Über das Addon"
L["settings.about.game-version"] = "Spielversion"
L["settings.about.game-version.value"] = "%s Build %s (%s)"
L["settings.about.addon-version"] = "Addonversion"
L["settings.about.lib-version"] = "Bibliotheksversion"
L["settings.about.author"] = "Autor"
L["settings.about.button-curseforge.name"] = "CurseForge-Projektseite"
L["settings.about.button-curseforge.tooltip"] = "Öffnet ein Popup-Fenster mit einem Link zu CurseForge."
L["settings.about.button-curseforge.button"] = "CurseForge"
L["settings.about.button-wago.name"] = "Wago-Projektseite"
L["settings.about.button-wago.tooltip"] = "Öffnet ein Popup-Fenster mit einem Link zu Wago."
L["settings.about.button-wago.button"] = "Wago"
L["settings.about.button-github.name"] = "Feedback & Fehlermeldungen"
L["settings.about.button-github.tooltip"] = "Öffnet ein Popup-Fenster mit einem Link zu GitHub."
L["settings.about.button-github.button"] = "GitHub"

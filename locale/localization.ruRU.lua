local _, LIB = ...

if GetLocale() ~= "ruRU" then return end

local L = LIB.Localization

-- Slash Commands

L["chat.slash.help"] = "Доступные команды: %s"
L["chat.slash.unknown"] = "Неизвестная команда. Введите %s, чтобы открыть справку."

-- Dialog

L["dialog.link.text"] = "Чтобы скопировать ссылку, нажмите CTRL + C."

-- Debug History

L["debug.history.name"] = "Журнал отладки"
L["debug.history.button"] = "Показать журнал"
L["debug.history.select-all"] = "Выделить всё"
L["debug.history.tooltip"] = "Открывает последние %d отладочных сообщений этого аддона. Текст в окне можно выделить и скопировать."
L["debug.history.title"] = "%s – Журнал отладки"
L["debug.history.header"] = "%s %s\nArcane Wizard: Library %s (ревизия %d)\nWorld of Warcraft %s"
L["debug.history.empty"] = "Отладочных сообщений пока нет."

-- Help

L["help.button"] = "Справка"
L["settings.help.name"] = "Использование аддона"
L["help.title"] = "%s – Справка"
L["help.intro"] = "Здесь собраны подсказки по использованию аддона %s и описания доступных команд чата. Щелчок по заголовку разворачивает или сворачивает раздел."
L["help.search.placeholder"] = "Поиск по справке"
L["help.search.empty"] = "По запросу ничего не найдено."
L["help.commands"] = "Команды чата"
L["help.faq"] = "Частые вопросы"
L["help.settings"] = "Открывает настройки аддона."
L["help.log"] = "Открывает журнал отладки."
L["help.version"] = "Показывает в чате версии аддона, библиотеки и игры."
L["help.profile"] = "Показывает в чате активный профиль."
L["help.changelog"] = "Открывает журнал изменений."
L["help.open"] = "Открывает это окно справки."

L["help.profiles.mode.question"] = "Чем профиль учётной записи отличается от профиля персонажа?"
L["help.profiles.switch.question"] = "Сбрасываются ли настройки при смене профиля?"
L["help.profiles.switch.answer"] = "Нет. Настройки обоих профилей сохраняются. Профиль меняется только у текущего персонажа."
L["help.profiles.delete.question"] = "Что произойдёт при удалении профилей персонажей?"
L["help.profiles.delete.answer"] = "Все профили персонажей этого аддона будут удалены. Все персонажи снова будут использовать профиль учётной записи. Его настройки сохранятся."

L["help.troubleshooting"] = "Устранение неполадок"
L["help.troubleshooting.level.question"] = "Чем отличаются уровни отладки «Базовый» и «Расширенный»?"
L["help.troubleshooting.level.answer"] = "На базовом уровне отображаются важные сообщения о работе аддона. На расширенном уровне также выводятся технические сведения, которые помогают найти причину неполадки."
L["help.troubleshooting.copy.question"] = "Как скопировать сообщения отладки для отчёта об ошибке?"
L["help.troubleshooting.copy.answer"] = "Кнопка «%s» в настройках аддона открывает последние %d сохранённых сообщений этого аддона. После нажатия кнопки «%s» сочетание клавиш Ctrl+C копирует весь журнал вместе со сведениями о версиях."

-- Changelog

L["changelog.window.title"] = "Журнал изменений - %s"
L["window.close"] = "Закрыть"
L["settings.changelog.name"] = "Примечания к версии"
L["settings.changelog.button"] = "Журнал изменений"
L["settings.changelog.tooltip"] = "Открывает окно журнала изменений."

-- Settings

L["settings.dropdown.no-selection"] = "Ничего не выбрано"
L["settings.defaults.confirm"] = "Сбросить все настройки на этой странице до значений по умолчанию?"

-- Profiles

L["settings.profiles.section-header"] = "Профили"
L["settings.profiles.help.mode"] = "Персонажи с профилем учётной записи используют общие настройки аддона. В профиле персонажа хранятся настройки только для этого персонажа."
L["settings.profiles.help.switch"] = "Профиль меняется только у текущего персонажа. После подтверждения интерфейс перезагружается."
L["settings.profiles.help.delete"] = "После подтверждения удаляет все профили персонажей этого аддона. Затем все персонажи используют профиль учётной записи."
L["settings.profiles.profile-mode"] = "Активный профиль"
L["settings.profiles.mode.account"] = "Профиль учётной записи"
L["settings.profiles.mode.character"] = "Профиль персонажа"
L["settings.profiles.switch.name"] = "Сменить тип профиля"
L["settings.profiles.switch.tooltip"] = "Переключает между профилем учётной записи и профилем персонажа."
L["settings.profiles.switch.button.account-to-character"] = "Использовать профиль персонажа"
L["settings.profiles.switch.button.character-to-account"] = "Использовать профиль учётной записи"
L["settings.profiles.switch.confirm.account-to-character"] = "После этого персонаж будет использовать собственный профиль. Это изменение требует перезагрузки интерфейса. Продолжить?"
L["settings.profiles.switch.confirm.character-to-account"] = "После этого персонаж будет использовать профиль учётной записи. Это изменение требует перезагрузки интерфейса. Продолжить?"
L["settings.profiles.delete-character-profiles.name"] = "Удалить профили персонажей"
L["settings.profiles.delete-character-profiles.button"] = "Удалить профили персонажей"
L["settings.profiles.delete-character-profiles.tooltip"] = "Удаляет все профили персонажей и переводит всех персонажей на профиль учётной записи."
L["settings.profiles.delete-character-profiles.confirm"] = "Все профили персонажей будут удалены, и все персонажи будут использовать профиль учётной записи. Продолжить?"

-- About

L["settings.about"] = "Об аддоне"
L["settings.about.game-version"] = "Версия игры"
L["settings.about.game-version.value"] = "%s сборка %s (%s)"
L["settings.about.addon-version"] = "Версия аддона"
L["settings.about.lib-version"] = "Версия библиотеки"
L["settings.about.author"] = "Автор"
L["settings.about.button-curseforge.name"] = "Страница проекта CurseForge"
L["settings.about.button-curseforge.tooltip"] = "Открывает всплывающее окно со ссылкой на CurseForge."
L["settings.about.button-curseforge.button"] = "CurseForge"
L["settings.about.button-wago.name"] = "Страница проекта Wago"
L["settings.about.button-wago.tooltip"] = "Открывает всплывающее окно со ссылкой на Wago."
L["settings.about.button-wago.button"] = "Wago"
L["settings.about.button-github.name"] = "Отзывы и сообщения об ошибках"
L["settings.about.button-github.tooltip"] = "Открывает всплывающее окно со ссылкой на GitHub."
L["settings.about.button-github.button"] = "GitHub"

local _, LIB = ...

if GetLocale() ~= "zhCN" then return end

-- Slash Commands

LIB.SlashHelpLocalization = {
	Percursus = {
		["chat.slash.help"] = "可用命令: %s",
		["chat.slash.unknown"] = "未知命令。输入 %s 打开帮助。",
		["debug.history.name"] = "调试日志",
		["debug.history.button"] = "查看调试日志",
		["debug.history.select-all"] = "全选",
		["debug.history.tooltip"] = "显示此插件保存的最近 %d 条调试消息。可在窗口中选择并复制文本。",
		["debug.history.title"] = "%s – 调试日志",
		["debug.history.header"] = "%s %s\nArcane Wizard: Library %s（修订版 %d）\n魔兽世界 %s",
		["settings.about.addon-version"] = "插件版本",
		["settings.about.game-version"] = "游戏版本",
		["settings.about.game-version.value"] = "%s 内部版本号 %s（%s）",
		["debug.history.empty"] = "尚无调试消息。",
		["help.button"] = "帮助",
		["settings.help.name"] = "插件使用说明",
		["help.title"] = "%s – 帮助",
		["help.intro"] = "这里介绍了 %s 的使用方法以及各个聊天命令的作用。点击标题即可展开或收起相应的内容。",
		["help.search.placeholder"] = "搜索帮助",
		["help.search.empty"] = "未找到匹配的条目。",
		["help.commands"] = "聊天命令",
		["help.faq"] = "常见问题",
		["help.settings"] = "打开插件选项。",
		["help.log"] = "打开调试日志。",
		["help.version"] = "在聊天窗口中显示插件、库和游戏的版本。",
		["help.profile"] = "在聊天窗口中显示当前使用的配置文件。",
		["help.changelog"] = "打开更新日志。",
		["help.open"] = "打开此帮助窗口。",
		["settings.profiles.section-header"] = "配置文件",
		["settings.profiles.profile-mode"] = "当前配置文件",
		["settings.profiles.mode.account"] = "账号配置文件",
		["settings.profiles.mode.character"] = "角色配置文件",
		["settings.profiles.help.mode"] = "使用账号配置文件的角色共用此插件的设置。角色配置文件则为单个角色单独保存设置。",
		["help.profiles.mode.question"] = "账号配置文件和角色配置文件有什么区别？",
		["help.profiles.switch.question"] = "切换配置文件会重置设置吗？",
		["help.profiles.switch.answer"] = "不会。两个配置文件都会保留各自的设置。切换配置文件只影响当前角色。",
		["help.profiles.delete.question"] = "删除角色配置文件后会怎样？",
		["help.profiles.delete.answer"] = "此插件的所有角色配置文件都会被删除。所有角色将重新使用账号配置文件，账号配置文件中的设置保持不变。",
		["help.troubleshooting"] = "故障排查",
		["help.troubleshooting.level.question"] = "“基础”和“高级”调试级别有什么区别？",
		["help.troubleshooting.level.answer"] = "“基础”显示插件运行时的重要消息。“高级”还会显示有助于排查问题的技术细节。",
		["help.troubleshooting.copy.question"] = "如何复制调试消息以报告错误？",
		["help.troubleshooting.copy.answer"] = "插件设置中的“%s”可显示此插件最近保存的 %d 条调试消息。点击“%s”后按 Ctrl+C 即可复制整个日志，包括版本信息。",
		["changelog.window.title"] = "%s - 更新日志",
		["window.close"] = "关闭"
	}
}

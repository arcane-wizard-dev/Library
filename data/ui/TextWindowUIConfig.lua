local _, LIB = ...

LIB.UIConfig.TextWindow = {
	width = 560,
	height = 440,
	contentPadding = {x = 5, y = 0},
	scrollFrame = {
		minimumWidth = 96,
		minimumHeight = 72,
		showBorder = false,
		backgroundAlpha = 0,
		contentInsets = {left = 10, right = 25, top = 15, bottom = 15}
	},
	insets = {left = 13, right = 9, top = 35, bottom = 37},
	buttonInset = 5,
	questionIdColor = "ffaaaaaa",
	helpSearch = {
		leftBorderOverhang = 5,
		iconAtlas = "common-search-magnifyingglass",
		iconSize = 10,
		iconX = 1,
		iconY = -1,
		textLeftInset = 16
	},
	closeButtonWidth = 100,
	selectAllButtonWidth = 140,
	listOpacity = 0.75,
	scrollBarShiftLeft = 2,
	introSpacing = 16,
	bottomPadding = 5,
	indent = 12,
	lineSpacing = 2,
	groupSpacing = 8
}

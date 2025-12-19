---@diagnostic disable: redundant-parameter, param-type-mismatch, undefined-field
local composer = require 'composer';

display.setStatusBar(display.HiddenStatusBar)
display.setDefault("magTextureFilter","nearest")
display.setDefault("minTextureFilter","nearest")
native.setProperty( "androidSystemUiVisibility", "immersiveSticky" )
composer.gotoScene('src.MainMenu');
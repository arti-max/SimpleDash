local composer = require('composer');
local sl = require "src.api.SpriteLoader"

local SD_MainMenuScene = composer.newScene()

function SD_MainMenuScene:create(event)
    local SceneGroup = self.view;
    
    local s = sl.getSprite(sl.CIRCLE_BTN);
    s.x = display.contentCenterX;
    s.y = display.contentCenterY;
    SceneGroup:insert(s);
end

function SD_MainMenuScene:show(event)
    local sceneGroup = self.view
    local phase = event.phase

    if phase == "will" then
        -- audio.setVolume(0.7, { channel=1 })
    elseif phase == "did" then

    end
end

function SD_MainMenuScene:hide(event)
    local sceneGroup = self.view
    local phase = event.phase

    if phase == "will" then
        -- display.remove(playerNameField)
    elseif phase == "did" then
        composer.removeScene("src.MainMenu")
    end
end

function SD_MainMenuScene:destroy(event)
    local sceneGroup = self.view
end

SD_MainMenuScene:addEventListener("create", create);
SD_MainMenuScene:addEventListener("show", show);
SD_MainMenuScene:addEventListener("hide", hide);
SD_MainMenuScene:addEventListener("destroy", destroy);

return SD_MainMenuScene
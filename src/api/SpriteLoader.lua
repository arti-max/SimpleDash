local SpriteLoader = {};

local CELL_SIZE = 16;

local SpriteFrames = {frames = {}};
local SheetOptions ={
    textureMagFilter = "nearest",
    textureMinFilter = "nearest",
    pixelScale = "nearest"
}

local addSpriteFixed;
local addSprite;

-- Functions

addSpriteFixed = function(row, col, id) 
    table.insert(SpriteFrames.frames, {x=col*CELL_SIZE, y=row*CELL_SIZE, width=CELL_SIZE, height=CELL_SIZE});
    return id;
end

addSprite = function(row, col, w, h, id) 
    table.insert(SpriteFrames.frames, {x=col*CELL_SIZE, y=row*CELL_SIZE, width=w*CELL_SIZE, height=h*CELL_SIZE});
    return id;
end

-- Constants
SpriteLoader.BLOCK      = addSpriteFixed(1, 0, 1);
SpriteLoader.SPIKE      = addSpriteFixed(1, 1, 2);
SpriteLoader.PAD        = addSpriteFixed(0, 4, 3);
SpriteLoader.ORB        = addSpriteFixed(0, 2, 4);
SpriteLoader.PORTAL_B   = addSprite(2, 0, 1, 3, 5);
SpriteLoader.PORTAL_Y   = addSprite(2, 1, 1, 3, 6);
SpriteLoader.CIRCLE_BTN = addSprite(8, 6, 2, 2, 7);


SpriteLoader.imageSheet = graphics.newImageSheet("spritelist.png", SpriteFrames, SheetOptions);

function SpriteLoader.getSprite(id)
    if not SpriteLoader.imageSheet then
        SpriteLoader.imageSheet = graphics.newImageSheet("spritelist.png", SpriteFrames, SheetOptions);
    end

    local sprite = display.newImageRect(SpriteLoader.imageSheet, id, SpriteFrames.frames[id].width, SpriteFrames.frames[id].height);
    return sprite;
end

return SpriteLoader;
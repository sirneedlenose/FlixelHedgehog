package characters.utils;

import flixel.FlxSprite;
import flixel.util.FlxColor;
import flixel.util.FlxSpriteUtil;
import characters.utils.HitBoxController;
/**
 * Helper structure class for HitBoxController. Cannot be called outside of module. 
 * Contains its own logic that will be called from HitBoxController
 */
class HitBox extends FlxSprite
{
    public var boxWidth:Int;
    public var boxHeight:Int;
    public var lineThickness:Float = 1;
    public var positions:Array<Float>;

    public var type:HitBoxType = COLLISIONBOX;
    public var shape:Shape = RECTANGLE;

    public function new()
    {
        super();
        visible = false;
    }

    private function resetGraphic():Void
    {
        var colorType:FlxColor = cast type;

        var thicknessValue = Math.ceil(lineThickness);
        var graphicWidth = Std.int(Math.max(1, boxWidth + (thicknessValue * 2)));
        var graphicHeight = Std.int(Math.max(1, boxHeight + (thicknessValue * 2)));
        var drawX = thicknessValue;
        var drawY = thicknessValue;

        makeGraphic(graphicWidth, graphicHeight, FlxColor.TRANSPARENT, true);

        switch(shape)
        {
            case RECTANGLE:
                FlxSpriteUtil.drawRect(
                    this,
                    drawX,
                    drawY,
                    boxWidth,
                    boxHeight,
                    FlxColor.TRANSPARENT,
                    {thickness: lineThickness, color: colorType}
                );
            
            case CIRCLE:
                FlxSpriteUtil.drawCircle(
                    this,
                    drawX + (boxWidth / 2),
                    drawY + (boxHeight / 2),
                    Math.min(boxWidth,boxHeight) / 2,
                    FlxColor.TRANSPARENT,
                    {thickness: lineThickness, color: colorType}
                );
        }
    }

    private function setBox(character:Character):Void
    {
        x = character.x + positions[0];
        y = character.y + positions[1];

    }

    public function apply(details:HitBoxDetails, character:Character):Void
    {
        boxWidth = details.width;
        boxHeight = details.height;

        positions = details.positions != null ? details.positions : [0,0];
        shape = details.shape != null ? details.shape : RECTANGLE;

        resetGraphic();
        setBox(character);
    }
    
}
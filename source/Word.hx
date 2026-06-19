package;

import flixel.FlxSprite;
import flixel.group.FlxSpriteGroup.FlxTypedSpriteGroup;

class Letter extends FlxSprite
{
    function new(?posX:Float=0, posY:Float=0)
    {
        super(posX, posY);
    }
}

class Word extends FlxTypedSpriteGroup<FlxSprite>
{

}
package characters.utils;

import flixel.util.FlxColor;
import openfl.display.Sprite;
import flixel.util.FlxSpriteUtil;
import flixel.FlxSprite;
import haxe.rtti.CType.Typedef;
import flixel.util.typeLimit.OneOfTwo;

enum Shape
{
    RECTANGLE;
    CIRCLE;
}

enum abstract SensorType(String) from String to String
{
    var COLLISIONBOX = 'collisionbox';
    var PROJECTILE = 'projectile';
    var HURTBOX = 'hurtbox';
    var EVENT = 'event';
    
}

enum abstract SensorColor(FlxColor) from FlxColor to FlxColor
{
    var COLLISIONBOX = 0xfbff00;
    var PROJECTILE = 0x7e0000;
    var HURTBOX = 0xf100bd;
    var HITBOX =  0x2200ff;
    var EVENT = 0x04ff00;
}

typedef SensorDetails = {
    
    posX:Float,
    posY:Float,
    width:Int,
    height:Int,
}

class Sensors extends FlxSprite
{
    public static function showCharSensors(character:Character):Void
    {
        //To Implement to show a character sensor(s)

    }

    public static function createSensor(details:SensorDetails,sensorType:SensorType,?shape:Shape=RECTANGLE):FlxSprite
    {
       return null;
    }

    public function new(?posX:Float=0.0,?posY:Float=0.0,sensorType:SensorType)
    {
        super(posX,posY);
    }
}
package characters;

import flixel.group.FlxSpriteContainer;
import characters.utils.CharCreation;
import characters.utils.CharDetails;
import characters.utils.HitBoxController;
import flixel.FlxObject;
import flixel.FlxSprite;
import flixel.graphics.frames.FlxAtlasFrames;
import flixel.group.FlxGroup;
import haxe.Exception;
import haxe.Json;

/**
 * Base Character Class for Players and Enemies, extended from FlxSprite.
 * **NOTE** This Class can not be instainted by itself, it is a super class for both players and enemies
 */
abstract class Character extends FlxSprite
{
	public var name:String;
    public var details:BaseDetails;
    public var charAnims:Map<String,AnimDetails>;
	public var collisionBoxes:HitBoxController;
	public var hurtBoxes:HitBoxController;

    function new(?posX:Float=0.0,?posY:Float=0.0,?charName='sonic')
    {
        super(posX,posY);

		name = charName;

        details = CharCreation.parseBaseDetails(charName);
        //trace(details);

        charAnims = CharCreation.parseAnimationDetails(charName);
        //trace(charAnims);

		collisionBoxes = CharCreation.parseHitBoxes(this, COLLISION);
		hurtBoxes = CharCreation.parseHitBoxes(this, HURT);

        setCharacter();

    }

    private function setCharacter():Void
    {
        var scale = details.scale;
        var framerate = details.framerate;
        var flipX = details.flipX;

        frames = FlxAtlasFrames.fromSparrow(
            details.assetPath+'.png',
            details.assetPath+'.xml'
            );

        setGraphicSize(width*scale,height*scale);
        //updateHitbox();
        antialiasing = true;

        if(flipX)
            setFacingFlip(RIGHT,false,false);
            setFacingFlip(LEFT,true,false);

        for(animName in charAnims.keys())
        {
            var anim = charAnims.get(animName);
            animation.addByPrefix(anim.name, anim.prefix,framerate,anim.looped);
        }
    }

    public function playAnim(animName:String):Void
    {
        if(!charAnims.exists(animName))
        {
            trace('Animation ${animName} does not exist for ${details.name}');
            return;
        }

        try{

            var details = charAnims.get(animName);
            
            animation.play(details.name);

            var offsetsL = details.offsets_L;
            var offsetsR = details.offsets_R;

            switch(facing)
            {
                case LEFT:
                    offset.set(offsetsL[0],offsetsL[1]);
                case RIGHT:
                    offset.set(offsetsR[0],offsetsR[1]);
				default:   
            }

			collisionBoxes.applyBox(animName);
			hurtBoxes.applyBox(animName);

        }catch(e:Exception){
            trace('Error playing animation ${animName}: ${e}');
        }
    }
	public override function update(elpased:Float):Void
	{
		super.update(elpased);

		collisionBoxes.sync();
		hurtBoxes.sync();
	}
}
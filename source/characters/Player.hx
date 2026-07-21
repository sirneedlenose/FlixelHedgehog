package characters;

import characters.utils.CharDetails.PlayerState;
import flixel.FlxG;
import flixel.FlxObject;
import haxe.Json;

/**
 * Base Class for Player. Contains it's own logic core
 * feel free to add your own logic to the class
 */
class Player extends BaseCharacter
{
    public var currState(default,set):PlayerState;

    public function new(?posX:Float=0.0,?posY:Float=0.0,?charName:String='sonic')
    {
        //super(posX,posY,charName);
        super(posX, posY, charName, PLAYER);

        currState = IDLE;

    }

    public override function update(elapsed:Float) 
    {
        super.update(elapsed);

        if (FlxG.keys.pressed.RIGHT)
		{
			facing = RIGHT;
			currState = RUN;
		}

		else if (FlxG.keys.pressed.LEFT)
		{
			facing = LEFT;
			currState = RUN;
        }

		else if (FlxG.keys.pressed.UP)
		{
			currState = UP;
		}

		else if (FlxG.keys.pressed.DOWN)
		{
			currState = DOWN;
		}

		else if (currState != IDLE)
		{
			currState = IDLE;
		}
        
        if(charSprite.animation.curAnim == null || charSprite.animation.curAnim.name != currState)
        {
            displaySprite(currState);
        }
    }

    inline function set_currState(newState:PlayerState)
    {
        if(currState != newState || currState == null)
        {
            currState = newState;
            return currState;
        }

        return currState;
    }
}
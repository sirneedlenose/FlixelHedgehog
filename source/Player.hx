package;

import flixel.FlxG;
import flixel.FlxSprite;
import flixel.graphics.frames.FlxAtlasFrames;

using StringTools;

enum abstract PlayerState(String) from PlayerState to String
{
	var IDLE = "idle";
	var JOG = "jog";
	var RUN = "run";
	var JUMP = "jump";
	var UP = "up";
	var DOWN = "down";
	var BALL = "ball";
	var SPINDASH = "spindash";
}

class Player extends Character
{
	private var state:PlayerState;

	public function new(?posX:Float = 0, ?posY:Float = 0, ?charName:String = 'sonic')
    {
		super(posX, posY);

		this.charName = charName;
		this.charType = PLAYER;
		initializeCharacter();

		state = IDLE;

	}
	public override function update(elpased:Float)
	{
		super.update(elpased);

		var nextState:PlayerState = state;

		if (FlxG.keys.pressed.RIGHT)
		{
			facing = RIGHT;
			nextState = RUN;
		}

		else if (FlxG.keys.pressed.LEFT)
		{
			facing = LEFT;
			nextState = RUN;
        }

		else if (FlxG.keys.pressed.UP)
		{
			nextState = UP;
		}

		else if (FlxG.keys.pressed.DOWN)
		{
			nextState = DOWN;
		}

		else if (state != IDLE)
		{
			nextState = IDLE;
		}

		state = nextState;

		if (animation.curAnim == null || animation.curAnim.name != state)
		{
			playAnim(state);
		}
	}

}

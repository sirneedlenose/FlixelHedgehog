package;

import flixel.FlxG;
import flixel.graphics.frames.FlxAtlasFrames;
import flixel.FlxSprite;

enum PlayerState
{
    IDLE;
    JOG;
    RUN;
    JUMP;
    UP;
    DOWN;
    BALL;
    SPINDASH;
}

class Player extends Character
{

    public function new(posX:Float, posY:Float)
    {
        super(posX, posY);
        this.facing = RIGHT;
    }

    override public function update(elapsed:Float)
    {
        super.update(elapsed);

        if(FlxG.keys.pressed.LEFT)
        {
            flipX = true;
            playAnim("run");
            this.facing = LEFT;
        }
        else if(FlxG.keys.pressed.RIGHT)
        {
            flipX = false;
            playAnim("run");
            this.facing = RIGHT;
        }
        else if(FlxG.keys.pressed.UP)
        {
            playAnim("up");
        }
        else if(FlxG.keys.pressed.DOWN)
        {
            playAnim("down");
        }
        else
        {
            playAnim("idle");

        }

    }

}

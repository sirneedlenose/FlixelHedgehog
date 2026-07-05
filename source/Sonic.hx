package;

import characters.Player;



class Sonic extends Player
{
    public function new(?posX:Float=0,?posY:Float=0)
    {
        // make sure sonic instance has the same name character as in json data
        super(posX,posY,"sonic");
    }

    public override function update(elapsed:Float)
    {
		super.update(elapsed);
    }
}
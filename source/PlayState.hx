package;

import flixel.FlxG;
import flixel.FlxState;
import flixel.text.FlxText;


class PlayState extends FlxState
{
	private static var sonic:Sonic;

	override public function create()
	{
		super.create();
		sonic = new Sonic();
		sonic.screenCenter();
	}

	override public function update(elapsed:Float)
	{
		super.update(elapsed);

		if(FlxG.keys.justPressed.TAB)
		{
			FlxG.resetState();
		}

	}
}

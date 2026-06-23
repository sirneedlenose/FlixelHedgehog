package;

import flixel.FlxG;
import flixel.FlxState;
import flixel.text.FlxText;

class PlayState extends FlxState
{
	public static var playerName:String = "sonic";
	private static var player:Player;

	override public function create()
	{
		super.create();

		player = new Player(0,0,'sonic');

		if(player == null)
		{
			var errorTest:FlxText = new FlxText(0, 0, FlxG.width, "Error: Player not found");
			add(errorTest);
		}
		else
		{
			#if debug
				trace("Player loaded successfully: " + playerName);
				player.ignoreDrawDebug = false;
			#end

			player.screenCenter(); // for testing purposes
			add(player);
			
		}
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

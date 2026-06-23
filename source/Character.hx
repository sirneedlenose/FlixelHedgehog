package;

import flixel.FlxSprite;
import flixel.graphics.frames.FlxAtlasFrames;
import flixel.system.debug.watch.WatchEntry;
import haxe.Exception;
import haxe.Json;
import haxe.ds.Either;
import haxe.extern.EitherType;
import haxe.macro.Compiler.NullSafetyMode;
import openfl.Assets;

enum abstract CharType(String) from String to String
{
	var PLAYER = "player";
	var ENEMY = "enemy";
}
typedef AnimDetails = {
    var name:String;
	var prefix:String;
	var ?offsets_R:Array<Float>;
	var ?offsets_L:Array<Float>;
	var looped:Bool;

}

abstract class Character extends FlxSprite
{
	private static final JSON_PATH:String = "assets/data/characters/";

	public var charName:String;
	public var framerate:Int = 24;
	public var charScale:Float = 0;
	public var charflipX:Bool = false;

	public var charType:CharType;

	public var charAnims:Map<String, AnimDetails>;

	private function new(?posX:Float = 0, ?posY:Float = 0)
    {
		super(posX, posY);
		this.charAnims = new Map<String, AnimDetails>();
    }

	public function initializeCharacter():Void
	{
		if (charName == null || charName == "")
		{
			trace("Character name must be set before initializing this character.");
			return;
		}

		readDataFile();
	}
	public function setAnims(charData:Dynamic):Void
    {
		if (charName != charData.name)
        {
			trace('Character JSON File does not match this instance name\n');
			trace('Character instance name: ${charName}');
			trace('Character JSON name: ${charData.name}');

			return;
		}
		try
		{
			frames = FlxAtlasFrames.fromSparrow('${charData.assetPath}.png', '${charData.assetPath}.xml');
			var animations:Array<Dynamic> = charData.animations;

			for (anim in animations)
			{
				var animDetails:AnimDetails = {
					name: anim.name,
					prefix: anim.prefix != null ? anim.prefix : anim.prefix_name,
					offsets_R: anim.offsets_RIGHT != null ? anim.offsets_RIGHT : [0,0],
					offsets_L: anim.offsets_LEFT != null ? anim.offsets_LEFT : [0,0],
					looped: anim.looped == true || anim.looped == "true"
				};

				trace(animDetails,'/n');

				animation.addByPrefix(animDetails.name, animDetails.prefix, framerate, animDetails.looped);
				charAnims.set(animDetails.name, animDetails);
			}
		}
		catch (e:Exception)
		{
			trace('Error creating animations for ${charData.name}: ${e.message}');
			return;
        }
    }

	public function playAnim(?animName:String):Void
    {
		if (animName == null)
		{
			trace('Unknown Animation : ${animName}');
			return;
		}
        try{
			var animDetails:AnimDetails = charAnims.get(animName);
			if (animDetails == null)
			{
				trace('Animation not loaded for ${charName}: ${animName}');
				return;
			}

			animation.play(animDetails.name, false, false);

			if (charScale != 0)
				setGraphicSize((frameWidth * charScale), (frameHeight * charScale));

			if (animDetails.offsets_R != null || animDetails.offsets_L != null)
			{
				switch (this.facing)
				{
					case RIGHT:
						offset.set(animDetails.offsets_R[0], animDetails.offsets_R[1]);
					case LEFT:
						offset.set(-(animDetails.offsets_L[0]), animDetails.offsets_L[1]);

					default:
						// pass (ignore)
				}
			}
		}
		catch (e:Exception)
		{
			trace('Error playing animation ${animName}: ${e.message}');
			return;
        }

    }

	private function readDataFile():Void
    {
		var charJsonPath:String = '${JSON_PATH}${charName}.json';

		try
		{
			var jsonData:Dynamic = Json.parse(Assets.getText(charJsonPath));
			charScale = jsonData.scale;
			
			if(jsonData.flipX)
			{
				setFacingFlip(LEFT,true,false);
				setFacingFlip(RIGHT,false,false);
			}
            
			switch (jsonData.start_facing)
			{
				case "left":
					this.facing = LEFT;

				case "right":
					this.facing = RIGHT;
			}

			setAnims(jsonData);

		}
		catch (e:Exception)
		{
			trace('Error reading JSON File: ${e.message}');
			return;
        }

    }
}
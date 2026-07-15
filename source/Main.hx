package;

import openfl.text.Font;
import Math.random;
import flixel.FlxGame;
import flixel.FlxG;
import flixel.util.FlxColor;
import openfl.Lib;
import openfl.display.Sprite;
import openfl.events.Event;
import openfl.system.System;
import openfl.text.TextField;
import openfl.text.TextFormat;
import openfl.utils.Assets;

class Main extends Sprite
{
	private static var game_instance:Main;

	private final fmt:TextFormat = new TextFormat();
	private final fmt_font:Font = Assets.getFont("assets/fonts/SA3.ttf");

	private static var memoryUsageText:TextField;
	private static var peakMemoryText:TextField;
	private static var fpsUsageText:TextField;

	private var frameCount:Int = 0;
	private var lastFpsSampleTime:Int = 0;
	private var totalMemoryMB:Float = 0;

	public function new()
	{
		super();
		
		fmt.font = fmt_font.fontName;
		fmt.size = 15;
		fmt.bold = true;

		fpsUsageText = new TextField();
		fpsUsageText.x = 5;
		fpsUsageText.y = 5;
		fpsUsageText.width = 300;
		fpsUsageText.defaultTextFormat = fmt;
		fpsUsageText.textColor = FlxColor.RED;
		fpsUsageText.selectable = false;
		
		memoryUsageText = new TextField();
		memoryUsageText.x = 5;
		memoryUsageText.y = fpsUsageText.y + 20;
		memoryUsageText.width = 300;
		memoryUsageText.defaultTextFormat = fmt;
		memoryUsageText.textColor = FlxColor.WHITE;
		memoryUsageText.selectable = false;
		
		peakMemoryText = new TextField();
		peakMemoryText.x = 5;
		peakMemoryText.y = memoryUsageText.y + 20;
		peakMemoryText.width = 300;
		peakMemoryText.defaultTextFormat = fmt;
		peakMemoryText.textColor = FlxColor.WHITE;
		peakMemoryText.selectable = false;

		lastFpsSampleTime = Lib.getTimer();

		FlxG.autoPause = false;
		//FlxG.mouse.visible = false;
		

		stage.window.title = "Flixel Hedgehog";

		//trace(this.stage.frameRate);

		//openfl.Lib.current.stage.frameRate = this.stage.frameRate;

		addEventListener(Event.ENTER_FRAME, updateStats);

		#if charDebug
			addChild(new FlxGame(0, 0, CharDebugState, Std.int(stage.frameRate), Std.int(stage.frameRate),true));
		#else
			addChild(new FlxGame(0, 0, PlayState, Std.int(stage.frameRate), Std.int(stage.frameRate),false));
		#end

		addChild(fpsUsageText);
		addChild(memoryUsageText);
		addChild(peakMemoryText);

		game_instance = this;
	}

	private function updateStats(e:Event):Void
	{
		frameCount++;

		var now:Int = Lib.getTimer();
		var elapsedMs:Int = now - lastFpsSampleTime;

		if (elapsedMs >= 250)
		{
			var currentFps:Int = Math.round(frameCount * 1000 / elapsedMs);
			fpsUsageText.text = "FPS: " + currentFps;

			if (currentFps < 20)
			{
				fpsUsageText.textColor = FlxColor.RED;
			}
			else
			{
				fpsUsageText.textColor = FlxColor.WHITE;
			}

			frameCount = 0;
			lastFpsSampleTime = now;
		}

		var memoryMB:Float = System.totalMemory / (1024 * 1024);
		memoryUsageText.text = "Mem: " + Std.string(Std.int(memoryMB * 100) / 100) + " MB";

		if (memoryMB > totalMemoryMB)
		{
			totalMemoryMB = memoryMB;
		}
		peakMemoryText.text = "Mem Peak: " + Std.string(Std.int(totalMemoryMB * 100) / 100) + " MB";
	}

	public static function displaySpecs():Void
	{
		memoryUsageText.visible = !memoryUsageText.visible;
		fpsUsageText.visible = !fpsUsageText.visible;
		peakMemoryText.visible = !peakMemoryText.visible;
	}

	public static function increaseFPS():Void
	{
		openfl.Lib.current.stage.frameRate += 1.0;

	}

	public static function decreaseFPS():Void
	{
		openfl.Lib.current.stage.frameRate -= 1.0;
	}

	public static function changeTitle(newTitle:String):Void
	{
		Lib.current.stage.window.title = newTitle;
	}
}

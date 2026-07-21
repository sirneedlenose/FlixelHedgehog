package;

import characters.Character;
import flixel.FlxG;
import flixel.FlxSprite;
import flixel.FlxState;
import flixel.addons.display.FlxGridOverlay;
import flixel.group.FlxGroup.FlxTypedGroup;
import flixel.group.FlxSpriteGroup;
import flixel.text.FlxText;
import flixel.util.FlxColor;
import haxe.Exception;


class CharDebugState extends FlxState
{
    private static var daPlayer:Sonic;
    private static var background:FlxSprite;

    public var charName:String = 'sonic';
    private var playerState:FlxText;
    private var playerOffsets:FlxSpriteGroup;

    private var titleOffset:FlxText;
    private var offsetsPOS:FlxText;

	private var collisionBoxOffsets:FlxText;
	private var c_offsets:FlxText;

	private var hurtBoxOffsets:FlxText;
	private var h_offsets:FlxText;

    public override function create() {
        super.create();

        var newPlayer:Sonic = new Sonic(0,0);

        background = FlxGridOverlay.create(48,48,FlxG.width,FlxG.height,true,0xffb1b1b1,0xff514e4e);

        daPlayer = newPlayer;

		playerState = new FlxText(0, 10, 0, "UNKNOWN", 24);
        playerState.font = AssetPaths.SA3__ttf;
        playerState.alignment = RIGHT;
        playerState.underline = true;
		playerState.color = FlxColor.BLUE;
        playerState.x = FlxG.width - playerState.width - 5;

        playerOffsets = new FlxSpriteGroup();

        titleOffset = new FlxText(0,0,0,"OFFSETS",24);
        offsetsPOS = new FlxText(0,35,0,"POS: ",12);

		collisionBoxOffsets = new FlxText(0, offsetsPOS.y + 40, 0, "COLLISONBOXES", 24);
		c_offsets = new FlxText(0, collisionBoxOffsets.y + 35, 0, "POS:", 12);

		hurtBoxOffsets = new FlxText(0, c_offsets.y + 40, 0, "HURTBOXES", 24);
		h_offsets = new FlxText(0, hurtBoxOffsets.y + 35, 0, "POS: ", 12);

        titleOffset.alignment = LEFT;
        offsetsPOS.alignment = LEFT;

        titleOffset.color = FlxColor.GREEN;
        offsetsPOS.color = FlxColor.GREEN;

        titleOffset.font = AssetPaths.SA3__ttf;
		collisionBoxOffsets.color = FlxColor.YELLOW;
		c_offsets.color = FlxColor.YELLOW;
		collisionBoxOffsets.font = AssetPaths.SA3__ttf;

		hurtBoxOffsets.color = FlxColor.PURPLE;
		h_offsets.color = FlxColor.PURPLE;
		hurtBoxOffsets.font = AssetPaths.SA3__ttf;

        playerOffsets.add(titleOffset);
        playerOffsets.add(offsetsPOS);

		playerOffsets.add(collisionBoxOffsets);
		playerOffsets.add(c_offsets);

		playerOffsets.add(hurtBoxOffsets);
		playerOffsets.add(h_offsets);


        playerOffsets.x = 10;
		playerOffsets.y = FlxG.height - playerOffsets.height - 50;

		daPlayer.collisionController.visible = true;
		daPlayer.hurtController.visible = true;
        daPlayer.displaySprite(daPlayer.currState);

        daPlayer.screenCenter();
        //daPlayer.collisionBoxes.currentBox.screenCenter();
        //daPlayer.hurtBoxes.currentBox.screenCenter();

        add(background);

        add(daPlayer);
        add(playerState);
        add(playerOffsets);

        #if debug
            FlxG.debugger.visible = true;
            FlxG.debugger.drawDebug = true;
        #end

    }

    public override function update(elapsed:Float) {
        super.update(elapsed);

        if(FlxG.keys.justPressed.R)
        {
            daPlayer = null;
            FlxG.switchState(CharDebugState.new);
        }

        if(FlxG.keys.justPressed.TAB)
        {
            playerState.visible = !playerState.visible;
        }

        updateState();
        updateOffsets();
		updateHitBoxOffsets();
    }

    private function updateState():Void
    {
        try{
            var daState = daPlayer.currState;
            playerState.text = daState;

        }catch(e:Exception){
            trace('Error getting player state:\t${e.message}\n');
            playerState.text = 'UNKNOWN';
        }
    }

    private function updateOffsets():Void
    {
        try{
            var state = daPlayer.currState;
            var offsets = daPlayer.charOffsets;

            offsetsPOS.text = "POS: " + Std.string(offsets);

        }catch(e:Exception){
            trace('Error getting player offsets\t${e.message}\n');
            offsetsPOS.text = "NONE";
            
        }
    }
	private function updateHitBoxOffsets():Void
	{
		try
		{
			var colPos = daPlayer.collisionController.boxPosition;
			var hurtPos = daPlayer.hurtController.boxPosition;

            //trace(colPos);

			c_offsets.text = "POS: " + Std.string(colPos);
			h_offsets.text = "POS: " + Std.string(hurtPos);
		}
		catch (e:Exception)
		{
			trace('Error getting player hitboxes offsets\t${e.message}\n');
			c_offsets.text = "NONE";
			h_offsets.text = "NONE";
		}
	}
}
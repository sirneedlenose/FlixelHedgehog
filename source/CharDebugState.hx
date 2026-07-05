package;

import flixel.addons.display.FlxGridOverlay;
import flixel.FlxSprite;
import flixel.util.FlxColor;
import flixel.group.FlxSpriteGroup;
import flixel.group.FlxGroup.FlxTypedGroup;
import haxe.Exception;
import flixel.FlxG;
import flixel.text.FlxText;
import flixel.FlxState;
import characters.Character;


class CharDebugState extends FlxState
{
    private static var daPlayer:Sonic;
    private static var background:FlxSprite;

    public var charName:String = 'sonic';
    private var playerState:FlxText;
    private var playerOffsets:FlxSpriteGroup;

    private var titleOffset:FlxText;
    private var offsets_RIGHT:FlxText;
    private var offsets_LEFT:FlxText;

    public override function create() {
        super.create();

        var newPlayer:Sonic = new Sonic(0,0);

        background = FlxGridOverlay.create(48,48,FlxG.width,FlxG.height,true,0xffb1b1b1,0xff514e4e);

        daPlayer = newPlayer;

        playerState = new FlxText(0,10,0,"UNKOWN",24);
        playerState.font = AssetPaths.SA3__ttf;
        playerState.alignment = RIGHT;
        playerState.underline = true;
        playerState.x = FlxG.width - playerState.width - 5;

        playerOffsets = new FlxSpriteGroup();

        titleOffset = new FlxText(0,0,0,"OFFSETS",24);
        offsets_RIGHT = new FlxText(0,35,0,"RIGHT: ",12);
        offsets_LEFT = new FlxText(0,offsets_RIGHT.y + 20,0,"LEFT: ",12);

        titleOffset.alignment = LEFT;
        offsets_RIGHT.alignment = LEFT;
        offsets_LEFT.alignment = LEFT;

        titleOffset.color = FlxColor.GREEN;
        offsets_RIGHT.color = FlxColor.GREEN;
        offsets_LEFT.color = FlxColor.GREEN;

        titleOffset.font = AssetPaths.SA3__ttf;
        // offsets_RIGHT.font = AssetPaths.SA3__ttf;
        // offsets_LEFT.font = AssetPaths.SA3__ttf;

        playerOffsets.add(titleOffset);
        playerOffsets.add(offsets_RIGHT);
        playerOffsets.add(offsets_LEFT);

        playerOffsets.x = 10;
        playerOffsets.y = FlxG.height - playerOffsets.height - 30;

        daPlayer.screenCenter();

        add(background);

        add(daPlayer);
        add(playerState);
        add(playerOffsets);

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
            var O_R = daPlayer.charAnims.get(state).offsets_R;
            var O_L = daPlayer.charAnims.get(state).offsets_L;

            offsets_RIGHT.text = "RIGHT: " + Std.string(O_R);
            offsets_LEFT.text = "LEFT: " + Std.string(O_L);

        }catch(e:Exception){
            trace('Error getting player offsets\t${e.message}\n');
            offsets_RIGHT.text = "NONE";
            offsets_LEFT.text = "NONE";
            
        }
    }
}
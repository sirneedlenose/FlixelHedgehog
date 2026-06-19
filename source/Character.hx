package;

import flixel.FlxSprite;
import flixel.graphics.frames.FlxAtlasFrames;
import haxe.Json;
import openfl.utils.Assets;

typedef AnimDetails = {
    var name:String;
    var prefix_name:String;
    var frameRate:Int;
    var looped:Bool;
    var offSets:Array<Int>;
    var flipped:Bool;

}

class Character extends FlxSprite
{
    private static final JSON_Path:String = "assets/data/";

    private var characterName:String;
    private var characterAnims:Map<String, AnimDetails>;

    public function new(?posX:Float=0.0, ?posY:Float=0.0)
    {
        super(posX, posY);
        characterAnims = new Map<String, AnimDetails>();
    }

    private function setAnims():Void
    {
        frames = FlxAtlasFrames.fromSparrow('assets/images/${characterName}.png', 'assets/data/${characterName}.xml');
        for(animName in characterAnims.keys())
        {
            setAnim(animName);
        }

    }
    private function setAnim(animName:String):Void
    {
        var animDetails = characterAnims.get(animName);
        if(animDetails != null)
        {
            animation.addByPrefix(animDetails.name, animDetails.prefix_name, animDetails.frameRate, animDetails.looped);
            frames.addFramesOffsetByPrefix(animDetails.prefix_name, animDetails.offSets[0], animDetails.offSets[1]);
        }
    }

    public function playAnim(animName:String):Void
    {
        try{
            var animDetails = characterAnims.get(animName);
            this.updateHitbox();
            animation.play(animName,false,false);
        } catch(e:Dynamic)
        {
            trace("Error playing animation " + animName + ": " + e);
        }

    }

    public static function atlasJSON(charName:String):Player
    {
        var jsonPath = JSON_Path + charName + ".json";

        try{
            trace("Loading JSON from: " + jsonPath+"\n");
            var jsonData = Json.parse(Assets.getText(jsonPath));
            return createPlayer(jsonData);
            

        } catch(e:Dynamic)
        {
            trace("Error loading JSON for " + charName + ": " + e);
            return null;
        }


    }

    private static function createPlayer(jsonData:Dynamic):Player
    {
        var player = new Player(0,0);
        player.characterName = jsonData.name;
        player.width = jsonData.size.width;
        player.height = jsonData.size.height;
        player.updateHitbox();
        player.antialiasing = true;
        player.frames = FlxAtlasFrames.fromSparrow('assets/images/${jsonData.name}.png', 'assets/data/${jsonData.name}.xml');
        //player.screenCenter(); // just for testing

        var animations:Array<Dynamic> = jsonData.animations;

        // Load animations from JSON
        for(anim in animations)
        {
            var animDetails:AnimDetails = {
                name: anim.name,
                prefix_name: anim.prefix_name,
                frameRate: anim.frame_rate,
                looped: anim.looped,
                offSets: [anim.offset_x, anim.offset_y],
                flipped: anim.flipped
            };

            player.characterAnims.set(animDetails.name, animDetails);
            player.setAnims();
        }

        return player;
    }
}
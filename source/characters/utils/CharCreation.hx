package characters.utils;

import characters.utils.CharDetails;
import flixel.FlxObject;
import flixel.FlxSprite;
import flixel.graphics.frames.FlxAtlasFrames;
import haxe.Exception;
import haxe.Json;
import openfl.utils.Assets;

class CharCreation
{
    public static final JSON_PATH:String = 'assets/data/characters/';
    public static final SPRITE_PATH:String = 'assets/images/characters/';

    private static function getCharacterData(charName:String):Dynamic
    {
        var assetPath = JSON_PATH + charName + '.json';
        var rawJson = Assets.getText(assetPath);

        if (rawJson == null || rawJson.length == 0)
        {
            throw 'Missing character data: ' + assetPath;
        }

        return Json.parse(rawJson);
    }

    public static function parseAnimationDetails(charName:String):Map<String,AnimDetails>
    {
        var animMap = new Map<String,AnimDetails>();

        try{
            var data = getCharacterData(charName);
            var animations:Array<Dynamic> = data.animations;

            for(anim in animations)
            {
                var animSpecs:AnimDetails = {
                    name: anim.name,
                    prefix: anim.prefix != null ? anim.prefix : anim.prefix_name,
                    offsets_R: anim.offsets_RIGHT != null ? anim.offsets_RIGHT : [0,0],
                    offsets_L: anim.offsets_LEFT != null ? anim.offsets_LEFT : [0,0],
                    looped: anim.looped
                };
                animMap.set(animSpecs.name, animSpecs);
            }

            return animMap;

        }catch(e:Exception){
            trace('Error parsing animations ${e}');
            return null;
        }
    }

    public static function parseBaseDetails(charName:String):BaseDetails
    {
        try{
            var daDetails:Dynamic = getCharacterData(charName);

            var baseDetails:BaseDetails = {
                name: daDetails.name,
                charType: daDetails.charType,
                facing: daDetails.facing,
                assetPath: daDetails.assetPath,
                framerate: daDetails.framerate,
                scale: daDetails.scale,
                flipX: daDetails.flipX
            }

            return baseDetails;

        }catch(e:Exception){
            trace('Error parsing base details for ${charName}');
            trace('${e}');
            return null;
        }
    }
}
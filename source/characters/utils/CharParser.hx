package characters.utils;

import characters.Character;
import characters.utils.CharDetails;
import characters.utils.HitBoxController.HitBoxDetails;
import characters.utils.HitBoxController.HitBoxType;
import characters.utils.HitBoxController.Shape;
import flixel.FlxObject;
import flixel.FlxSprite;
import flixel.graphics.frames.FlxAtlasFrames;
import haxe.Exception;
import haxe.Json;
import haxe.zip.Reader;
import openfl.utils.Assets;

enum abstract CharHitBoxes(String) from String to String
{
	var COLLISION = "collision";
	var HURT = "hurt";
}

class CharParser
{
    public static final JSON_PATH:String = 'assets/data/characters/';
    public static final SPRITE_PATH:String = 'assets/images/characters/';

    private static function hitBoxTypeToKey(type:HitBoxType):CharHitBoxes
    {
        return switch (type)
        {
            case COLLISIONBOX: COLLISION;
            case HURTBOX: HURT;
            default: null;
        };
    }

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

	/**
     * Parses hitbox data from character JSON File and returns a new HitBoxController instance.
     * @param charSprite The character sprite to bind with the controller.
     * @param hitbox The hitbox to bind with the controller.
     * @param type The initial type of hitbox type to create.
     * @return HitBoxController
     * 
     * @see `HitBoxController`
     * @see `HitBox`
     */
    public static function parseHitBoxes(charSprite:Character, charHitBox:HitBox, ?type:HitBoxType):HitBoxController
    {
        var newController:HitBoxController = new HitBoxController(charSprite, charHitBox, type);
        var hitBoxTypeKey = hitBoxTypeToKey(type);

        try{

            var data = getCharacterData(charSprite.name);
			var animations:Array<Dynamic> = data.animations;

			for(anim in animations)
			{
				var hitboxes:Array<Dynamic> = anim.hitboxes;

				if(hitboxes == null)
					continue;

				for(hitbox in hitboxes)
				{
                    if(hitBoxTypeKey == null || hitbox.type != hitBoxTypeKey)
						continue;

					var details:HitBoxDetails ={
						name: anim.name,
						width: hitbox.width,
						height: hitbox.height,
						positions: hitbox.positions != null ? cast hitbox.positions : [0,0],
						shape: parseShape(hitbox.shape)
					};

					newController.addNewByDetails(details);
					break;
				}

			}
            return newController;

        }catch(e:Exception){
            trace('Error Parsing HitBoxData: ${e}');
            return null;
        }

    }

    private static function parseShape(value:Dynamic):Shape
	{
		if (value == null)
			return RECTANGLE;

		var normalizedValue = Std.string(value).toLowerCase();

		return switch (normalizedValue)
		{
			case "circle": CIRCLE;
			default: RECTANGLE;
		};
	}
// 	public static function parseHitBoxes(character:Character, ?type:CharHitBoxes = COLLISION):HitBoxController
// 	{
// 		var newController:HitBoxController;

// 		switch (type)
// 		{
// 			case COLLISION:
// 				newController = new HitBoxController(character, COLLISIONBOX);

// 			case HURT:
// 				newController = new HitBoxController(character, HURTBOX);
// 		}

// 		try
// 		{
// 			var data = getCharacterData(character.name);
// 			var animations:Array<Dynamic> = data.animations;

// 			for (anim in animations)
// 			{
// 				var hitboxes:Array<Dynamic> = anim.hitboxes;

// 				if (hitboxes == null)
// 					continue;

// 				for (hitbox in hitboxes)
// 				{
// 					if (hitbox.type != type)
// 						continue;

// 					var details:HitBoxDetails = {
// 						name: anim.name,
// 						width: hitbox.width,
// 						height: hitbox.height,
// 						positions: hitbox.positions != null ? cast hitbox.positions : [0, 0],
// 						shape: parseHitBoxShape(hitbox.shape)
// 					};

// 					newController.addNewByDetails(details);
// 					break;
// 				}
// 			}

// 			return newController;
// 		}
// 		catch (e:Exception)
// 		{
// 			trace('Error parsing hit box details for ${character.name}');
// 			trace('${e}');
// 			return newController;
// 		}
// 	}
}
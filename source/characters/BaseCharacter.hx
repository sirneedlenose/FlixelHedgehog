package characters;

import characters.utils.CharParser;
import characters.utils.HitBox;
import haxe.rtti.CType.Typedef;
import characters.utils.CharDetails.AnimDetails;
import characters.utils.CharDetails.CharType;
import characters.utils.HitBoxController;
import flixel.group.FlxSpriteContainer;

abstract class BaseCharacter extends FlxSpriteContainer
{
    public var charType(get,never):CharType;
    public var charName(get,never):String;
    public var charOffsets(get,set):Array<Float>;

    private var _charType:CharType;
    private var _name:String;

    private var _collisionBox:HitBox;
    private var _hurtBox:HitBox;

    private var charSprite:Character;

    public var collisionController:HitBoxController;
    public var hurtController:HitBoxController;

    function new(?posX:Float=0, ?posY:Float=0, charName:String, charType:CharType)
    {
        super(posX, posY, 5);
        
        _charType = charType;
        _name = charName;

        charSprite = new Character(posX, posY, charName);
        add(charSprite);

        _collisionBox = new HitBox();
        add(_collisionBox);


        _hurtBox = new HitBox();
        add(_hurtBox);

        collisionController = CharParser.parseHitBoxes(charSprite, _collisionBox, COLLISIONBOX);
        hurtController = CharParser.parseHitBoxes(charSprite, _hurtBox, HURTBOX);

    }

    public function displaySprite(state:String):Void
    {
        charSprite.playAnim(state);
        collisionController.applyBox(state);
        hurtController.applyBox(state);
    }

    public function getAnimDetails(name:String):AnimDetails
    {
        return charSprite.charAnims.get(name);
    }

    inline function get_charType():CharType
    {
        return _charType;
    }

    inline function get_charName():String
    {
        return _name;
    }

    inline function get_charOffsets():Array<Float>
    {
        var offsets:Array<Float> = [];
        var animName = charSprite.animation.name;

        switch(charSprite.facing)
        {
            case LEFT:
                offsets = charSprite.charAnims.get(animName).offsets_L;

            case RIGHT:
                offsets = charSprite.charAnims.get(animName).offsets_R;

            default:
                //pass
        }

        return offsets;
    }

    inline function set_charOffsets(newOffsets:Array<Float>):Array<Float>
    {
        var currAnim = charSprite.animation.name;
        var animDetails = charSprite.charAnims.get(currAnim);

        switch(charSprite.facing)
        {
            case LEFT:
                animDetails.offsets_L = newOffsets;
                
            case RIGHT:
                animDetails.offsets_R = newOffsets;

            default:
                //pass
        }

        charSprite.charAnims.set(currAnim, animDetails);
        return newOffsets;
    }

}
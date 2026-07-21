package characters.utils;

import haxe.Exception;

/**
 * Shapes for hit boxes to be drawn.
 */
enum Shape
{
    RECTANGLE;
    CIRCLE;
}

/**
 * Types that can be used to classify boxes. Stores hexadecimal values for color coding 
 */
enum abstract HitBoxType(Int) from Int to Int
{
    var COLLISIONBOX = 0xffeaff00;
    var ATTACKBOX = 0xff0022ff;
    var HURTBOX = 0xffff00bb;
    var PROJECTILE = 0xfffb3a00;
}

/**
 * Typedef that contains hitbox information to update the hitbox.
 * + `name:String`: name of the hitbox configuration.
 * + `width:Int`: width of the hitbox.
 * + `height:Int`: height of the hitbox.
 * + `positions:Array<Float>`: x and y coordinates of the hitbox [**NOTE** Default is [0,0]].
 * + `shape:Shape`: the shape the hitbox will be drawn as [**NOTE** Default is `Shape.RECTANGLE`].
 */
typedef HitBoxDetails ={
    var name:String;
    var width:Int;
    var height:Int;
    var ?positions:Array<Float>;
    var ?shape:Shape;
}
class HitBoxController
{
    /**
     * Gets or sets the current hitbox name. [**NOTE**: Can be `null`].
     */
    public var name(get,set):String;

    /**
     * Property Access to current hitbox.
     */
	public var currentBox(get, never):HitBox;

    /**
     * Gets or sets the current hitbox width.
     */
    public var boxWidth(get,set):Int;

    /**
     * Gets or sets the current hitbox height.
     */
    public var boxHeight(get,set):Int;

    /**
     * Gets or sets the current hitbox positions.
     */
    public var boxPosition(get,set):Array<Float>;

    /**
     * Gets or sets the current hitbox type.
     */
    public var boxType(get,set):HitBoxType;

    /**
     * Gets or sets the current hitbox shape.
     */
    public var boxShape(get,set):Shape;

    /**
     * Gets or sets the current hitbox line thickness.
     */
    public var thickness(get,set):Int;

    /**
     * sets the visibilty of the current hitbox, useful for debugging.
     */
    public var visible(never,set):Bool;

    /**
     * Internal use only, name of the current hitbox settings
     */
    var _name:String;

    /**
     * Internal use only, currently used hitbox.
     */
    var _currentBox:HitBox;

    /**
     * Internal use only, the type used for hitbox.
     * See 'HitBoxType' to see types.
     */
    var _boxType:HitBoxType;

    /**
     * Internal use only, the shape used for hitbox
     * @see HitBoxController.Shape;
     */
    var _boxShape:Shape;

    /**
     * Internal use only, mapping to store configurations for currentHitBox
     * + key: name of preset
     * + value: details to modify current hitbox
     */
    var _boxes(default,null):Map<String,HitBoxDetails> = [];

    /**
     * Internal use only, reference to owner character.
     */
    var _character:Character;
    
    /**
     * Internal use only, thickness for line for hitbox
     */
    var _thickness:Int = 3;

	public function new(charSprite:Character, charBox:HitBox, ?type:HitBoxType = COLLISIONBOX, ?shape:Shape = RECTANGLE)
    {
		_character = charSprite;
        _boxType = type;
        _boxShape = shape;
		_currentBox = charBox;
        _currentBox.type = _boxType;
        _currentBox.shape = _boxShape;
        _currentBox.lineThickness = _thickness;
    }

    private function normalizeDetails(details:HitBoxDetails):HitBoxDetails
    {
        return {
            name: details.name,
            width: details.width,
            height: details.height,
            positions: details.positions != null ? details.positions : [0, 0],
            shape: details.shape != null ? details.shape: RECTANGLE
        };
    }

    /**
     * Adds a new hitbox configuration by name.
     * 
     * **NOTE** configuration details will be set to default relative to the
     * character's position be sure to update the details by calling 'updateBoxDetails'.
     * 
     * @param name The new name for the new hitbox configuration
     * 
     * @see updateHitBoxDetails
     */
    public function addNewByName(name:String)
    {   
        addNewByDetails({
            name : name,
            width: Std.int(_character.width),
            height: Std.int(_character.height),
            positions: [0,0],
            shape: RECTANGLE
        });
    }

    /**
     * Adds a new hitbox configuration from 'HitBoxDetails' typedef.
     * 
     * @param details The typedef data structure to be stored
     * 
     * @see HitBoxController.HitBoxDetails
     */
    public function addNewByDetails(details:HitBoxDetails)
    {
        var newBoxDetails = normalizeDetails(details);

        _boxes.set(newBoxDetails.name, newBoxDetails);

        if (_name == null)
        {
            applyBox(newBoxDetails.name);
        }
        
    }

    /**
     * Updates a currently existing preset hitbox configuration 
     * 
     * **NOTE** if `name` from typedef is not found from mapping, the details will not be updated.
     * 
     * @param details The typedef data structure to be updated
     */
    public function updateBoxDetails(details:HitBoxDetails)
    {
        if(!_boxes.exists(details.name))
            return;

        var updatedDetails = normalizeDetails(details);
        _boxes.set(updatedDetails.name, updatedDetails);

        if (_name == updatedDetails.name)
            sync();
    }

    inline function get_name():String
    {
        return _name;
    }

    inline function set_name(newName:String):String
    {
        applyBox(newName);
        return _name;
    }

	inline function get_currentBox():HitBox
    {
        return _currentBox;

    }

    inline function get_boxWidth():Int
    {
        return _currentBox.boxWidth;
    }

    inline function set_boxWidth(newWidth:Int):Int
    {
        if(_name != null && _boxes.exists(_name))
        {
            var details = _boxes.get(_name);
            details.width = newWidth;
            _boxes.set(_name, details);
            sync();
        }

        return newWidth;
    }

    inline function get_boxHeight():Int
    {
        return _currentBox.boxHeight;
    }

    inline function set_boxHeight(newHeight:Int):Int
    {
        if(_name != null && _boxes.exists(_name))
        {
            var details = _boxes.get(_name);
            details.height = newHeight;
            _boxes.set(_name, details);
            sync();
        }

        return newHeight;
    }

    inline function get_boxPosition():Array<Float>
    {
        return _currentBox.positions;
    }

    inline function set_boxPosition(newPositions:Array<Float>):Array<Float>
    {
        if(_name != null && _boxes.exists(_name) && newPositions != null)
        {
            var details = _boxes.get(_name);
            details.positions = newPositions;
            _boxes.set(_name, details);
            sync();
        }

        return newPositions;
    }

    inline function get_boxType():HitBoxType
    {
        return _boxType;
    }

    inline function set_boxType(newType:HitBoxType):HitBoxType
    {
        _currentBox.type = newType;

        if(_name != null && _boxes.exists(_name))
            sync();

        return _boxType = newType;
    }

    inline function get_boxShape():Shape
    {
        return _boxShape;
    }

    inline function set_boxShape(newShape:Shape):Shape
    {
        _currentBox.shape = newShape;

        if(_name != null && _boxes.exists(_name))
            sync();

        return _boxShape = newShape;

    }

    inline function get_thickness():Int
    {
        return _thickness;
    }

    inline function set_thickness(newThickness:Int):Int
    {
        _currentBox.lineThickness = newThickness;

        if(_name != null && _boxes.exists(_name))
            sync();

        return _thickness = newThickness;
    }

    inline function set_visible(toggle:Bool):Bool
    {
        _currentBox.visible = toggle;

        return toggle;
    }
    /**
     * Apply a hitbox configuration to character [**NOTE** Can be `null`].
     * @param name 
     */
    public function applyBox(name:String):Void
    {
        if(!_boxes.exists(name))
        {
            _name = null;
            return;
        }

        _name = name;
        _currentBox.apply(_boxes.get(_name),_character);
        sync();

    }

    public function sync():Void
    {
        if(_name == null || !_boxes.exists(_name))
        {
            trace('Box does not exist to sync');
            return;
        }

        var details = _boxes.get(_name);
        _currentBox.apply(details, _character);
	}
}
package characters.utils;

/**
 * module that contains the basic information for a character that will be used for collisions and hit detections
 */
enum abstract CharType(String) from String to String
{
    // might get rid of it dunno.
	var PLAYER = "player";
	var ENEMY = "enemy";
}

enum abstract PlayerState(String) from String to String{
    var IDLE = 'idle';
    var JOG = 'jog';
    var RUN = 'run';
    var UP = 'up';
    var DOWN = 'down';
    var BALL = 'ball';
    var SPINDASH = 'spindash';
    var HURT = 'hurt';
    var DEAD = 'dead';
    
}

enum abstract EnemyState(String) from String to String{
    // to be implemented later for enemies (badniks)
}


typedef BaseDetails = {
    var name:String;
    var charType:CharType;
    var facing:String;
    var assetPath:String;
    var framerate:Int;
    var scale:Float;
    var flipX:Bool;
}

typedef AnimDetails = {
    /**
     * typedef that holds animation details for the character to transiton into.
     */
    var name:String;
	var prefix:String;
	var ?offsets_R:Array<Float>;
	var ?offsets_L:Array<Float>;
	var looped:Bool;
}

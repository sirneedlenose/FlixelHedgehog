package;

import openfl.filters.GlowFilter;
import openfl.filters.BitmapFilterQuality;
import openfl.filters.BlurFilter;
import flixel.graphics.frames.FlxFilterFrames;
import flixel.sound.FlxSound;
import flixel.graphics.frames.FlxAtlasFrames;
import flixel.FlxSprite;

class Ring extends FlxSprite
{
    private static var image_path:String = "assets/images/ring.png";
    private static var xml_path:String = "assets/data/ring.xml";
    private static var sound_path:String = "assets/sounds/ring.ogg";

    private static var ringSound:FlxSound = new FlxSound().loadEmbedded(sound_path);

    private var sparkleFilter:FlxFilterFrames;

    public function new(?posX:Float=0, posY:Float=0)
    {
        super();

        frames = FlxAtlasFrames.fromSparrow(image_path,xml_path);

        var sparkleBlur= new BlurFilter(5,5,BitmapFilterQuality.LOW);
        var sparkleGlow = new GlowFilter(0xFEA201,1,20,20,117,BitmapFilterQuality.HIGH);

        sparkleFilter = FlxFilterFrames.fromFrames(frames,0,0,[sparkleBlur,sparkleGlow]);
            

        animation.addByPrefix("spin","ring_spin",24,true);
        animation.addByPrefix("sparkle","ring_get",24,true);

        animation.play("spin");

    }

    override public function update(elpased:Float)
    {
        if(animation.curAnim.name == "sparkle" && animation.curAnim.finished)
        {
            this.kill();
            frames = null;
        }

    }

    public function getRing(){
        animation.play("sparkle");
        frames = sparkleFilter;
        ringSound.play();
    }
}
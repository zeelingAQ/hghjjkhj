package;
import flixel.FlxState;
import flixel.FlxG;
import flixel.text.FlxText;
import flxanimate.FlxAnimate;

class PlayState extends FlxState {
	var gf:FlxAnimate;
	override public function create():Void {
		super.create();
		
		try {
			gf = new FlxAnimate(FlxG.width / 2, FlxG.height / 2, "images/GF");
			gf.scale.set(0.6, 0.6);
			gf.screenCenter();
			add(gf);
			gf.anim.play("idle");
		} catch(e:Dynamic) {
			add(new FlxText(10, 100, 0, "加载图集失败，请确认 assets/images/GF 里有文件！", 16));
		}

		add(new FlxText(10, 10, 0, "WASD: 移动 | Enter: 强测 377 帧", 16));
	}
	
	override public function update(elapsed:Float):Void {
		super.update(elapsed);
		if (gf == null) return;

		if (FlxG.keys.pressed.W) gf.y -= 300 * elapsed;
		if (FlxG.keys.pressed.S) gf.y += 300 * elapsed;
		if (FlxG.keys.pressed.A) gf.x -= 300 * elapsed;
		if (FlxG.keys.pressed.D) gf.x += 300 * elapsed;
		
		if (FlxG.keys.justPressed.ENTER) {
			trace("强行跳到 377 帧！");
			gf.anim.curFrame = 377;
		}
	}
}
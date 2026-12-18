package cmatty.gameplay.characters.cuhda;

import funkin.play.character.SparrowCharacter;
import funkin.assets.Paths as NewPaths;
import funkin.graphics.FunkinSprite;

using StringTools;

class CuhdaCharacter extends SparrowCharacter
{
	public function new()
	{
		super('cuhda');
	}

	public static function queryAssets(type:AssetType, charId:String):Array<AssetPath>
	{
		var results = SparrowCharacter.queryAssets(type, charId);
		switch (type)
		{
			case 'IMAGE':
				results.push(NewPaths.image('gameplay/characters/cuhda/speaker'));
			case 'XML':
				results.push(NewPaths.xml('gameplay/characters/cuhda/speaker'));
		}

		return results;
	}

	var speaker:FunkinSprite;

	override function onAdd(event:ScriptEvent):Void
	{
		super.onAdd(event);

		speaker = new FunkinSprite().loadSparrow('gameplay/characters/cuhda/speaker');
		speaker.scale.x = speaker.scale.y = _data.scale;
		speaker.antialiasing = !_data.isPixel;
		speaker.animation.addByIndices('beat', 'Cuhda Speaker', [
			0,
			1,
			2,
			2,
			1,
			0
		], '', 4, false);
		speaker.x = this.x;
		speaker.y = this.y;
		speaker.zIndex = this.zIndex + 1;
		speaker.updateHitbox();
		speaker.origin.x = Math.round(speaker.origin.x);
		speaker.origin.y = Math.round(speaker.origin.y);

		currentStage.add(speaker);
		currentStage.refresh();
	}

	override function dance(forced)
	{
		super.dance(forced);

		if (speaker != null) speaker.animation.play('beat', forced);
	}
}

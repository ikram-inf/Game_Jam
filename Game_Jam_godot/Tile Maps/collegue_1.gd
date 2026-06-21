extends AnimatedSprite2D

func _ready():
	# Crée les frames directement en code
	var frames = SpriteFrames.new()
	frames.add_animation("idle")
	
	var texture = load("res://sprites/colegue_1.png")
	
	# Ajoute les 24 frames (chacun 32x32)
	for i in range(20,24):
		var atlas_coords = Vector2i(i, 0)  # Colonne, Ligne
		frames.add_frame("idle", texture, atlas_coords)
	
	sprite_frames = frames
	play("idle")

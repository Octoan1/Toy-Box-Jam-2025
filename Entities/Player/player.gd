extends CharacterBody2D

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var health_component: HealthComponent = $HealthComponent
@onready var xp_sound_player: AudioStreamPlayer2D = $XPSoundPlayer
@onready var level_up_sound_player: AudioStreamPlayer2D = $LevelUpSoundPlayer
@onready var player_damage_sound_player: AudioStreamPlayer2D = $PlayerDamageSoundPlayer

@export var SPEED = 30
var kills := 0

signal player_died
signal display_kills(kills)

func _ready() -> void:
	health_component.died.connect(_on_player_died)
	health_component.damaged.connect(_on_player_damaged)

func _physics_process(_delta: float) -> void:
	var direction: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")

	# move player
	if direction:
		velocity = direction * SPEED # * delta (move_and_slide() handles delta already)
	else:
		velocity = Vector2.ZERO

	move_and_slide()

	# handle animation	
	if direction.x < 0:
		if velocity: sprite.play("walk_left")
		else: sprite.play("idle_left")
	elif direction.x > 0:
		if velocity: sprite.play("walk_right")
		else: sprite.play("idle_right")
	elif direction.y > 0:
		if velocity: sprite.play("walk_down")
		else: sprite.play("idle_down")
	elif direction.y < 0:
		if velocity: sprite.play("walk_up")
		else: sprite.play("idle_up")
	else: 
		sprite.play("idle_down")

func _on_player_died():
	print("Player died")
	$/root/Main/UI/DeathScreenLayer/DeathScreen.show()
	player_died.emit()
	
func _on_player_damaged() -> void:
	player_damage_sound_player.play()
	sprite.modulate = Color("860000ff")
	await get_tree().create_timer(0.25).timeout# await timer timout 0.1 sec
	sprite.modulate = Color.WHITE


func add_kill(amount: int) -> void:
	kills += amount
	display_kills.emit(kills)


func _on_level_component_xp_changed(_current_xp: Variant, _xp_to_next: Variant) -> void:
	xp_sound_player.play()


func _on_level_component_level_up(_new_level: Variant) -> void:
	level_up_sound_player.play()
	

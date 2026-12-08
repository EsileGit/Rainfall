extends Node

## Main game script

const MAX_LIFE: int = 30

## Scene elements
@onready var hud: HUD = %HUD
@onready var character: Character = %Character
@onready var drop_spawner: DropSpawner = $DropSpawner
@onready var death_zone: DeathZone = %DeathZone

## Runtime
var score:int = 0:
	set(value):
		score = value
		points_updated.emit(score)

var life_nb: int = 3:
	set = set_life
				
## Signal
signal points_updated(new_points)

## PArameters
@export var game_difficulty: GameTypes.GameDifficulty = GameTypes.GameDifficulty.Life


## Functions
func _ready() -> void:	
	# Mettre à jour le HUD
	update_hud()
	
	connect_callbacks()
	
	
func connect_callbacks():
	# Connecter le HUD au signal
	points_updated.connect(hud.update_score)
	hud.request_start_game.connect(start_game)
	
	drop_spawner.on_drop_created.connect(init_drop)
	
	death_zone.on_drop_entered.connect(on_drop_entered_death_zone)

func start_game():
	init_variables()
	drop_spawner.start_spawning()
	hud.update_display_from_game_difficulty(game_difficulty)
	
func add_points(points_to_add: int):
	# Le HUD devra se mettre à jour
	score += points_to_add
	
func update_hud():
	hud.update_score(score)

func init_drop(drop_to_init: Drop):
	drop_to_init.add_drop_points.connect(add_points)
	character.on_collision_entered.connect(drop_to_init.on_being_catched)

func on_drop_entered_death_zone(drop: Drop):
	print("Here we can use the drop to apply malus points (for a new game mode for example) %s", drop)
	
	if (game_difficulty == GameTypes.GameDifficulty.InstaDeath):
		trigger_game_over()
	elif (game_difficulty == GameTypes.GameDifficulty.Life):
		life_nb -= 1
		if (life_nb == 0):
			trigger_game_over()
			
	
func trigger_game_over():
	hud.on_game_over()
	drop_spawner.clear_and_stop()
	# On peut aussi envisager de freeze le personnage, ou pas.
	
func init_variables():
	score = 0
	life_nb = MAX_LIFE
	
func set_life(value: int):
	life_nb = value
	if (hud):
		hud.update_life(value, MAX_LIFE)
	if (value <= 0):
		trigger_game_over()

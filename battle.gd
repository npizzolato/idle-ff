extends Node

var player_max_hp = 100
var player_max_tp = 100
var player_current_hp = 100
var player_current_tp = 0

var player_attack_speed = 1
var player_current_attack = 0
var player_attack_damage = 10
var player_tp_gain = 20

var enemy_max_hp = 100
var enemy_current_hp = 100

signal enemy_health_change(current_hp, max_hp)
signal player_health_change(current_hp, max_hp)
signal player_attack_progress_updated(current, max)
signal player_tp_change(current_tp, max_tp)

var timer:float = 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	enemy_health_change.emit(enemy_current_hp, enemy_max_hp)
	
	player_health_change.emit(player_current_hp, player_max_hp)
	player_attack_progress_updated.emit(player_current_attack, player_attack_speed)
	player_tp_change.emit(player_current_tp, player_max_tp)
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	timer += delta
	
	player_current_attack += delta
	player_attack_progress_updated.emit(player_current_attack, player_attack_speed)
	
	if (player_current_attack >= player_attack_speed):
		attack()

func attack():
	player_current_attack = 0
	
	enemy_current_hp -= player_attack_damage
	enemy_health_change.emit(enemy_current_hp, enemy_max_hp)
	
	player_current_tp += player_tp_gain
	player_tp_change.emit(player_current_tp, player_max_tp)

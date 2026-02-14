extends VBoxContainer

var current_hp = 100
var max_hp = 100

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func update_health_bar(current_hp, max_hp):
	$HpBar.max_value = max_hp
	$HpBar.value = current_hp
	
	$HpBar/HpLabel.text = str(snapped(current_hp, 1)) + "/" + str(max_hp)

func update_tp_bar(current_tp, max_tp):
	$TpBar.max_value = max_tp
	$TpBar.value = current_tp

func update_auto_attack_bar(current_progress, attack_speed):
	$AutoAttack.max_value = attack_speed
	$AutoAttack.value = current_progress

func _on_battle_enemy_health_change(current_hp: Variant, max_hp: Variant) -> void:
	update_health_bar(current_hp, max_hp)

func _on_battle_player_attack_progress_updated(current: Variant, max: Variant) -> void:
	update_auto_attack_bar(current, max)

func _on_battle_player_tp_change(current_tp: Variant, max_tp: Variant) -> void:
	update_tp_bar(current_tp, max_tp)


func _on_battle_player_health_change(current_hp: Variant, max_hp: Variant) -> void:
	update_health_bar(current_hp, max_hp)

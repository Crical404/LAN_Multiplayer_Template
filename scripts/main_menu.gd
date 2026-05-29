class_name Menu extends Node

@export var lobby_player_container: HBoxContainer
@export var menu_layer: CanvasLayer
@export var lobby_layer: CanvasLayer
@export var serverlist_layer: CanvasLayer
@export var host_ip_address_label: Label
@export var spawner: BasicSpawner

func _ready() -> void:
	lobby_player_container.child_entered_tree.connect(on_player_entered)
	Global.host_ip_address.connect(set_host_ip)

## Runs when player is entered the container tree
func on_player_entered(player: Node) -> void:
	print("Player " + player.name + " has entered")
	# replace temporary control node with player node down to the specific index
	for i in range(4):
		var child := lobby_player_container.get_child(i)
		
		if (child.get_class() == "Control"):
			lobby_player_container.remove_child(child)
			child.queue_free()
			
			lobby_player_container.move_child(player, i)
			break

func _on_play_btn_pressed() -> void:
	if !is_multiplayer_authority(): return
	#todo: load the game and unload menu 

## Toggle between menu and lobby
func lobby_menu_toggle() -> void:
	menu_layer.visible = !menu_layer.visible
	lobby_layer.visible = !lobby_layer.visible

## Toggle between menu and serverlist
func serverlist_menu_toggle() -> void:
	menu_layer.visible = !menu_layer.visible
	serverlist_layer.visible = !serverlist_layer.visible

func serverlist_to_lobby() -> void:
	serverlist_layer.visible = false
	lobby_layer.visible = true

func _on_line_edit_text_changed(new_text: String) -> void:
	NetworkHandler.server_name = new_text
	Global.new_name_submitted.emit(new_text)

func set_host_ip(address: String) -> void:
	host_ip_address_label.text = address

func _on_show_hide_btn_toggled(toggled_on: bool) -> void:
	host_ip_address_label.visible = toggled_on

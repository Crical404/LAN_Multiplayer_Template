class_name Main extends Node

## A reaource for datas needed through out multiple games
@export var in_between_game_res: InBetweenGamesRes
## The dictionary of player Id currently playing and their data
@export var player_datas: Dictionary[int, Dictionary]
@export var game_container: Node

## the game scene that is running currently (this is menu when the game hasn't started)
var current_game_scene: GameState
## The name of this player
var player_name: String = "player"
## The player data dictionary to assign it to player datas (eg. Global.PlayerDataType.NAME: "name")
var player_data: Dictionary[Global.PlayerDataType, Variant]

func _ready() -> void:
	Global.main = self
	player_datas.clear()
	current_game_scene = null
	multiplayer.peer_connected.connect(on_peer_connected)
	multiplayer.connected_to_server.connect(on_connected_to_server)
	Global.new_name_submitted.connect(name_set)

## Runs on server when new peer is connected to sync player ids for all clients
func on_peer_connected(id: int) -> void:
	if (!multiplayer.is_server()): return
	# Only server will run the code below
	if (id == 1):
		player_data.clear()
		player_data[Global.PlayerDataType.NAME] = player_name
		player_datas[id] = player_data

## Runs on clients when connected to server to sync player ids for all clients
func on_connected_to_server() -> void:
	player_data.clear()
	player_data[Global.PlayerDataType.NAME] = player_name
	sync_player_datas.rpc_id(1, multiplayer.get_unique_id(), player_data)

## Sync player ids for all clients by calling from peers to server
@rpc("any_peer", "call_local", "reliable", 1)
func sync_player_datas(id: int, data: Dictionary[Global.PlayerDataType, Variant]) -> void:
	if !multiplayer.is_server(): return
	# Only server will run the code below
	player_datas[id] = data

## Runs when the player set their name with line edit
func name_set(new_name: String) -> void:
	player_name = new_name

## To go to lobby menu from the game
@rpc("authority", "call_local", "reliable", 2)
func game_to_menu() -> void:
	var menu: Menu = await SceneManager.load_scene("uid://d4tmtowq44od")
	game_container.add_child(menu)
	menu.lobby_menu_toggle()

## To go to game from the lobby
@rpc("authority", "call_local", "reliable", 2)
func menu_to_game() -> void:
	var nodes := game_container.get_children()
	for node in nodes:
		if node is Menu:
			node.queue_free()
			break

func _on_game_container_child_entered_tree(node: Node) -> void:
	if node is GameState:
		current_game_scene = node

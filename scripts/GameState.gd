class_name GameState extends Node

## Emitted when the game has started
signal game_started
## Emitted when the game has finished
@warning_ignore("unused_signal")
signal game_finished
## Emitted when the game state has changed
@warning_ignore("unused_signal")
signal state_changed

## resource file for in_between games settings
const IN_BETWEEN_RES: InBetweenGamesRes = preload("uid://b557r8lnan87l")
## the amount of time left before starting a game to sync across peers
var time_left_before_start: float
## to check if the game is started, to sync peers before starting
var game_has_started: bool = false

func _ready() -> void:
	set_process(false)
	if multiplayer.is_server():
		time_left_before_start = IN_BETWEEN_RES.preparation_duration
	else:
		time_left_before_start = IN_BETWEEN_RES.preparation_duration + 0.5
	preparation()

## Runs after the game loads before the timer (to prepare the game before it starts) CALL SUPER
func preparation() -> void:
	set_process(true)
	Global.game_being_prepared.emit()

func _process(delta: float) -> void:
	if game_has_started: return
	# only run the code below if the game hasn't started yet
	time_left_before_start -= delta
	if time_left_before_start <= 0:
		game_has_started = true
		game_started.emit()
		game_start()
	if !multiplayer.is_server(): return
	# only sever will run the code below
	if time_left_before_start <= (IN_BETWEEN_RES.preparation_duration * 0.5):
		sync_timer.rpc(time_left_before_start)

@rpc("authority", "call_remote", "unreliable", 1)
func sync_timer(time_left: float) -> void:
	if (time_left_before_start > time_left):
		print("host timer: " + str(time_left) + ", peer timer: " + str(time_left_before_start))
		time_left_before_start = time_left

## Runs when the game starts
func game_start() -> void:
	pass

extends Node

## Emitted when the current game is being prepared
@warning_ignore("unused_signal")
signal game_being_prepared

## Emitted when the player leave and go back to menu
@warning_ignore("unused_signal")
signal back_to_menu

## Emitted when a server is found by the player
@warning_ignore("unused_signal")
signal server_found(name: String, address: String)

## Emitted when the new name is submitted
@warning_ignore("unused_signal")
signal new_name_submitted(new_name: String)

## Emitted when a player hosted to show it's ip address for manual connection
@warning_ignore("unused_signal")
signal host_ip_address(address: String)

## Player data types to sync across all players
enum PlayerDataType{
	NAME
}

var main: Main

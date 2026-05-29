class_name InBetweenGamesRes extends Resource

## Duration of preparation before the game starts
@export var preparation_duration: float = 3.0
## The dictionary for the ids of games and their scene paths
@export var game_paths_from_ids: Dictionary[int, String]

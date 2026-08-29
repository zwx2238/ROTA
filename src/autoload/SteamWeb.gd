extends Node
class_name SteamI

signal leaderboard_scores

enum LeaderboardUploadScoreMethod {
	None = 0,
	KeepBest = 1,
	ForceUpdate = 2,
}

enum LeaderboardDataRequest {
	Global = 0,
	GlobalAroundUser = 1,
	Friends = 2,
	Users = 3,
}

enum OverlayToStoreFlag {
	None = 0,
	AddToCart = 1,
	AddToCartAndShow = 2,
}

class Friends:
	func activate_game_overlay_to_store(_app_id:int, _where:int) -> void:
		pass

	func activate_game_overlay_to_web_page(_url:String) -> void:
		pass

	func set_rich_presence(_key:String, _value:String) -> bool:
		return false

	func clear_rich_presence() -> void:
		pass

var friends = Friends.new()

func is_init() -> bool:
	return false

func set_achievement(_name:String) -> void:
	pass

func get_achievement(_name:String) -> bool:
	return false

func clear_achievement(_name:String) -> void:
	pass

func set_leaderboard_score(
	_leaderboard_name:String,
	_score:int,
	_method:int = LeaderboardUploadScoreMethod.KeepBest,
	_details:PoolIntArray = PoolIntArray()
) -> void:
	pass

func get_leaderboard_scores(
	_leaderboard_name:String,
	_begin:int,
	_end:int,
	_method:int = LeaderboardDataRequest.Global,
	_max_details:int = 0
):
	return null

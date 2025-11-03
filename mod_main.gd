extends Node

const LOG_NAME := "nami-IDoNotLikeLilOldman:Main"

func _init() -> void:
	ModLoaderMod.add_hook(scale_parry, "res://objects/items/custom/glowering_dagger/item_dagger.gd", "get_deflect_time")

static func get_res_name(resource: Resource):
	return resource.resource_path.get_file().trim_suffix('.tres')

func scale_parry(chain: ModLoaderHookChain) -> float:
	var time: float = chain.execute_next()
	time *= Engine.time_scale
	return time

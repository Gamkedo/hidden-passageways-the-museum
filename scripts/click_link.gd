class_name ClickLink
extends Node

const DEVPODS_COLLECTION := "https://itch.io/c/188585/"

@export var url: String

@export var forceSameFrame: bool = false

func open_link():
	var _url: String
	if not url.is_empty():
		_url = url
	else:
		print("Empty URL on click_link.gd node %s.
		Configure property in Inspector.
		Defaulting to DevPods Itch.io collection.")
		_url = DEVPODS_COLLECTION
	
	IntercomAudioManager.global_pause_music()
	
	if OS.has_feature("web"):
		if forceSameFrame:
			_url = "https://html.itch.zone/html/21739528/index.html?v=" + str(int(Time.get_unix_time_from_system()))
			JavaScriptBridge.eval("window.location.href = '%s';" % _url)
		else:
			JavaScriptBridge.eval("window.open('%s', '_blank');" % url)
	else:
		OS.shell_open(_url)

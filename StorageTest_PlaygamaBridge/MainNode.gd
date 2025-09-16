extends Node3D

@export var TextEditLocalStorage: TextEdit;
@export var TextEditPlatformInternal: TextEdit;


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if(Bridge.storage.is_supported("platform_internal") == false):
		TextEditPlatformInternal.get_node("../").visible = false;
	if(Bridge.storage.is_supported("local_storage") == false):
		TextEditLocalStorage.get_node("../").visible = false;
	
	#
	ReadLocal();
	ReadPlatformInternal();

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _on_save_local_button_up() -> void:
	SaveLocal();

func _on_get_local_button_up() -> void:
	ReadLocal();

func _on_save_pi_button_up() -> void:
	SavePlatformInternal();

func _on_get_pi_button_up() -> void:
	ReadPlatformInternal();

func ReadLocal():
	if(Bridge.storage.is_available("local_storage") == false):
		return;
	Bridge.storage.get("Text", Callable(self, "_on_data_local_get_completed"), Bridge.StorageType.LOCAL_STORAGE);

func _on_data_local_get_completed(success, data):
	if(success == false):
		return;
	if(data == null || data == ""):
		return;
		
	TextEditLocalStorage.text = str(data);

func SaveLocal():
	if(Bridge.storage.is_available("local_storage") == false):
		return;
		
	#
	var data: String = TextEditLocalStorage.text;
	Bridge.storage.set("Text", data, Callable(self, "_on_data_local_save_complete"), Bridge.StorageType.LOCAL_STORAGE);

func _on_data_local_save_complete(success):
	pass

func ReadPlatformInternal():
	if(Bridge.storage.is_supported("platform_internal") == false):
		return;
	if(Bridge.storage.is_available("platform_internal") == false):
		return;
	
	Bridge.storage.get("Text", Callable(self, "_on_remote_data_get_completed"), Bridge.StorageType.PLATFORM_INTERNAL);
	
func _on_remote_data_get_completed(success, data):
	if(success == false):
		return;
	if(data == null || data == ""):
		return;
	
	TextEditPlatformInternal.text = str(data);

func SavePlatformInternal():
	#
	var data: String = TextEditPlatformInternal.text;
	Bridge.storage.set("Text", data, Callable(self, "_on_remote_storage_set_completed"), Bridge.StorageType.PLATFORM_INTERNAL);

func _on_remote_storage_set_completed(success):
	pass;

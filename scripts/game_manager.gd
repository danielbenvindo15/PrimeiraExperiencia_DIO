extends Node

@export var object_templates: Array[PackedScene]

#Essa função chama a função que detecta os inputs do pc
func _input(event: InputEvent) -> void: #ao fazer isso vc chama uma função existente no godot, semelhante ao .function do java mas com o fato de que vc consegue programar mais coisas relacionadas a função de forma mais organizada.
	#Checa se o evento é um clique
	if event is InputEventMouseButton:
		if event.button_index == 1: 
			if event.pressed:
				spawn_object(event.position)
	pass

func spawn_object(position: Vector2) -> void:
	var index: int = randi_range(0, 1)
	var object_template = object_templates[index]
	var object = object_template.instantiate() #Cria um clone do object_template, sendo necessário para colocar o objeto na cena
	object.position = position
	add_child(object)
	pass

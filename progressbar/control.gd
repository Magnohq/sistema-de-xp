extends Control


var nivel = 1
var xp_atual = 0.0
var xp_necessario = 10.0

@onready var barra = $TextureProgressBar
@onready var label_nivel = $TextureProgressBar/Label
@onready var input_xp = $LineEdit
@onready var timer = $Timer
@onready var btn_timer = $TimerButton 
@onready var add_button = $AddBu      
@onready var label_xp = $LabelXP

func _ready():
	atualizar_interface()

func adicionar_xp(quantidade: float):
	xp_atual += quantidade
	
	while xp_atual >= xp_necessario:
		xp_atual -= xp_necessario
		nivel += 1
		xp_necessario += 10 
		
	atualizar_interface()

func atualizar_interface():
	label_nivel.text = str(nivel)
	barra.max_value = xp_necessario
	barra.value = xp_atual
	

	label_xp.text = str(int(xp_atual)) + "/" + str(int(xp_necessario))




func _on_add_button_pressed():
	if input_xp.text != "":
		var valor = float(input_xp.text)
		adicionar_xp(valor)
		input_xp.text = "" 


func _on_timer_button_pressed():
	if timer.is_stopped():
		timer.start()
		btn_timer.text = "Parar Timer"
	else:
		timer.stop()
		btn_timer.text = "Ligar o timer"


func _on_timer_timeout():
	adicionar_xp(5.0)


func _on_timer_button_timeout() -> void:
	pass

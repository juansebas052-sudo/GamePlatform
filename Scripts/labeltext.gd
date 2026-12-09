extends Label

var vidas_actuales: int = 3
var monedas_actuales: int = 0

func _ready() -> void:
	actualizar_texto()

func actualizar_vidas(nuevas_vidas: int) -> void:
	vidas_actuales = nuevas_vidas
	actualizar_texto()

func sumar_moneda(cantidad: int = 1) -> void:
	monedas_actuales += cantidad
	actualizar_texto()

func actualizar_texto() -> void:
	text = "Vidas: " + str(vidas_actuales) + "\nMonedas: " + str(monedas_actuales)

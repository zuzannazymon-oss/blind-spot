extends Node2D # ten skrypt rysuje jeden slad na podlodze

const KOLOR := Color("#ffe1d1") # jasny kolor srodka lapki
const KONTUR := Color("#644652") # ciemny kolor obwodki

func _ready() -> void: # od pojawienia sie lapki licze jej czas
	var zanikanie := create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS) # ustawiam po kolei co ma sie dziac z lapka
	zanikanie.tween_interval(2.4) # przez 2.4 sekundy widac cala lapke
	zanikanie.tween_property(self, "modulate:a", 0.0, 0.6) # przez kolejne 0.6 sekundy lapka powoli znika
	zanikanie.tween_callback(queue_free) # po tych 3 sekundach usuwam slad z planszy

func _draw() -> void: # tu rysuje ksztalt lapki
	poduszka(Vector2(-1, 0), 2.0) # rysuje jedna duza poduszke
	for palec in [Vector2(1, -2.5), Vector2(2.5, 0), Vector2(1, 2.5)]: # wybieram po kolei trzy miejsca na palce
		poduszka(palec, 1.0) # w kazdym miejscu rysuje mala poduszke

func poduszka(srodek: Vector2, promien: float) -> void: # rysuje jedna poduszke w podanym miejscu i rozmiarze
	draw_circle(srodek, promien + 0.55, KONTUR) # najpierw rysuje troche wieksze ciemne kolko
	draw_circle(srodek, promien, KOLOR) # na nim rysuje mniejsze jasne i zostaje ciemna obwodka

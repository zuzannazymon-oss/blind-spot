extends Node2D # tu sa zasady calego pokoju

var zebrane := 0 # na starcie mam zero kluczy
@onready var zycia: int = $HUD/Zycia.get_child_count() # licze serduszka na ekranie
@onready var start_myszki: Vector2 = $Gracz.position # zapamietuje gdzie myszka ma wrocic po zlapaniu
var zlapana := false # na poczatku myszka jest wolna
@onready var wymagane: int = $Klucze.get_child_count() # licze ile kluczy trzeba zebrac

func _ready() -> void: # podpinam zdarzenia na poczatku gry
	$Straznik.zlapano_gracza.connect(strac_zycie) # gdy kot zglosi zlapanie odejmuje zycie
	for klucz in $Klucze.get_children(): # biore po kolei kazdy klucz z planszy
		klucz.body_entered.connect(_zbierz_klucz.bind(klucz)) # gdy cos dotknie klucza sprawdzam kto go dotknal i ktory to klucz
	odswiez_licznik() # pokazuje poczatkowy licznik i zamkniety wlaz

func _zbierz_klucz(body: Node2D, klucz: Area2D) -> void: # sprawdzam czy myszka moze zabrac ten klucz
	if body != $Gracz or not klucz.visible or zlapana or $EkranWygranej.visible: # pomijam dotyk innej postaci schowany klucz i dotyk po zlapaniu albo po koncu gry
		return
	klucz.hide() # chowam klucz zeby pozniej dalo sie go przywrocic
	zebrane += 1 # doliczam jeden klucz myszce
	odswiez_licznik() # pokazuje nowy wynik i sprawdzam wlaz

func przywroc_klucze() -> void: # tu klucze wracaja po zlapaniu
	zebrane = 0 # myszka znowu ma zero kluczy
	for klucz in $Klucze.get_children(): # przechodze przez wszystkie klucze
		klucz.show() # pokazuje klucz w jego miejscu
	odswiez_licznik() # odswiezam wynik i zamykam wlaz

func odswiez_licznik() -> void: # dopasowuje wyglad wlazu i licznik do liczby kluczy
	if zebrane == wymagane: # sprawdzam czy myszka ma komplet
		$Wyjscie/Grafika.texture = preload("res://grafika/exit.png") # pokazuje otwarty wlaz
	else:
		$Wyjscie/Grafika.texture = preload("res://grafika/exit_closed.png") # tu brakuje kluczy wiec wlaz wyglada na zamkniety
	$HUD/Licznik.text = "Klucze: %d/%d" % [zebrane, wymagane] # wstawiam obie liczby do napisu np 2/3

func _on_wyjscie_body_entered(body: Node2D) -> void: # cos weszlo w obszar wyjscia
	if body == $Gracz and zebrane == wymagane and not zlapana: # uciec moze myszka z kompletem kluczy jesli kot jej nie zlapal
		zakoncz_gre("Ucieczka udana!") # pokazuje ze ucieczka sie udala

func _on_zlapanie_body_entered(body: Node2D) -> void: # cos dotknelo obszaru zlapania
	if body == $Gracz: # sprawdzam czy to myszka
		strac_zycie() # licze to jako zlapanie

func strac_zycie() -> void: # tu obsluguje jedno zlapanie
	if $EkranWygranej.visible or zlapana: # pomijam kolejne zgloszenie jesli gra sie skonczyla albo juz licze to zlapanie
		return
	zlapana = true # blokuje drugie zlapanie za ten sam dotyk
	zycia -= 1 # odejmuje jedno zycie
	if zycia == 0: # sprawdzam czy skonczyly sie serca
		zakoncz_gre("Game Over") # pokazuje przegrana
		return # koncze tutaj bo myszka juz nie wraca na start
	$Gracz.set_physics_process(false) # zatrzymuje ruch myszki
	$Straznik.set_physics_process(false) # zatrzymuje ruch kota
	$HUD/Zlapana.show() # pokazuje napis o zlapaniu
	var serce := $HUD/Zycia.get_child(zycia) as TextureRect # wybieram serce ktore myszka wlasnie stracila
	serce.pivot_offset = serce.size / 2.0 # serce powiekszy sie od srodka
	var efekt := create_tween().set_process_mode(Tween.TWEEN_PROCESS_PHYSICS) # ukladam animacje utraty serca
	efekt.tween_property(serce, "scale", Vector2(1.25, 1.25), 0.12) # na chwile powiekszam serce o jedna czwarta
	efekt.tween_property(serce, "scale", Vector2.ONE, 0.18) # przywracam zwykly rozmiar
	efekt.parallel().tween_property(serce, "modulate", Color(0.28, 0.22, 0.28, 0.8), 0.18) # w tym samym czasie przyciemniam serce
	efekt.tween_interval(0.55) # zostawiam chwile na przeczytanie napisu
	await efekt.finished # czekam az caly efekt sie skonczy
	$Gracz.position = start_myszki # stawiam myszke na starcie
	$Gracz.velocity = Vector2.ZERO # zeruje jej predkosc
	przywroc_klucze() # oddaje wszystkie klucze na plansze
	$Straznik.zacznij_patrol() # kot zaczyna patrol od poczatku
	$HUD/Zlapana.hide() # chowam napis o zlapaniu
	$Gracz.set_physics_process(true) # myszka znowu moze biegac
	$Straznik.set_physics_process(true) # kot znowu moze chodzic
	zlapana = false # od teraz kolejne zlapanie znowu sie liczy

func zakoncz_gre(tytul: String) -> void: # tym samym ekranem pokazuje wygrana albo przegrana
	if $EkranWygranej.visible: # sprawdzam czy wynik juz jest na ekranie
		return
	$HUD.hide() # chowam serca i licznik
	$Gracz.set_physics_process(false) # zatrzymuje myszke
	$Straznik.set_physics_process(false) # zatrzymuje kota
	$EkranWygranej/Tlo/Tytul.text = tytul # wpisuje wynik tej rozgrywki
	$EkranWygranej.show() # pokazuje ekran koncowy

func _unhandled_key_input(event: InputEvent) -> void: # sprawdzam nacisniecie klawisza
	if $EkranWygranej.visible and event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_R: # na ekranie wyniku reaguje na pojedyncze nacisniecie r
		get_tree().reload_current_scene() # wczytuje pokoj od nowa

extends CharacterBody2D #myszka kozysta z gotowca postaci 2D 

const SPEED = 300.0 #stała prędkosci 
const SladLapki = preload("res://skrypty/slad_lapki.gd") #ścieżka do pliku z łapkami i stała 
const DLUGOSC_KROKU := 20.0 # myszka zostawia slad co 20 pikseli

var przebyty_dystans := 0.0 #zmienna licznika drogi, od zera i bedzie rosnac wraz z przesuwaniem sie
var strona_lapki := 1 #to jest ciekawe, bo okresla po ktorej stronie postawic lapke 1 = lewa, -1 prawa (dzielimy wartość obecną)

#porusza myszką i decyduje, kiedy zostawić łapkę
func _physics_process(_delta: float) -> void: # godot uruchamia te funkcje wiele razy na sekunde, _delta sprawda czas od poprzedniego takiego kroku, void - funkcja sie wykonuje ale nie zwraca zadnej wartosci.
	var kierunek = Input.get_vector("ruch_lewo", "ruch_prawo", "ruch_gora", "ruch_dol") # sprawdzam dokąd gracz chce iść (kierunek - przez oś x i y) wartości ruchu sa w godot zdefiniowane lewa to (-1,0) jak na matmie, jak puścisz jest (0, 0), 
	velocity = kierunek * SPEED # ustawiam kierunek uciekinikerki, kierunek mówi dokąd, a SPEED mówi jak szybko
	#const speeda to 300, czyli postac robi 300px na sec

	if kierunek.x != 0: #sprawdza w która strone chce iść postać i czy wgl chce iść - wartość różna od 0
		$Sprite2D.flip_h = kierunek.x < 0 #myszka patrzy w stronę if lewo(x=-1<0), else w prawo, sprite - to uciekinierka nie napoj!

	move_and_slide() #dopiero tutaj godot inicjuje przesuniecie i uwzglednia sciany

	var ruch = get_position_delta() #ile myszka naprawdę się przesunęła podczas tego ruchu
	przebyty_dystans += ruch.length() #ruch.length() podaje długość tego przesunięcia w pikselach, += dodaje ją do licznika

	if przebyty_dystans >= DLUGOSC_KROKU: #warunek, ktory pyta czy mysz jest wystaczajaco daleko, zeby zostawic slad
		przebyty_dystans = fmod(przebyty_dystans, DLUGOSC_KROKU) #uznalam ze powinna byc nadwyzka na kolejny krok, fmod liczy reszte
		zostaw_slad(ruch.normalized()) #mówi, w którą stronę poszła myszka i używa tego kierunku, żeby postawić łapkę za nią.

func zostaw_slad(kierunek: Vector2) -> void: #ustawienie jednej łapki
	var slad = SladLapki.new() #wstawia jeden nowy ślad, każde wywołanie tej linijki tworzy osobną łapkę
	var pokoj = get_parent() #pobiera wartosc obiektu nadrzednego - rodzica
	pokoj.add_child(slad) #dodaje slad do mapki
	pokoj.move_child(slad, get_index()) #dzieki tej kolejności myszka zasłania ślad, gdy na nim stoi

	var za_myszka = global_position - kierunek * 8 #wylicza miejsce na łapkę, które wg tego wzoru bedzie 8 px za myszka bo tak najladniej wygladalo
	var w_bok = kierunek.orthogonal() * 4 * strona_lapki #orthogonal() daje kierunek prostopadły do biegu,4 oznacza odsuniecie o 4px, a strona_lapki wybiera stronę - naprzemienne ślady.
	slad.global_position = za_myszka + w_bok #Łączysz oba przesunięcia. Łapka trafia 8 pikseli za myszkę i 4 piksele w bok
	slad.rotation = kierunek.angle() #obraca łapkę zgodnie z kierunkiem biegu

	strona_lapki *= -1 #zmienia strone dla nastepnej lapki (potrzebne do var strona_lapki := 1 )


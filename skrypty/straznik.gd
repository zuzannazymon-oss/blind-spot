extends CharacterBody2D # kot korzysta z ruchu postaci 2d

signal zlapano_gracza # tym sygnalem kot daje znac ze zlapal myszke

@onready var trasa = [$"../punktB", $"../punktC", $"../punktD", $"../punktA"] # kolejnosc punktow to b c d a i potem od nowa
@onready var gracz: CharacterBody2D = $"../Gracz" # tu mam myszke ktorej kot szuka
var numer_celu := 0 # pamietam numer obecnego celu na liscie
var kierunek_wzroku := Vector2.RIGHT # przechowuje kierunek w ktorym kot patrzy
var ostatnia_widziana_pozycja: Vector2 # tu zapisuje gdzie kot ostatnio widzial myszke
var ma_trop := false # pamietam czy jest jeszcze trop do sprawdzenia
var wraca := false # pamietam czy kot dopiero wraca na trase
var czas_rozgladania := 0.0 # tyle sekund zostalo na rozgladanie

func _physics_process(delta: float) -> void: # tu kot wybiera co robic
	if widzi_myszke(): # sprawdzam czy kot widzi myszke
		gon_myszke(delta) # ruszam za myszka
	elif ma_trop: # kot zgubil myszke ale pamieta gdzie byla
		szukaj_myszki(delta) # sprawdzam jej ostatnia pozycje
	else: # zostal zwykly patrol albo powrot na trase
		patroluj(delta) # ide do wybranego punktu

func _process(_delta: float) -> void: # obracam obrazek w kazdej klatce
	$Sprite2D.rotation = kierunek_wzroku.angle() # ustawiam kota przodem tam gdzie patrzy

func widzi_myszke() -> bool: # sprawdzam odleglosc kierunek i przeszkody
	var odleglosc := global_position.distance_to(gracz.global_position) # mierze odleglosc od kota do myszki
	if odleglosc > 320: # myszka jest poza zasiegiem wzroku
		return false # kot jej stad nie zobaczy
	var do_myszki := global_position.direction_to(gracz.global_position) # licze w ktora strone jest myszka
	if kierunek_wzroku.dot(do_myszki) < 0.5: # myszka jest poza polem widzenia kota
		return false # kot musi spojrzec bardziej w jej strone
	var promien := PhysicsRayQueryParameters2D.create(global_position, gracz.global_position) # prowadze niewidzialna linie od kota do myszki
	promien.exclude = [get_rid()] # pomijam samego kota przy sprawdzaniu trafienia
	var trafienie := get_world_2d().direct_space_state.intersect_ray(promien) # sprawdzam w co linia trafi jako pierwsze
	return trafienie.get("collider") == gracz # kot widzi myszke jesli linia trafila w nia pierwsza

func gon_myszke(delta: float) -> void: # kot widzi myszke i rusza za nia
	$Stan.text = "POŚCIG" # pokazuje ze trwa poscig
	ostatnia_widziana_pozycja = gracz.global_position # zapamietuje gdzie kot ostatnio widzial myszke
	ma_trop = true # mam swiezy trop
	wraca = false # przerywam powrot do patrolu
	czas_rozgladania = 3.0 # po zgubieniu myszki kot ma 3 sekundy na rozgladanie
	idz_do(gracz.global_position, 240.0, delta) # gonie myszke z predkoscia do 240 px na sekunde

func szukaj_myszki(delta: float) -> void: # kot sprawdza ostatni trop
	$Stan.text = "SZUKANIE" # pokazuje ze kot szuka
	var na_miejscu := idz_do(ostatnia_widziana_pozycja, 100.0, delta) # ide tam gdzie ostatnio byla myszka
	if not na_miejscu: # kot jest jeszcze w drodze
		return # rozgladanie zacznie sie po dojsciu
	if czas_rozgladania > 0.0: # sprawdzam czy zostal jeszcze czas na rozgladanie
		velocity = Vector2.ZERO # kot stoi w miejscu
		kierunek_wzroku = kierunek_wzroku.rotated(TAU * delta / 3.0) # kot obraca wzrok po kawalku i w 3 sekundy robi pelne kolko
		czas_rozgladania -= delta # odejmuje czas tego kroku od licznika
		return # w tym kroku kot jeszcze sie rozglada
	ma_trop = false # koncze szukanie
	numer_celu = najblizszy_punkt() # wybieram punkt patrolu do ktorego kot ma najblizej
	wraca = true # zaczynam powrot na trase
	patroluj(delta) # ruszam do wybranego punktu

func patroluj(delta: float) -> void: # prowadze kota przez punkty patrolu
	$Stan.text = "POWRÓT" if wraca else "PATROL" # napis zalezy od tego czy kot wraca czy juz patroluje
	var cel: Vector2 = trasa[numer_celu].global_position # pobieram miejsce obecnego punktu na planszy
	if idz_do(cel, 100.0, delta): # ide do punktu z predkoscia do 100 px na sekunde i sprawdzam czy kot dotarl
		wraca = false # kot jest juz na trasie
		numer_celu = (numer_celu + 1) % trasa.size() # wybieram kolejny punkt a po ostatnim wracam do poczatku listy

func najblizszy_punkt() -> int: # szukam najblizszego punktu patrolu
	var najlepszy := 0 # zaczynam od pierwszego punktu na liscie
	var najmniejsza_odleglosc := global_position.distance_to(trasa[0].global_position) # zapamietuje odleglosc do pierwszego punktu
	for i in range(1, trasa.size()): # sprawdzam pozostale punkty po kolei
		var odleglosc := global_position.distance_to(trasa[i].global_position) # mierze odleglosc do kolejnego punktu
		if odleglosc < najmniejsza_odleglosc: # ten punkt jest blizej niz poprzedni najlepszy
			najmniejsza_odleglosc = odleglosc # z tym wynikiem porownam reszte punktow
			najlepszy = i # zapamietuje numer blizszego punktu
	return najlepszy # oddaje numer wybranego punktu

func idz_do(cel: Vector2, szybkosc: float, delta: float) -> bool: # robie jeden krok po drodze do celu
	var mapa := get_world_2d().navigation_map # pobieram mape przejsc pokoju
	if NavigationServer2D.map_get_iteration_id(mapa) == 0: # sprawdzam czy mapa zdazyla sie przygotowac
		return false # za wczesnie na wyznaczenie drogi
	var droga := NavigationServer2D.map_get_path(mapa, global_position, cel, true) # pytam mape jak dojsc do celu omijajac sciany
	if droga.is_empty(): # sprawdzam czy mapa znalazla droge
		return false # bez drogi kot jeszcze nie dotarl
	for punkt in droga: # sprawdzam po kolei punkty wyznaczonej drogi
		var odleglosc := global_position.distance_to(punkt) # mierze ile zostalo do tego punktu
		if odleglosc <= 1.0: # jesli jestem najwyzej piksel od punktu to juz wystarczy
			continue # przechodze do nastepnego punktu drogi
		kierunek_wzroku = global_position.direction_to(punkt) # kot patrzy w strone kolejnego kroku
		velocity = kierunek_wzroku * minf(szybkosc, odleglosc / delta) # dobieram predkosc tak zeby kot nie minal punktu w jednym kroku
		wykonaj_ruch() # przesuwam kota i sprawdzam czego dotknal
		return false # kot wykonal krok a dojscie sprawdzi znowu za chwile
	velocity = Vector2.ZERO # kot dotarl wiec zeruje predkosc
	return true # daje znac ze kot doszedl do konca drogi

func wykonaj_ruch() -> void: # tutaj kot faktycznie robi ruch
	move_and_slide() # przesuwam kota z uwzglednieniem scian
	for i in get_slide_collision_count(): # sprawdzam zderzenia z tego ruchu
		if get_slide_collision(i).get_collider() == gracz: # sprawdzam czy kot dotknal myszki
			zlapano_gracza.emit() # wysylam do pokoju sygnal o zlapaniu
			return # jedno zgloszenie zlapania wystarczy

func zacznij_patrol() -> void: # ustawiam kota do nowego patrolu
	position = $"../punktA".position # stawiam kota przy punkcie a
	numer_celu = 0 # wybieram pierwszy cel z listy czyli b
	ma_trop = false # kasuje stary trop
	wraca = false # kot zaczyna zwykly patrol
	czas_rozgladania = 0.0 # zeruje czas szukania
	kierunek_wzroku = Vector2.RIGHT # na poczatku kot patrzy w prawo
	velocity = Vector2.ZERO # zeruje predkosc po poprzednim ruchu
	$Stan.text = "PATROL" # pokazuje napis nad kotem

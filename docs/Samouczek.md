# Samouczek · Zrób własne BLIND SPOT

Na koniec będziesz mieć pokój, po którym biega myszka, trzy klucze i kota, który potrafi zgubić trop. Zacznij od jednej rzeczy: doprowadź myszkę do ściany. Kiedy to działa, dużo łatwiej zauważyć, co zmienił kolejny krok.

Przyda Ci się **Godot 4.7.2** i pobrana kopia tego repozytorium. Zostaw ją jako wzór, a swoją grę zbuduj w osobnym folderze. Linki w tekście prowadzą do kompletnych skryptów i scen. Możesz z nich korzystać po kawałku.

Utwórz w projekcie foldery `sceny/` i `skrypty/`. Zapisuj w nich odpowiednio sceny i skrypty, żeby ścieżki z przykładów działały od razu.

## 1. Przygotuj pokój

W menedżerze Godota kliknij **Utwórz**, nazwij projekt i otwórz go. Po lewej wybierz **Scena 2D**. Powstanie pierwszy węzeł, czyli główny element sceny. Zapisz ją jako `pokoj.tscn`. W ustawieniach projektu, w sekcji Display → Window, ustaw rozmiar widoku na **960 × 576**.

Skopiuj folder [grafika](../grafika/) do swojego projektu. W scenie dodaj dziecko typu `Sprite2D`, nazwij je `Tlo` i przeciągnij `tlo.png` do pola **Texture**. Wyłącz **Centered** i ustaw pozycję na (0, 0), żeby lewy górny róg rysunku pokrył się z początkiem planszy. Otwórz scenę i wciśnij **F6**. Powinno pojawić się więzienie.

## 2. Daj myszce ciało i sterowanie

Pod głównym węzłem dodaj `CharacterBody2D` o nazwie `Gracz`. Ustaw go na (129, 477). Dodaj mu dwoje dzieci: `Sprite2D` z obrazkiem `prisoner.png` oraz `CollisionShape2D`. W polu **Shape** wybierz **New CircleShape2D** i ustaw promień około 17 px. Zmniejsz sam obrazek tak, żeby pasował do kółka. Tak samo możesz później dopasować kota. Dokładne skale wszystkich grafik podejrzysz w [pokoj.tscn](../sceny/pokoj.tscn).

W **Projekt → Ustawienia projektu → Input Map** utwórz cztery akcje. Do każdej przypisz dwa klawisze:

- `ruch_lewo` — ← i A
- `ruch_prawo` — → i D
- `ruch_gora` — ↑ i W
- `ruch_dol` — ↓ i S

Zaznacz **Gracz**, kliknij ikonę dołączania skryptu i zapisz go jako `gracz.gd`. Na pierwszy test wystarczy cały ten kod:

```gdscript
extends CharacterBody2D

func _physics_process(_delta: float) -> void:
	var kierunek := Input.get_vector("ruch_lewo", "ruch_prawo", "ruch_gora", "ruch_dol")
	velocity = kierunek * 300.0
	if kierunek.x != 0:
		$Sprite2D.flip_h = kierunek.x < 0
	move_and_slide()
```

`Input.get_vector()` odczytuje kierunek, `velocity` przechowuje prędkość, a `move_and_slide()` wykonuje ruch. Wciśnij **W + D**, potem puść samo **W**. Myszka powinna przejść z ruchu po skosie do ruchu w prawo. Po puszczeniu D stanie.

## 3. Zbuduj ściany na rysunku

Utwórz drugą scenę 2D i zapisz ją jako `blok_wiezienny.tscn`. Dodaj węzeł `Node2D` o nazwie `Sciany`. Pod nim utwórz `StaticBody2D` dla dyżurki, a pod dyżurką `CollisionShape2D` z kształtem **RectangleShape2D**. Dopasuj prostokąt do budki. Tak samo zrób obramowanie planszy, przegrody i pozostałe przeszkody. Rozmiary i pozycje możesz odtworzyć z [gotowej sceny ścian](../sceny/blok_wiezienny.tscn).

Przeciągnij zapisaną scenę z panelu plików do pokoju, nazwij jej instancję `BlokWiezienny` i ustaw na (0, 0). Jeśli korzystasz z gotowej sceny z repozytorium, wyłącz jej widoczność tak jak w oryginale. Rysunek zapewnia już `Tlo`, a kolizje dalej działają. Przy testowaniu włącz **Debugowanie → Widoczne kształty kolizji**. Wbiegnij w bok dyżurki i spróbuj prześlizgnąć się wzdłuż ściany.

## 4. Wyznacz patrol kota

Obok gracza dodaj drugi `CharacterBody2D`, nazwij go `Straznik` i ustaw na (300, 90). Dodaj dzieci `Sprite2D` z plikiem `police.png`, `Kolizja` typu `CollisionShape2D` z kołem o promieniu 24 px oraz `Stan` typu `Label`. Przesuń napis nad głowę kota.

Dodaj do pokoju cztery węzły `Marker2D`: `punktA` (300, 90), `punktB` (640, 90), `punktC` (640, 270) i `punktD` (300, 270). Mają być obok kota w drzewie sceny. Gdyby były jego dziećmi, jechałyby razem z nim.

Dodaj jeszcze `MapaPatrolu` typu `NavigationRegion2D` i dołącz [mapa_patrolu.gd](../skrypty/mapa_patrolu.gd). Skrypt odczytuje kształty z `BlokWiezienny/Sciany` i zostawia przy murach zapas na ciało kota. Do strażnika dołącz [straznik.gd](../skrypty/straznik.gd). Zachowaj podane nazwy, także małe „p” w `punktA`. Na przykład `$"../punktB"` oznacza „wyjdź do rodzica i znajdź tam punktB”.

**Próba:** zostaw myszkę przy wejściu. Kot ma przejść z A do B, skręcić w dół do C, potem przejść przez D i wrócić do A. Normalnie idzie 100 px na sekundę.

## 5. Sprawdź, co kot naprawdę widzi

W [skrypcie strażnika](../skrypty/straznik.gd) znajdź `widzi_myszke()`. Żeby zaczął się pościg, myszka musi być w zasięgu 320 px, w polu widzenia kota (120°) i na odsłoniętej linii wzroku. Promień wysłany w jej stronę sprawdza, czy po drodze stoi ściana.

- **POŚCIG:** kot przyspiesza do 240 px/s. Dopóki widzi myszkę, zapisuje `ostatnia_widziana_pozycja = gracz.global_position`.
- **SZUKANIE:** po utracie kontaktu idzie do zapamiętanego miejsca. Funkcja `idz_do()` pobiera punkty drogi przez `map_get_path()`, dzięki czemu kot może obejść dyżurkę. Na miejscu przez trzy sekundy obraca kierunek wzroku.
- **POWRÓT:** jeśli cię nie zauważy, wybiera najbliższy punkt patrolu i wznawia obchód.

Podejdź od tyłu, obejdź kota od przodu, potem zniknij za rogiem. Obserwuj napis nad czapką. Pyszczek kota obraca się zgodnie z kierunkiem wzroku. Przy punkcie B kot patrzy w dół, a przy D w górę. Napis nad jego głową pozostaje poziomy.

## 6. Rozstaw klucze i oba włazy

Dodaj do pokoju `Wejscie` typu `Sprite2D` z obrazkiem `enter.png` na (73, 477). Na drugim końcu ustaw `Wyjscie` typu `Area2D` na (897, 493). Dodaj mu `Grafika` typu `Sprite2D` z obrazkiem `exit_closed.png` i `Prog` typu `CollisionShape2D` z kołem o promieniu 21 px.

Utwórz `Klucze` typu `Node2D`. Dodaj do niego jeden `Area2D` z dziećmi `Ikona` (Sprite2D) i `Obszar` (CollisionShape2D z kołem o promieniu 19 px). Zduplikuj go dwa razy. Każdemu przypisz odpowiedni obrazek i pozycję:

- `Serce` — (95, 104)
- `Romb` — (851, 120)
- `Gwiazda` — (552, 433)

`Area2D` wykrywa wejście myszki w zaznaczony obszar. W tym projekcie klucz po dotknięciu znika przez `hide()`. Nadal jest w scenie na swojej pozycji, więc po złapaniu wystarczy `show()`, żeby można go było zebrać od nowa.

## 7. Połącz złapanie, trzy życia i wyjście

Pod strażnikiem dodaj `Zlapanie` typu `Area2D` z dzieckiem `Obszar` typu `CollisionShape2D`. Skopiuj jego kształt i ustawienia z [pokoj.tscn](../sceny/pokoj.tscn). W sekcji **Collision** zostaw gracza i ściany na warstwie 1. Dla kota, jego obszaru złapania, kluczy i wyjścia odznacz warstwy **Layer**, a w **Mask** zostaw 1. W ten sposób obszary mogą wykryć myszkę.

Teraz przygotuj napisy i serca. Najszybciej zaznaczyć gałęzie `HUD` oraz `EkranWygranej` w gotowym pokoju (możesz przeciągnąć plik sceny wzorcowej do projektu pod osobną nazwą wraz z jej zasobami) i skopiować je z dziećmi do własnej sceny. Jeśli składasz je ręcznie, zachowaj taki układ:

```text
HUD (CanvasLayer)
  Zlapana (Label, na początku ukryty)
  Zycia (HBoxContainer)
    Serce1, Serce2, Serce3 (trzy TextureRect z obrazkiem serce-zycie.png)
  Licznik (Label)
EkranWygranej (CanvasLayer, na początku ukryty)
  Tlo (ColorRect)
    Tytul (Label)
    Restart (Label z podpowiedzią o klawiszu R)
```

Do głównego węzła pokoju dołącz [pokoj.gd](../skrypty/pokoj.gd). W zakładce **Sygnały** podłącz `body_entered` wyjścia do metody `_on_wyjscie_body_entered` w pokoju. Dla obszaru złapania wybierz ten sam sygnał i metodę `_on_zlapanie_body_entered`. Połączenia dla kluczy i sygnału kota tworzy już funkcja `_ready()`.

**Sprawdź jedną pełną rundę.** Przy dwóch kluczach właz ma być zamknięty. Po trzecim pokazuje schody. Daj się teraz złapać. Jedno serce pulsuje i przygasa, myszka wraca do kratki, kot na patrol, licznik pokazuje 0/3, a klucze wracają na swoje miejsca. Przy trzecim złapaniu zobaczysz „Game Over”. W nowej próbie zbierz komplet i wejdź na próg włazu. Tym razem powinien pojawić się napis „Ucieczka udana!”. Po obu zakończeniach **R** ładuje pokój od początku.

## 8. Zostaw ślady i uruchom całe demo

Dodaj do projektu [slad_lapki.gd](../skrypty/slad_lapki.gd), a początkowy skrypt myszki zastąp pełną wersją [gracz.gd](../skrypty/gracz.gd). Myszka mierzy, ile naprawdę przeszła. Co 20 px stawia łapkę, raz z lewej, raz z prawej. Każdy ślad czeka 2,4 sekundy, przez kolejne 0,6 sekundy blednie i znika. Przytrzymaj strzałkę, stojąc przy ścianie. Jeśli myszka stoi w miejscu, pod łapkami nie powinna rosnąć sterta śladów.

Na koniec ustaw `pokoj.tscn` jako scenę główną projektu i uruchom go przez **F5**. Daj komuś zagrać bez podpowiedzi. Ja zaczęłabym od jednego pytania po rundzie: „Po czym poznajesz, że kot cię zgubił?”. Odpowiedź dużo mówi o tym, czy ruch i napisy faktycznie wyjaśniają grę.

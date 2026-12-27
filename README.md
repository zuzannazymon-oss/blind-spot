# BLIND SPOT
to moja pierwsza micro gra 2D zrobiona w Godocie. Grasz myszką, zbierasz trzy różowe klucze i uciekasz przez właz. Po planszy chodzi kot - policjant, który Cię goni. Najlepiej zgubić go za dyżurką i zdążyć uciec, zanim znowu cię wypatrzy.

<img src="docs/obrazki/logo-blind-spot.png" alt="Logo BLIND SPOT" width="480" />
*Logo gry w stylu graffiti — uznałam, że pasuje do projektu ≽^•⩊•^≼*

## Zobacz, jak gra się w BLIND SPOT

![Nagranie rozgrywki w BLIND SPOT](docs/nagrania/rozgrywka.gif)

[Pełne nagranie rozgrywki (MP4, 33 s)](https://raw.githubusercontent.com/zuzannazymon-oss/blind-spot/main/docs/nagrania/blind-spot-demo.mp4)

## Od czego zacząć?

- [Jak zagrać](#jak-zagrać) – jak odpalić demo i krótko jak to działa.
- [Samouczek](docs/Samouczek.md) – jeśli chcesz stworzyć taką grę, przygotowałam krótki tutorial
- [Opinie testerów](docs/OPINIE-TESTEROW.md) – uwagi od testerów i poprawki
- [Struktura drzewa repozytorium](#gdzie-czego-szukać) – co jest w każdym folderze i do czego służą poszczególne pliki.
## Jak zagrać

1. Kliknij **Code → Download ZIP** i rozpakuj pobrany plik. W menedżerze projektów **Godota 4.7.2** kliknij **Importuj** i wybierz `project.godot` z rozpakowanego folderu.
2. Wciśnij **F5**, żeby uruchomić główną scenę gry. Myszką sterujesz **strzałkami albo klawiszami W, A, S, D**.
3. Żeby przeskalować ekran gry do większej rozdzielczości kliknij ... w prawym górnym rogu, a następnie 'zachowaj proporcje ekranu'.
<img src="docs/obrazki/pomoc.png" alt="Jak zachować proporcje ekranu gry" width="480" />
4. Zbierz klucze : serce, romb i gwiazdę. Kiedy właz się otworzy, wskakuj do środka. Masz trzy życia. Po zakończeniu rundy wystarczy, że naciśniesz R, żeby zagrać jeszcze raz.

## Co się dzieje, kiedy kot traci cię z oczu?

Jeśli schowasz się za ścianą, kot pójdzie tam, gdzie ostatnio cię widział. Potrafi obejść dyżurkę, więc samo skręcenie za róg jeszcze nie załatwia sprawy. Na miejscu rozgląda się przez trzy sekundy. To dobry moment, żeby po cichu pobiec po następny klucz.

## Jak powstawało demo

**Chciałam spróbować czegoś nowego i zrobić swoją pierwszą grę w Godocie**

Docelowo chciałabym nauczyć się Unreal Engine, ale na start szukałam silnika, w którym mogłabym zacząć od małej gry 2D. Po krótkim researchu wybrałam Godota. Uczyłam się z tutoriali na YT, bardzoo polecam kanał 'Brackeys' oraz 'Clear Code', tłumaczą tam w takim luźnym stylu np o poruszaniu postacią w 2D, kolizjach i ogólnych podstawach GDScriptu. Potem próbowałam wykorzystać to na swojej planszy.

Pierwsze zmiany w sterowaniu wpisywałam sama w Godocie, korzystając z podpowiedzi. Pamiętam linijkę `velocity.x = 0`. Sprawdziłam ją, trzymając strzałkę w prawo i puszczając ją w połowie pokoju. Umiem wyjaśnić, czemu myszka wtedy staje: zeruję jej prędkość w poziomie. Gdybym zamiast tego wyzerowała `position.x`, myszka przeskoczyłaby na współrzędną x = 0. Sama rozstawiłam też punkty patrolu i sprawdzałam w grze, przy którym kot skręca i co robi, kiedy mnie zgubi.

Przy mapie przejść i trudniejszych częściach skryptu kota Codex proponował mi kod, tak powstał m.in. skrypt, który uwzględnia ściany i rozmiar kota przy wyznaczaniu drogi. Później rozdzielaliśmy zachowanie kota na pościg, szukanie i patrol. Najłatwiej mi to opowiedzieć na przykładzie dyżurki: kiedy znikam za rogiem, kot pamięta miejsce, w którym ostatnio mnie widział. To miejsce jest jego celem, a mapa przejść pozwala mu znaleźć drogę wokół ściany.

## Przydatne terminy



## Gdzie czego szukać

### Katalog główny — od tego zacznij

- [project.godot](project.godot) – ten plik wybierasz, żeby otworzyć projekt w Godocie. Tu są też ustawienia okna gry i sterowania.
- [README.md](README.md) – właśnie go czytasz :). Zebrałam tu instrukcję gry i historię powstawania dema.
- [icon.svg](icon.svg) – domyślna ikonka Godota. Na początku projektu zastępowała mi myszkę.
- [.editorconfig](.editorconfig) – ustawia kodowanie tekstu na UTF-8, żeby edytory tak samo zapisywały m.in. polskie znaki.
- [.gitattributes](.gitattributes) – ustala wspólny sposób zapisywania końców linii w plikach tekstowych.
- [.gitignore](.gitignore) – mówi Gitowi, żeby pomijał lokalne pliki Godota z folderu `.godot/` i główny folder `android/`.

### docs/ — do poczytania

- [docs/Samouczek.md](docs/Samouczek.md) – tutaj krok po kroku zbudujesz własną wersję gry, od pustego pokoju po ucieczkę z trzema kluczami.
- [docs/OPINIE-TESTEROW.md](docs/OPINIE-TESTEROW.md) – siedem uwag po domowych testach, w tym patent na chodzenie za kotem w kółko. Opisałam też, które pomysły już trafiły do gry.
- [docs/obrazki/logo-blind-spot.png](docs/obrazki/logo-blind-spot.png) – logo w stylu graffiti, które widać na górze README.
- [docs/obrazki/pomoc.png](docs/obrazki/pomoc.png) – obrazek do instrukcji uruchamiania. Pokazuje, gdzie kliknąć, żeby gra zachowała proporcje po powiększeniu okna.

### sceny/ — co gdzie stoi

- [sceny/pokoj.tscn](sceny/pokoj.tscn) – tu składa się cała gra. W edytorze można podejrzeć, gdzie stoją myszka i kot, gdzie leżą klucze i dokąd trzeba dobiec.
- [sceny/blok_wiezienny.tscn](sceny/blok_wiezienny.tscn) – układ więzienia. Tutaj są ściany i ich kolizje, dzięki którym myszka nie przebiega przez dyżurkę na skróty.

### skrypty/ — co wprawia grę w ruch

- [skrypty/gracz.gd](skrypty/gracz.gd) – tu myszka reaguje na strzałki i WASD. Skrypt odwraca jej grafikę przy zmianie kierunku i pilnuje odstępów między śladami łapek.
- [skrypty/slad_lapki.gd](skrypty/slad_lapki.gd) – rysuje pojedynczą łapkę. Po chwili ślad blednie i znika, więc po paru rundach podłoga wciąż jest widoczna :).
- [skrypty/straznik.gd](skrypty/straznik.gd) – tu można podejrzeć, co „wie” kot. Sprawdza, czy widzi myszkę, zapamiętuje, gdzie ją zgubił, i wybiera między patrolem, pościgiem a szukaniem.
- [skrypty/mapa_patrolu.gd](skrypty/mapa_patrolu.gd) – na podstawie ścian wyznacza miejsca, po których kot może chodzić. Uwzględnia nawet jego szerokość, żeby zmieścił się przy narożniku.
- [skrypty/pokoj.gd](skrypty/pokoj.gd) – pilnuje zasad rundy. Liczy klucze i życia, otwiera właz, a po złapaniu myszki przywraca klucze na planszę. Tu pojawia się też wygrana albo *Game Over*.

### grafika/ — co widać podczas gry

- [grafika/tlo.png](grafika/tlo.png) – tło więzienia, które narysowałam w Procreate. To po nim biegają obie postacie.
- [grafika/prisoner.png](grafika/prisoner.png) – moja uciekinierka, czyli myszka z kokardką.
- [grafika/police.png](grafika/police.png) – kot w policyjnej czapce, który pilnuje więzienia.
- [grafika/enter.png](grafika/enter.png) – kratka wentylacyjna przy starcie myszki.
- [grafika/exit_closed.png](grafika/exit_closed.png) – zamknięty właz. Tak wygląda wyjście, kiedy brakuje jeszcze kluczy.
- [grafika/exit.png](grafika/exit.png) – otwarty właz ze schodami. Pojawia się po zebraniu całej trójki.
- [grafika/klucz-serce.png](grafika/klucz-serce.png) – różowy klucz w kształcie serca.
- [grafika/klucz-romb.png](grafika/klucz-romb.png) – różowy klucz w kształcie rombu.
- [grafika/klucz-gwiazda.png](grafika/klucz-gwiazda.png) – różowy klucz w kształcie gwiazdy.
- [grafika/serce-zycie.png](grafika/serce-zycie.png) – serduszko w rogu ekranu. Pokazuje, ile prób jeszcze zostało.

<details>
<summary>Pliki techniczne Godota</summary>

Godot zapisuje identyfikatory skryptów w plikach `.uid`, a ustawienia wczytywania obrazków w plikach `.import`.

- [skrypty/gracz.gd.uid](skrypty/gracz.gd.uid) – identyfikator skryptu myszki.
- [skrypty/slad_lapki.gd.uid](skrypty/slad_lapki.gd.uid) – identyfikator skryptu pojedynczej łapki.
- [skrypty/straznik.gd.uid](skrypty/straznik.gd.uid) – identyfikator skryptu kota.
- [skrypty/mapa_patrolu.gd.uid](skrypty/mapa_patrolu.gd.uid) – identyfikator skryptu mapy przejść.
- [skrypty/pokoj.gd.uid](skrypty/pokoj.gd.uid) – identyfikator skryptu z zasadami rundy.
- [icon.svg.import](icon.svg.import) – ustawienia wczytywania ikonki Godota.
- [grafika/tlo.png.import](grafika/tlo.png.import) – ustawienia wczytywania tła więzienia.
- [grafika/prisoner.png.import](grafika/prisoner.png.import) – ustawienia wczytywania grafiki myszki.
- [grafika/police.png.import](grafika/police.png.import) – ustawienia wczytywania grafiki kota.
- [grafika/enter.png.import](grafika/enter.png.import) – ustawienia wczytywania kratki przy starcie.
- [grafika/exit_closed.png.import](grafika/exit_closed.png.import) – ustawienia wczytywania zamkniętego włazu.
- [grafika/exit.png.import](grafika/exit.png.import) – ustawienia wczytywania otwartego włazu.
- [grafika/klucz-serce.png.import](grafika/klucz-serce.png.import) – ustawienia wczytywania klucza w kształcie serca.
- [grafika/klucz-romb.png.import](grafika/klucz-romb.png.import) – ustawienia wczytywania klucza w kształcie rombu.
- [grafika/klucz-gwiazda.png.import](grafika/klucz-gwiazda.png.import) – ustawienia wczytywania klucza w kształcie gwiazdy.
- [grafika/serce-zycie.png.import](grafika/serce-zycie.png.import) – ustawienia wczytywania serduszek z licznika żyć.

</details>

### Pomocne filmiki z yT

- 'https://www.youtube.com/watch?v=e1zJS31tr88&t=518s' – podstawy tworzenia skryptów, polecam jeśli totalnie zaczynasz od 0
- 'https://www.youtube.com/watch?v=nAh_Kx5Zh5Q' - Clear Code – fragmenty przydatne przy tworzeniu takich gierek jak mój BLIND SPOT
Rozdziały, które obejrzałam i właściwie wam też polecam bo to kopalnia wiedzy hahsh:
  - 1:21:34 – sterowanie – jak przypisać strzałki i WASD do ruchu myszki.
  - 1:48:55 – kolizje – co sprawia, że myszka zatrzymuje się przy ścianie.
  - 2:15:23 – sygnały i Area2D – jak gra wykrywa, że myszka dotknęła klucza.

Zuzanna Zymon · zuzel404 🩷


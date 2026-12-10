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

**Co zrobiłam sama, a w czym pomógł mi Codex?**

Pierwsze zmiany w sterowaniu wpisywałam sama w Godocie, korzystając z podpowiedzi. Pamiętam linijkę `velocity.x = 0`. Sprawdziłam ją, trzymając strzałkę w prawo i puszczając ją w połowie pokoju. Umiem wyjaśnić, czemu myszka wtedy staje: zeruję jej prędkość w poziomie. Gdybym zamiast tego wyzerowała `position.x`, myszka przeskoczyłaby na współrzędną x = 0. Sama rozstawiłam też punkty patrolu i sprawdzałam w grze, przy którym kot skręca i co robi, kiedy mnie zgubi.

Przy mapie przejść i trudniejszych częściach skryptu kota Codex proponował kod i na moją prośbę wpisywał go do projektu. Tak powstał m.in. kod, który uwzględnia ściany i rozmiar kota przy wyznaczaniu drogi. Później Codex pomógł mi rozdzielić zachowanie kota na pościg, szukanie i patrol. Najłatwiej mi to opowiedzieć na przykładzie dyżurki: kiedy znikam za rogiem, kot pamięta miejsce, w którym ostatnio mnie widział. To miejsce jest jego celem, a mapa przejść pozwala mu znaleźć drogę wokół ściany.

Komentarze w `gracz.gd` dopisywałam własnymi słowami po tym, jak przerobiłam z Codexem obie funkcje linijka po linijce. Przy pozostałych skryptach poprosiłam go o dopisanie komentarzy w podobnym stylu. Dzięki temu mogę wrócić do konkretnej linijki, odpalić grę i sprawdzić, jaki ma efekt.

Tak właściwie to już kilka lat temu w podstawówce próbowałam swoich sił w gamedevie, ale była to zabawa w roblox studio z OBY ofc i jakieś podstawowe rozgrywki z żółwiem, albo dzikie labirynty w Pythonie (iykyk). Po tylu godzinach z żółwiem uznałam, że czas na coś szybszego i bardziej w moim stylu. Padło na myszkę w więzieniu. W porównaniu do Pythona wystarczył jeden zły skręt i żółw rysował po ścianie. Uznałam, że w tej grze usunę ten problem. Dlatego dałam ścianom "kolizje", czyli na moje tło nałożyłam niewidzialne prostokąty tam, gdzie narysowałam mury. Dzięki temu myszka musi obiec dyżurkę, bo przez ścianę już się nie przeciśnie.

**3–4 grudnia 2026**
Zaczęłam od rozplanowania więzienia i naszkicowania planszy z góry - zrobiłam projekt w Procreate. Jest dość minimalistyczny, ale podoba mi się dobór kolorów oraz faktury pędzli, które użyłam w projekcie. Chciałam, żeby BLIND SPOT miało klimat starych gier 8-bitowych. Na Pintereście zbierałam pomysły na wygląd bohaterów. W ChatGPT wygenerowałam myszkę z kokardką i kota w policyjnej czapce na podstawie moich szkiców, a także logo gry, kratkę wentylacyjną przy wejściu i dwie wersje włazu wyjściowego (otwartą i zamkniętą), a tło więzienia i trzy różowe klucze narysowałam sama. Kiedy wrzuciłam postacie na planszę, poprawiałam je jeszcze tak, żeby wszystko do siebie pasowało pod kątem proporcji i wymiarów.

Oprócz kodu jestem mega dumna, jak finalnie wygląda BLIND SPOT, bo estetyka to trochę mój konik. Zaczęło się od robienia stron w HTML-u i CSS-ie oraz prostych projektów na platformie Canva już w 2020 roku jak miałam 11 lat. Moim ulubionym etapem jest dodawanie efektów, czcionek i palet kolorów (czasami potrafię spędzić nad tym wiele godzin, aby wszystko do siebie pasowało i było przystępne wizualnie dla użytkownika). Przy grze miałam tak samo, tylko tu dochodzi jeszcze to, czy w trakcie ucieczki przed kotem w ogóle zauważysz klucze. Dlatego tyle uwagi poświęciłam kolorom, fakturze podłogi i temu, jak postacie wyglądają na mojej planszy. Dla mnie to podstawa dobrej gry. Chcę, żeby już na pierwszy rzut oka było wiadomo, co się dzieje, a przy okazji żeby po prostu fajnie się na nią patrzyło :).

Na samą rozgrywkę duży wpływ miał Jump King. Pokazali mi go znajomi w pierwszej klasie technikum i trochę przepadłam. Niby tylko skaczesz, a ja siedziałam po nocach, bo po każdym upadku byłam przekonana, że tym razem dobrze wymierzę skok. Chciałam, żeby moja gra też dawała to poczucie. Kot łapie cię tuż przed włazem, a ty już myślisz: „Dobra, jeszcze raz. Teraz pobiegnę drugą stroną dyżurki”. Najciekawsze z moich obserwacji jest to, że pozornie prosta gra 2D może być tak wciągająca. "Nie oceniaj książki po okładce" mówili. 

**5 grudnia 2026 · Pierwsze skrypty i rozmieszczenie elementów na planszy**

Na początku moją myszkę grała ikonka Godota. Pierwszy test był prosty: czy jak puszczę strzałkę, to ikonka się zatrzyma? Potem zauważyłam, że po skosie dostaje darmowe turbo :). Pomogło mi `Input.get_vector()`: kiedy trzymam dwie strzałki naraz, długość wektora kierunku jest ograniczona do 1. Dopiero potem mnożę kierunek przez `SPEED`, żeby ustawić prędkość myszki w pikselach na sekundę. Od tej pory przebiegnięcie kawałka planszy po skosie zajmuje tyle samo czasu co pokonanie tej samej odległości w prawo.

Wokół dyżurki rozstawiłam kotu cztery punkty patrolu, a na planszy schowałam trzy różowe klucze do włazu. Najwięcej kombinowania było z tym, co kot ma zrobić, kiedy zniknę mu za rogiem. Dopóki mnie widzi, zapisuje moją pozycję linijką `ostatnia_widziana_pozycja = gracz.global_position`. Kiedy mnie zgubi, rusza w zapamiętane miejsce. Z pomocą Codexa dodałam `map_get_path()`, żeby umiał po drodze obejść dyżurkę. W końcu mogłam odpalić całą rundę i sprawdzić, czy zdążę zebrać klucze, zanim mnie dopadnie.

**6 grudnia 2026 · Domownicy znaleźli sposób na kota**

Wczoraj sprawdzałam, czy da się zgubić kota za dyżurką. Dzisiaj dałam demo rodzinie i znajomym, a ktoś po prostu ustawił się za strażnikiem i chodził za nim w kółko ◉_◉. Tego akurat nie przewidziałam (╥_╥). Po graniu spisałam ich sugestie, które będę powoli wdrażać.

Dwa pomysły już trafiły do gry. Myszka zostawia za sobą drobne ślady łapek, które po trzech sekundach znikają. Zmieniłam też zasadę złapania. Wcześniej myszka wracała na start z kluczami w kieszeni. Teraz kot jej je zabiera, klucze wracają na swoje miejsca, a właz znów się zamyka. Nawet z wynikiem 3/3 ostatni sprint do wyjścia potrafi się więc źle skończyć.

Na koniec ogarnęłam GitHuba, bo wcześniej nie korzystałam a okazał bardzo pomocny i przydatny w przechowywaniu dokumentacji mojej pracy.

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


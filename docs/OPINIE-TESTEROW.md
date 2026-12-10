# BLIND SPOT po domowych testach

6 grudnia 2026 · Zuzanna Zymon (zuzel404)

Dałam domownikom pograć w moje demo i po graniu spisałam siedem uwag. Najbardziej rozbawił mnie patent na kota. Ja cały czas sprawdzałam, czy da się mu uciec, a ktoś po prostu poszedł za nim. I tak sobie chodzili w kółko.

## Co już można sprawdzić w grze

**1. Ślady mysich łapek.** Padł pomysł, żeby za myszką zostawały odciski na sekundę albo krócej. W mojej wersji myszka zostawia na przemian lewą i prawą łapkę co 20 pikseli drogi. Każdy ślad znika po trzech sekundach. Chcę pokazać testerom również krótszy wariant i zapytać, przy którym łatwiej śledzić ruch na planszy.

**2. Kot zabiera klucze.** Wcześniej po złapaniu myszka wracała do kratki ze wszystkimi zdobytymi kluczami. Teraz zebrany klucz chowam w scenie. Gdy myszka traci życie i wraca na start, mogę go pokazać w tym samym miejscu. Licznik wraca do 0/3 i właz znowu się zamyka. Sprawdziłam też przypadek, kiedy kot łapie myszkę już po zebraniu trzeciego klucza.

**3. Kot patrzy tam, dokąd idzie.** W testach kot skręcał w dół, a jego pyszczek dalej patrzył w prawo. Poprawiłam obrót grafiki. Teraz przy punkcie B kot skręca w dół razem z pyszczkiem, a napis nad jego głową nadal da się normalnie przeczytać.

## Co chcę jeszcze poprawić

**4. Trudność zależna od liczby serc.** Pojawił się pomysł, żeby przy trzech sercach kot był szybszy i widział dalej, a po każdej wpadce dawał myszce trochę więcej szans. Obecne tempo też się podobało. Na próbę zmieniłabym najpierw sam zasięg wzroku przy ostatnim sercu i porównała dwie rundy.

**5. Szansa na zwód przy kluczu w prawym górnym rogu.** Kiedy kot wbiega tam za myszką, brakuje miejsca, żeby go wyminąć. Testerzy zaproponowali szersze pomieszczenie albo boczne przejście w lewej ścianie. Zaczęłabym od poszerzenia i sprawdziła, czy gracz może uciec dobrze wykonanym skrętem.

**6. Spojrzenie przez ramię.** Da się długo chodzić tuż za patrolującym kotem. Pomysł z rozmowy to krótki postój i spojrzenie za siebie od czasu do czasu. Chciałabym, żeby zatrzymanie było widoczne na tyle wcześnie, by uważna myszka zdążyła się schować.

**7. Pościg przy ścianach.** W testach kot potrafił napierać na ścianę. Gra ma już mapę przejść uwzględniającą szerokość kota, a w próbie obejścia dyżurki dotarł na drugą stronę. Do sprawdzenia pozostał dokładnie ten przypadek z rozmowy: biegnąca myszka skręca przy narożniku, a kot zmienia cel w trakcie pościgu. Poproszę o pokazanie miejsca i trasy, żeby móc powtórzyć ten sam manewr po poprawce.


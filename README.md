<img src="assets/logo.png" width="120" alt="BlokFirkants logo: et B bygget af farvede klodser">

# BlokFirkant

Et gratis blokspil på dansk uden reklamer, sporing eller konto. Virker offline i browseren og som Android-app.

*A free, ad-free and offline 8×8 block puzzle in Danish. Every round is checked by a solver, and two players can enter the same code to get the same pieces. Apache 2.0.*

<p>
  <img src="docs/spil.png" width="260" alt="Spillebræt midt i en dyst med combo 16 og bonustal på to blokke">
  <img src="docs/designs.png" width="260" alt="Menuen med nogle af de 30 brikdesigns">
  <img src="docs/dyst.png" width="260" alt="Vinduet Nyt spil, hvor man skriver en kode til en dyst">
</p>

## Hent og spil

- **Android:** Hent [`blokfirkant.apk`](../../raw/main/apk/blokfirkant.apk), og åbn den på telefonen. Kræver Android 7 eller nyere. Appen bruger kun internettet, når du selv trykker på "Søg efter opdatering" i menuen. Så spørger den GitHub efter den nyeste udgivelse og åbner filen i browseren.
- **Browser:** Hent [`blokfirkant.html`](blokfirkant.html) med download-knappen på filens side, og åbn den. Hele spillet er i den ene fil.

## Hvad betyder "fair"?

Når du får tre nye brikker, leder en solver efter en rækkefølge og placering, hvor alle tre kan lægges.

- **Fair:** Spillet prøver op til 80 sæt normale brikker og giver dig det første, der kan løses. Er brættet for lukket, får du det mest spilbare sæt, og så kan du tabe.
- **Altid løsbar:** Spillet skifter til mindre brikker, hvis de normale ikke kan løses.

Når spillet er slut, og runden kunne løses, kan du trykke **Se bevis** og få løsningen vist trin for trin.

## Startbræt og hjælperunder

Spillet starter med et bræt, der er cirka halvt fyldt, så du kan rydde fra første runde. Koden bestemmer brættet, så begge spillere i en dyst starter ens.

Første runde og derefter hver tredje runde (3, 6, 9 osv.) er en hjælperunde. Så leder spillet efter de tre brikker, der kan rydde mest på netop dit bræt, og bakken lyser op. Du skal selv finde ud af, hvor og i hvilken rækkefølge de skal ligge.

En næsten tom plade gør det svært at rydde noget lige bagefter. Derfor er comboen fredet i runden efter en hjælperunde.

## Dyst med samme kode

Tryk på nyt spil, og skriv samme kode på to telefoner. I får samme brikker i de normale runder, og højeste score vinder. I hjælperunderne får I hver især brikker, der passer til jeres eget bræt. **Dagens spil** bruger datoen som kode.

Brikkerne beregnes ud fra kode, rundenummer og forsøg. Hvis en runde ikke kan løses på den ene spillers bræt, får den spiller næste sæt i rækken. Næste runde starter igen fra samme sted for begge. I 150 simulerede dyster mellem en stærk og en svag spiller var brikkerne ens i cirka 99 % af de normale runder.

Begge skal have samme regelversion af spillet (`SEED_RULES` i koden). Scoren kontrolleres ikke, så dysten bygger på tillid.

## Point

`point = linjevægt × stime × trin × 55,56` (afrundet), plus 1 point pr. felt i brikken.

| Linjer på én gang | 1 | 2 | 3 | 4 | 5 | 6+ |
|---|---|---|---|---|---|---|
| Linjevægt | 1 | 2 | 6 | 14,4 | 24 | 36 |

- **Stime:** antal rydninger i samme combo. Den viste combo er stimen minus 1.
- **Trin:** 1,5× fra combo 5, 2× fra 10, 2,5× fra 15, 3× fra 20, 4× fra 30 og 5× fra 40.
- **Alt ryddet:** +300.

Comboen lever, så længe hver runde på tre brikker rydder mindst én linje. Runden efter en hjælperunde er fredet.

## Bonustal

For hvert 10. træk dukker der tre tal fra 1 til 9 op på tilfældige blokke. De tæller én ned for hvert træk. Rydder du en række eller kolonne med et tal i, får du 20 point × tallet. Når tallet er talt helt ned, forsvinder det, og blokken bliver liggende.

I en dyst får begge de samme tal på samme tidspunkt, men hvor de lander, afhænger af brættet.

## Fortryd

Du starter med 1 fortrydelse og får en ny, når du rydder mindst 3 linjer på én gang eller hele pladen. Du kan højst have 2.

- Kun den seneste brik kan fortrydes.
- Et træk, der rydder linjer, kan ikke fortrydes.
- Det er for sent, når de tre nye brikker er kommet, eller når du har set beviset.
- Du må gerne fortryde den brik, der afsluttede spillet.

Resultatet viser, hvor mange du har brugt, så I kan sammenligne i en dyst.

## Brikdesigns

Der er 30 designs, og du vælger mellem dem i menuen. Rydder du hele pladen, skifter spillet selv til et nyt. Et design ændrer kun brikkernes farver og udseende.

Vil du lave dit eget, så tilføj en linje i `SKINS` og en CSS-regel med `[data-skin="dit-id"]` i `www/index.html`. Skal hver farve have sin egen tegning, så tilføj også en funktion i `TEXTURES`.

## Hvad gemmes på telefonen?

Kun ni nøgler i `localStorage`: `highscoreV2`, `fairMode`, `muted` (lyd), `vibration`, `dragGain` (trækfart), `skin` (brikdesign), `codes` (forsøg og bedste score pr. kode), `marksSeen` (om forklaringen på bonustal er vist) og `savedGame` (det igangværende spil). Intet sendes nogen steder hen.

## For udviklere

Spillet er ren HTML, CSS og JavaScript uden afhængigheder.

| Sti | Indhold |
|---|---|
| `www/` | Webudgaven med manifest og service worker, så den kan installeres og bruges offline |
| `blokfirkant.html` | Samme spil som én fil uden manifest og service worker |
| `android-mini/` | Lille Android-skal og `build.sh`, der bygger APK'en |
| `apk/` | Den færdige, signerede APK |
| `assets/` | Logoet som SVG og PNG med transparent baggrund |
| `package.json`, `capacitor.config.json` | Alternativ opsætning med Capacitor |

Ændrer du spillet i `www/index.html`, så opdatér også `blokfirkant.html`, og hæv `CACHE_NAME` i `www/sw.js`. Hæv `SEED_RULES`, hvis brikker, vægte eller uddeling ændres.

**Byg APK'en** på Ubuntu:

```bash
sudo apt install aapt apksigner zipalign libandroid-23-java dalvik-exchange openjdk-21-jdk-headless
keytool -genkeypair -keystore min.keystore -alias spil -keyalg RSA -keysize 2048 -validity 12000
KEYSTORE="$PWD/min.keystore" KEYPASS="din-adgangskode" ./android-mini/build.sh spil.apk
```

Hæv `versionCode` i `android-mini/AndroidManifest.xml` ved hver ny version. Android kan kun opdatere en app, der er signeret med samme nøgle. Læg aldrig nøglen i repoet.

**Udgiv på GitHub Pages:** Vælg *GitHub Actions* under Settings → Pages, og kør workflowet *Udgiv på GitHub Pages*. Udfordringer indeholder så et link som `?kode=KAT42`.

## Licens

Copyright 2026 Marc Sonne Dahl. Udgivet under [Apache License 2.0](LICENSE).

Spillet hed tidligere Block Blast Fair. Appen har fået nyt app-id, så den gamle app kan ikke opdateres og skal afinstalleres for sig.

Et uafhængigt hobbyprojekt inspireret af Block Blast. Det er ikke lavet af, støttet af eller forbundet med udgiveren af Block Blast. Licensen giver ingen ret til andres navne eller varemærker.

# Block Blast Fair

Et gratis blokspil på dansk uden reklamer, sporing eller konto. Virker offline i browseren og som Android-app.

*A free, ad-free and offline 8×8 block puzzle in Danish. Every round is checked by a solver, and two players can enter the same code to get the same pieces. Apache 2.0.*

<p>
  <img src="docs/spil.png" width="260" alt="Spillebræt midt i en dyst med combo 6">
  <img src="docs/dyst.png" width="260" alt="Vinduet Nyt spil, hvor man skriver en kode til en dyst">
</p>

## Hent og spil

- **Android:** Hent [`block-blast-fair.apk`](https://github.com/MrDahl/BlockBlastFair/raw/main/apk/block-blast-fair.apk), og åbn den på telefonen. Kræver Android 7 eller nyere. Appen har ingen internet-tilladelse.
- **Browser:** Hent [`block-blast-fair.html`](https://github.com/MrDahl/BlockBlastFair/blob/main/block-blast-fair.html) med download-knappen på filens side, og åbn den. Hele spillet er i den ene fil.

## Hvad betyder "fair"?

Når du får tre nye brikker, leder en solver efter en rækkefølge og placering, hvor alle tre kan lægges.

- **Fair:** Spillet prøver op til 80 sæt normale brikker og giver dig det første, der kan løses. Er brættet for lukket, får du det mest spilbare sæt, og så kan du tabe.
- **Altid løsbar:** Spillet skifter til mindre brikker, hvis de normale ikke kan løses.

Når spillet er slut, og runden kunne løses, kan du trykke **Se bevis** og få løsningen vist trin for trin.

## Dyst med samme kode

Tryk på nyt spil, og skriv samme kode på to telefoner. I får samme brikker, og højeste score vinder. **Dagens spil** bruger datoen som kode.

Brikkerne beregnes ud fra kode, rundenummer og forsøg. Hvis en runde ikke kan løses på den ene spillers bræt, får den spiller næste sæt i rækken. Næste runde starter igen fra samme sted for begge. I 150 simulerede dyster mellem en stærk og en svag spiller var brikkerne ens i 95 % af runderne.

Begge skal have samme regelversion af spillet (`SEED_RULES` i koden). Scoren kontrolleres ikke, så dysten bygger på tillid.

## Point

`point = linjevægt × stime × trin × 55,56` (afrundet), plus 1 point pr. felt i brikken.

| Linjer på én gang | 1 | 2 | 3 | 4 | 5 | 6+ |
|---|---|---|---|---|---|---|
| Linjevægt | 1 | 2 | 6 | 14,4 | 24 | 36 |

- **Stime:** antal rydninger i samme combo. Den viste combo er stimen minus 1.
- **Trin:** 1× til og med combo 4, 1,5× fra combo 5 og 2× fra combo 10.
- **Alt ryddet:** +300.

Comboen lever, så længe hver runde på tre brikker rydder mindst én linje.

## Fortryd

Du starter med 1 fortrydelse og får en ny, når du rydder mindst 3 linjer på én gang eller hele pladen. Du kan højst have 2.

- Kun den seneste brik kan fortrydes.
- Et træk, der rydder linjer, kan ikke fortrydes.
- Det er for sent, når de tre nye brikker er kommet, eller når du har set beviset.
- Du må gerne fortryde den brik, der afsluttede spillet.

Resultatet viser, hvor mange du har brugt, så I kan sammenligne i en dyst.

## Brikdesigns

Der er 20 designs, og du vælger mellem dem i menuen. Rydder du hele pladen, skifter spillet selv til et nyt. Et design ændrer kun brikkernes farver og udseende.

Vil du lave dit eget, så tilføj en linje i `SKINS` og en CSS-regel med `[data-skin="dit-id"]` i `www/index.html`.

## Hvad gemmes på telefonen?

Kun syv nøgler i `localStorage`: `highscoreV2`, `fairMode`, `muted`, `dragGain` (trækfart), `skin` (brikdesign), `codes` (forsøg og bedste score pr. kode) og `savedGame` (det igangværende spil). Intet sendes nogen steder hen.

## For udviklere

Spillet er ren HTML, CSS og JavaScript uden afhængigheder.

| Sti | Indhold |
|---|---|
| `www/` | Webudgaven med manifest og service worker, så den kan installeres og bruges offline |
| `block-blast-fair.html` | Samme spil som én fil uden manifest og service worker |
| `android-mini/` | Lille Android-skal og `build.sh`, der bygger APK'en |
| `apk/` | Den færdige, signerede APK |
| `package.json`, `capacitor.config.json` | Alternativ opsætning med Capacitor |

Ændrer du spillet i `www/index.html`, så opdatér også `block-blast-fair.html`, og hæv `CACHE_NAME` i `www/sw.js`. Hæv `SEED_RULES`, hvis brikker, vægte eller uddeling ændres.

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

Et uafhængigt hobbyprojekt inspireret af Block Blast. Det er ikke lavet af, støttet af eller forbundet med udgiveren af Block Blast. Licensen giver ingen ret til andres navne eller varemærker.

# Cruiser

Cruiser is a small educational programming game made with Godot 4.7.2. Write commands to guide a vehicle across a 16 × 16 grid and reach the star.

**Choose a language:** [Nederlands](#nederlands) · [Français](#français) · [Deutsch](#deutsch) · [English](#english)

---

## Nederlands

### Over het spel

Programmeer Cruiser met tekstcommando's en leid het voertuig over het speelveld naar de groene ster. Er zijn vier levels:

1. **De eerste omweg** — vind de openingen tussen de muren.
2. **Tussen de rotsen** — navigeer door twee muren met openingen op verschillende hoogtes.
3. **Het zigzagpad** — herken een patroon dat je kunt herhalen.
4. **Kijk vooruit** — gebruik voorwaarden om hindernissen te ontwijken.

Muren, rotsen en dieren blokkeren allemaal een vakje. Dieren bewegen niet van hun plaats; hun animatie verandert de route dus niet. De rand van het bord geldt ook als een hindernis. De kleurenlegenda is: geel = Cruiser, groen = doel, oranje = muur, grijs = rots en paars = dier.

### Taal

De interface, hints, foutmeldingen en programmeercommando's volgen standaard de huidige Godot-systeemtaal. Engels, Nederlands, Frans en Duits worden ondersteund; bij een andere systeemtaal wordt Engels gebruikt. Je kunt de taal bij het starten overschrijven, bijvoorbeeld met `build/windows/Cruiser.exe --language en`. Er is geen taalkeuzemenu in het spel.

### Spelen en bediening

1. Schrijf of pas je programma aan in het tekstvak **JOUW PROGRAMMA**. Elk commando staat op een eigen regel.
2. Kies **Start** om het programma automatisch uit te voeren.
3. Kies **Stap** om de uitvoering beweging voor beweging te volgen.
4. Kies **Opnieuw** om Cruiser terug naar het begin van het huidige level te zetten. Je programma blijft staan.
5. Na het bereiken van de ster wordt **Volgend** beschikbaar om het volgende level te openen. In het laatste level is deze knop uitgeschakeld.

Het voorbeeldprogramma van elk level geeft een startpunt. Je mag het aanpassen. Tijdens de uitvoering kan het programma niet worden bewerkt. Bij een botsing of programmeerfout stopt de uitvoering en kun je de code aanpassen.

### Programmeercommando's

Commando's zijn niet hoofdlettergevoelig. Lege regels en regels die met `#` beginnen zijn commentaar en worden genegeerd.

| Doel | Commando |
| --- | --- |
| Beweeg één vakje | `RECHTS`, `LINKS`, `OMHOOG` of `OMLAAG` |
| Beweeg meerdere vakjes | Voeg een aantal toe, bijvoorbeeld `RECHTS 4` |
| Herhaal een blok | `HERHAAL aantal ... EINDE` |
| Controleer de rechterkant | `ALS MUUR_RECHTS DAN ... ANDERS ... EINDE` |

Na een richtingscommando is het aantal optioneel; zonder aantal beweegt Cruiser één vakje. Bewegingsaantallen en herhalingsaantallen moeten tussen 1 en 1000 liggen.

Een herhalingsblok wordt afgesloten met `EINDE`. Bij een voorwaarde controleert `MUUR_RECHTS` of het vakje rechts geblokkeerd is door een muur, rots, dier of de bordrand. Als het geblokkeerd is, wordt het gedeelte na `DAN` uitgevoerd; als het vrij is, wordt het gedeelte na `ANDERS` uitgevoerd. `ANDERS` is optioneel. Je kunt ook `MUUR_LINKS`, `MUUR_OMHOOG` en `MUUR_OMLAAG` gebruiken.

Voorbeeld:

```text
ALS MUUR_RECHTS DAN
  OMLAAG
  RECHTS 3
  OMHOOG
ANDERS
  HERHAAL 3
    RECHTS
  EINDE
EINDE
```

Herhalings- en voorwaardeblokken mogen worden genest tot 32 niveaus diep. Het programma stopt zodra Cruiser de ster bereikt, bij een botsing, na 1000 bewegingen of wanneer er meer dan 10.000 besturingsbewerkingen plaatsvinden zonder beweging.

### Wat niet in dit prototype zit

Het spel heeft vier vaste levels en geen levelskeuze, voortgangsopslag, pauzeknop, procedures, variabelen of visuele blokkeneditor. Het programma wordt in tekst geschreven.

### Starten en testen

Open `project.godot` met Godot 4.7.2 en druk op **F5**. Godot moet apart geïnstalleerd zijn; er zijn geen extra plug-ins nodig.

Voer vanuit de projectmap de tests uit met:

```text
godot --headless --path . --script res://tests/test_engine.gd
godot --headless --path . --script res://tests/test_game.gd
```

### Exporteren

De exportinstellingen staan in `export_presets.cfg`. Gebruik dezelfde Godot-versie en bijbehorende exporttemplates.

- **Web:** exporteer met `godot --headless --export-release Web build/web/index.html`. Serveer daarna de volledige map `build/web` via een webserver, bijvoorbeeld `python -m http.server 8000`. Open het HTML-bestand niet rechtstreeks vanaf schijf. Een browser met WebAssembly en WebGL 2 is vereist.
- **Windows:** exporteer met `godot --headless --export-release Windows build/windows/Cruiser.exe`. Houd `Cruiser.exe` en `Cruiser.pck` bij elkaar. De installer staat in `build/installer/Cruiser-Setup.exe` en installeert voor de huidige gebruiker zonder administratorrechten. De app en installer zijn niet digitaal ondertekend, dus Windows kan een waarschuwing tonen. De installer is gemaakt met de niet-commerciële versie van Inno Setup 7; controleer de licentie vóór commercieel gebruik.
- **Android:** exporteer met `godot --headless --export-debug Android build/android/Cruiser.apk`. Dit is een met een debug-sleutel ondertekende testversie voor arm64, niet voor de Play Store. Installeer met `adb install build/android/Cruiser.apk` of open het APK-bestand op een testtoestel. Verwijder eerst een anders ondertekende installatie met dezelfde app-ID (`be.razortechnologies.cruiser`).
- **iOS:** de exportpreset is voorbereid, maar er is nog geen iOS-app gebouwd. Exporteer op een Mac met Xcode en Godot-exporttemplates. Vul eerst de Apple **App Store Team ID** in, configureer daarna signing in Xcode en installeer op een testtoestel. Zie de [Godot-handleiding voor iOS](https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_ios.html).

Maak de uitvoermappen vooraf aan en plaats een leeg bestand `.gdignore` in `build`, zodat Godot de exportbestanden niet als projectassets importeert. Bouw de Windows-installer daarna met `ISCC installer/Cruiser.iss`.

---

## Français

### À propos du jeu

Programmez Cruiser à l’aide de commandes textuelles et guidez le véhicule jusqu’à l’étoile verte sur une grille de 16 × 16 cases. Le jeu comporte quatre niveaux :

1. **Le premier détour** — trouve les passages entre les murs.
2. **Entre les rochers** — traverse deux murs dont les passages sont à des hauteurs différentes.
3. **Le chemin en zigzag** — repère un motif que tu peux répéter.
4. **Anticipe** — utilise des conditions pour éviter les obstacles.

Les murs, les rochers et les animaux occupent chacun une case et bloquent le passage. Les animaux restent sur place : leur animation ne modifie pas le parcours. Le bord du plateau compte également comme un obstacle. Légende : jaune = Cruiser, vert = objectif, orange = mur, gris = rocher et violet = animal.

### Langue

Par défaut, l’interface, les astuces, les messages d’erreur et les commandes suivent la langue système utilisée par Godot. L’anglais, le néerlandais, le français et l’allemand sont pris en charge ; toute autre langue utilise l’anglais. Tu peux imposer une langue au démarrage, par exemple `build/windows/Cruiser.exe --language fr`. Le jeu ne possède pas de menu de sélection de langue.

### Jouer et utiliser les commandes

1. Écris ou modifie ton programme dans la zone de texte **TON PROGRAMME**. Chaque commande occupe une ligne.
2. Appuie sur **Démarrer** pour exécuter le programme automatiquement.
3. Appuie sur **Pas** pour suivre l’exécution mouvement par mouvement.
4. Appuie sur **Recommencer** pour replacer Cruiser au début du niveau actuel. Ton programme est conservé.
5. Après avoir atteint l’étoile, **Suivant** permet d’ouvrir le niveau suivant. Ce bouton est désactivé au dernier niveau.

L’exemple affiché dans chaque niveau sert de point de départ et peut être modifié. Le programme ne peut pas être modifié pendant son exécution. En cas de collision ou d’erreur de programmation, l’exécution s’arrête et le code peut être corrigé.

### Commandes de programmation

Les commandes ne sont pas sensibles aux majuscules. Les lignes vides et celles qui commencent par `#` sont ignorées.

| Action | Commande |
| --- | --- |
| Avancer d’une case | `DROITE`, `GAUCHE`, `HAUT` ou `BAS` |
| Avancer de plusieurs cases | Ajoute un nombre, par exemple `DROITE 4` |
| Répéter un bloc | `REPETER nombre ... FIN` |
| Vérifier à droite | `SI MUR_DROITE ALORS ... SINON ... FIN` |

Le nombre après une commande de déplacement est facultatif ; sans nombre, Cruiser avance d’une case. Les nombres de déplacement et de répétition doivent être compris entre 1 et 1000.

Un bloc de répétition se termine par `FIN`. La condition `MUR_DROITE` vérifie si la case à droite est bloquée par un mur, un rocher, un animal ou le bord du plateau. Si elle est bloquée, le bloc après `ALORS` est exécuté ; si elle est libre, le bloc après `SINON` est exécuté. `SINON` est facultatif. Tu peux aussi utiliser `MUR_GAUCHE`, `MUR_HAUT` et `MUR_BAS`.

Exemple :

```text
SI MUR_DROITE ALORS
  BAS
  DROITE 3
  HAUT
SINON
  REPETER 3
    DROITE
  FIN
FIN
```

Les blocs de répétition et de condition peuvent être imbriqués jusqu’à 32 niveaux. Le programme s’arrête lorsque Cruiser atteint l’étoile, en cas de collision, après 1000 déplacements ou après plus de 10 000 opérations de contrôle sans déplacement.

### Limites du prototype

Le jeu comporte quatre niveaux fixes et ne propose ni sélection de niveau, ni sauvegarde de progression, ni pause, ni procédures, ni variables, ni éditeur visuel par blocs. Le programme s’écrit en texte.

### Lancer et tester

Ouvre `project.godot` avec Godot 4.7.2 et appuie sur **F5**. Godot doit être installé séparément ; aucun plug-in supplémentaire n’est nécessaire.

Depuis le dossier du projet, lance les tests avec :

```text
godot --headless --path . --script res://tests/test_engine.gd
godot --headless --path . --script res://tests/test_game.gd
```

### Exporter

Les paramètres d’export se trouvent dans `export_presets.cfg`. Utilise la même version de Godot et ses modèles d’export correspondants.

- **Web :** exporte avec `godot --headless --export-release Web build/web/index.html`. Sers ensuite tout le dossier `build/web` depuis un serveur Web, par exemple avec `python -m http.server 8000`. N’ouvre pas le fichier HTML directement depuis le disque. Un navigateur prenant en charge WebAssembly et WebGL 2 est nécessaire.
- **Windows :** exporte avec `godot --headless --export-release Windows build/windows/Cruiser.exe`. Garde `Cruiser.exe` et `Cruiser.pck` ensemble. L’installateur `build/installer/Cruiser-Setup.exe` s’installe pour l’utilisateur actuel sans droits administrateur. L’application et l’installateur ne sont pas signés numériquement ; Windows peut afficher un avertissement. L’installateur a été créé avec la version non commerciale d’Inno Setup 7 ; vérifie la licence avant tout usage commercial.
- **Android :** exporte avec `godot --headless --export-debug Android build/android/Cruiser.apk`. Il s’agit d’une version de test signée avec une clé de débogage pour arm64, pas d’une version pour le Play Store. Installe-la avec `adb install build/android/Cruiser.apk` ou ouvre le fichier APK sur un appareil de test. Désinstalle d’abord toute version portant le même identifiant (`be.razortechnologies.cruiser`) mais signée différemment.
- **iOS :** le préréglage d’export est prêt, mais aucune application iOS n’a encore été créée. Exporte sur un Mac avec Xcode et les modèles d’export Godot. Renseigne d’abord l’**App Store Team ID** Apple, puis configure la signature dans Xcode et installe l’application sur un appareil de test. Consulte le [guide Godot pour iOS](https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_ios.html).

Crée les dossiers de sortie à l’avance et place un fichier `.gdignore` vide dans `build` pour éviter que Godot n’importe les fichiers exportés comme ressources du projet. Crée ensuite l’installateur Windows avec `ISCC installer/Cruiser.iss`.

---

## Deutsch

### Über das Spiel

Programmiere Cruiser mit Textbefehlen und steuere das Fahrzeug über ein 16 × 16 großes Spielfeld bis zum grünen Stern. Das Spiel hat vier Level:

1. **Der erste Umweg** — finde die Lücken zwischen den Mauern.
2. **Zwischen den Felsen** — durchquere zwei Mauern mit Öffnungen auf unterschiedlichen Höhen.
3. **Der Zickzackweg** — erkenne ein Muster, das du wiederholen kannst.
4. **Schau voraus** — verwende Bedingungen, um Hindernissen auszuweichen.

Mauern, Felsen und Tiere blockieren jeweils ein Feld. Tiere bleiben an ihrem Platz; ihre Animation verändert den Weg nicht. Auch der Spielfeldrand gilt als Hindernis. Legende: Gelb = Cruiser, Grün = Ziel, Orange = Mauer, Grau = Felsen und Lila = Tier.

### Sprache

Oberfläche, Hinweise, Fehlermeldungen und Programmierbefehle richten sich standardmäßig nach der von Godot verwendeten Systemsprache. Englisch, Niederländisch, Französisch und Deutsch werden unterstützt; bei anderen Sprachen wird Englisch verwendet. Die Sprache kann beim Start überschrieben werden, zum Beispiel mit `build/windows/Cruiser.exe --language de`. Im Spiel gibt es kein Sprachauswahlmenü.

### Spielen und Steuerung

1. Schreibe oder bearbeite dein Programm im Textfeld **DEIN PROGRAMM**. Jeder Befehl steht in einer eigenen Zeile.
2. Mit **Start** wird das Programm automatisch ausgeführt.
3. Mit **Schritt** kannst du die Ausführung Bewegung für Bewegung verfolgen.
4. **Zurücksetzen** bringt Cruiser an den Anfang des aktuellen Levels zurück. Dein Programm bleibt erhalten.
5. Sobald der Stern erreicht ist, kannst du mit **Weiter** das nächste Level öffnen. Im letzten Level ist diese Schaltfläche deaktiviert.

Das Beispielprogramm jedes Levels ist ein möglicher Startpunkt und kann geändert werden. Während der Ausführung ist das Programm gesperrt. Bei einem Zusammenstoß oder Programmierfehler wird die Ausführung angehalten und der Code kann bearbeitet werden.

### Programmierbefehle

Bei Befehlen wird nicht zwischen Groß- und Kleinschreibung unterschieden. Leere Zeilen und Zeilen, die mit `#` beginnen, werden ignoriert.

| Zweck | Befehl |
| --- | --- |
| Ein Feld weiterfahren | `RECHTS`, `LINKS`, `HOCH` oder `RUNTER` |
| Mehrere Felder fahren | Eine Anzahl ergänzen, zum Beispiel `RECHTS 4` |
| Einen Block wiederholen | `WIEDERHOLE Anzahl ... ENDE` |
| Rechts prüfen | `WENN WAND_RECHTS DANN ... SONST ... ENDE` |

Die Anzahl nach einem Bewegungsbefehl ist optional; ohne Anzahl fährt Cruiser ein Feld. Bewegungs- und Wiederholungsanzahlen müssen zwischen 1 und 1000 liegen.

Ein Wiederholungsblock endet mit `ENDE`. Die Bedingung `WAND_RECHTS` prüft, ob das Feld rechts durch eine Mauer, einen Felsen, ein Tier oder den Spielfeldrand blockiert ist. Ist es blockiert, wird der Abschnitt nach `DANN` ausgeführt; ist es frei, folgt der Abschnitt nach `SONST`. `SONST` ist optional. Du kannst auch `WAND_LINKS`, `WAND_HOCH` und `WAND_RUNTER` verwenden.

Beispiel:

```text
WENN WAND_RECHTS DANN
  RUNTER
  RECHTS 3
  HOCH
SONST
  WIEDERHOLE 3
    RECHTS
  ENDE
ENDE
```

Wiederholungs- und Bedingungsblöcke können bis zu 32 Ebenen tief verschachtelt werden. Das Programm endet, sobald Cruiser den Stern erreicht, bei einem Zusammenstoß, nach 1000 Bewegungen oder nach mehr als 10.000 Steuerungsoperationen ohne Bewegung.

### Grenzen des Prototyps

Das Spiel hat vier feste Level und bietet keine Levelauswahl, keinen Speicherstand, keine Pause, keine Prozeduren, keine Variablen und keinen visuellen Blockeditor. Programme werden als Text geschrieben.

### Starten und testen

Öffne `project.godot` mit Godot 4.7.2 und drücke **F5**. Godot muss separat installiert werden; zusätzliche Plug-ins sind nicht erforderlich.

Führe die Tests im Projektordner mit folgenden Befehlen aus:

```text
godot --headless --path . --script res://tests/test_engine.gd
godot --headless --path . --script res://tests/test_game.gd
```

### Exportieren

Die Exporteinstellungen stehen in `export_presets.cfg`. Verwende dieselbe Godot-Version und die dazugehörigen Exportvorlagen.

- **Web:** Exportiere mit `godot --headless --export-release Web build/web/index.html`. Stelle anschließend den gesamten Ordner `build/web` über einen Webserver bereit, zum Beispiel mit `python -m http.server 8000`. Öffne die HTML-Datei nicht direkt von der Festplatte. Ein Browser mit WebAssembly- und WebGL-2-Unterstützung ist erforderlich.
- **Windows:** Exportiere mit `godot --headless --export-release Windows build/windows/Cruiser.exe`. `Cruiser.exe` und `Cruiser.pck` müssen im selben Ordner bleiben. Der Installer `build/installer/Cruiser-Setup.exe` installiert die App für den aktuellen Benutzer ohne Administratorrechte. App und Installer sind nicht digital signiert; Windows kann deshalb eine Warnung anzeigen. Der Installer wurde mit der nicht-kommerziellen Version von Inno Setup 7 erstellt; prüfe vor kommerzieller Nutzung die Lizenz.
- **Android:** Exportiere mit `godot --headless --export-debug Android build/android/Cruiser.apk`. Dies ist eine mit einem Debug-Schlüssel signierte Testversion für arm64, keine Version für den Play Store. Installiere sie mit `adb install build/android/Cruiser.apk` oder öffne die APK-Datei auf einem Testgerät. Eine anders signierte Installation mit derselben App-ID (`be.razortechnologies.cruiser`) muss zuerst deinstalliert werden.
- **iOS:** Das Exportpreset ist vorbereitet, eine iOS-App wurde jedoch noch nicht erstellt. Exportiere auf einem Mac mit Xcode und den Godot-Exportvorlagen. Trage zuerst die Apple-**App Store Team ID** ein, richte danach das Signieren in Xcode ein und installiere die App auf einem Testgerät. Siehe die [Godot-Anleitung für iOS](https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_ios.html).

Lege die Ausgabeordner vorher an und platziere eine leere Datei `.gdignore` in `build`, damit Godot exportierte Dateien nicht als Projektressourcen importiert. Erstelle den Windows-Installer anschließend mit `ISCC installer/Cruiser.iss`.

---

## English

### About the game

Program Cruiser with text commands and guide the vehicle across a 16 × 16 grid to the green star. The game has four levels:

1. **The first detour** — find the gaps between the walls.
2. **Among the rocks** — pass through two walls with openings at different heights.
3. **The zigzag path** — spot a pattern you can repeat.
4. **Look ahead** — use conditions to avoid obstacles.

Walls, rocks, and animals each block one cell. Animals stay in place; their animation does not change the route. The edge of the board also counts as an obstacle. Color legend: yellow = Cruiser, green = goal, orange = wall, gray = rock, and purple = animal.

### Language

The interface, hints, error messages, and programming commands follow the system language used by Godot by default. English, Dutch, French, and German are supported; other system languages fall back to English. Override the language at launch, for example with `build/windows/Cruiser.exe --language en`. There is no in-game language menu.

### Playing and controls

1. Write or edit your program in the **YOUR PROGRAM** text area. Put each command on its own line.
2. Press **Start** to run the program automatically.
3. Press **Step** to follow execution one movement at a time.
4. Press **Reset** to return Cruiser to the start of the current level. Your program is kept.
5. After reaching the star, **Next** becomes available to open the next level. It is disabled on the last level.

Each level starts with an example program that you can edit. The editor is locked while a program is running. A collision or programming error stops execution so you can edit the code.

### Programming commands

Commands are case-insensitive. Blank lines and lines beginning with `#` are ignored.

| Purpose | Command |
| --- | --- |
| Move one cell | `RIGHT`, `LEFT`, `UP`, or `DOWN` |
| Move several cells | Add a count, for example `RIGHT 4` |
| Repeat a block | `REPEAT count ... END` |
| Check the right side | `IF WALL_RIGHT THEN ... ELSE ... END` |

The count after a movement command is optional; without one, Cruiser moves one cell. Movement and repeat counts must be between 1 and 1000.

A repeat block closes with `END`. The `WALL_RIGHT` condition checks whether the cell to the right is blocked by a wall, rock, animal, or the edge of the board. If blocked, the branch after `THEN` runs; if clear, the branch after `ELSE` runs. `ELSE` is optional. You can also use `WALL_LEFT`, `WALL_UP`, and `WALL_DOWN`.

Example:

```text
IF WALL_RIGHT THEN
  DOWN
  RIGHT 3
  UP
ELSE
  REPEAT 3
    RIGHT
  END
END
```

Repeat and conditional blocks can be nested up to 32 levels deep. A program stops when Cruiser reaches the star, on a collision, after 1000 movements, or after more than 10,000 control operations without moving.

### Prototype limitations

The game has four fixed levels and does not include level selection, saved progress, a pause button, procedures, variables, or a visual block editor. Programs are written as text.

### Running and testing

Open `project.godot` with Godot 4.7.2 and press **F5**. Godot must be installed separately; no extra plug-ins are required.

Run the tests from the project directory:

```text
godot --headless --path . --script res://tests/test_engine.gd
godot --headless --path . --script res://tests/test_game.gd
```

### Exporting

Export presets are in `export_presets.cfg`. Use the same Godot version and its matching export templates.

- **Web:** export with `godot --headless --export-release Web build/web/index.html`. Serve the entire `build/web` directory from a web server, for example with `python -m http.server 8000`. Do not open the HTML file directly from disk. A browser with WebAssembly and WebGL 2 support is required.
- **Windows:** export with `godot --headless --export-release Windows build/windows/Cruiser.exe`. Keep `Cruiser.exe` and `Cruiser.pck` together. The installer at `build/installer/Cruiser-Setup.exe` installs for the current user without administrator rights. The app and installer are unsigned, so Windows may show a warning. The installer was made with the non-commercial version of Inno Setup 7; check its license before commercial use.
- **Android:** export with `godot --headless --export-debug Android build/android/Cruiser.apk`. This is a debug-key-signed arm64 test build, not a Play Store release. Install it with `adb install build/android/Cruiser.apk` or open the APK on a test device. Uninstall any differently signed app with the same ID (`be.razortechnologies.cruiser`) first.
- **iOS:** the export preset is prepared, but an iOS app has not been built. Export on a Mac with Xcode and Godot export templates. Enter the Apple **App Store Team ID** first, then configure signing in Xcode and install on a test device. See the [Godot iOS guide](https://docs.godotengine.org/en/stable/tutorials/export/exporting_for_ios.html).

Create the output directories first and place an empty `.gdignore` file in `build` so Godot does not import exported files as project assets. Then build the Windows installer with `ISCC installer/Cruiser.iss`.

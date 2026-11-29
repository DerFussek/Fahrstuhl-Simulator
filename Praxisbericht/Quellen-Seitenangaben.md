# Quellen und Fundstellen im Praxisbericht (Stand 29.11.2026)

Nur zum Nachschlagen für Til. Der Bericht selbst ist **nicht** verändert.

Die Seitenzahlen der Seminarunterlagen sind die gedruckten Seitenzahlen unten auf der Seite („Chapter 4 - 23“ = S. 4-23). Im PDF liegt die physische Seite bei T315C-04 immer eine Seite dahinter (S. 4-23 = PDF-Seite 24); bei allen anderen Unterlagen stimmen gedruckte und physische Seite überein.

Legende zur Spalte **Geprüft**:
- **ja**: Ich habe die Stelle am 29.11. im Originaltext gelesen, und sie deckt die Aussage im Bericht.
- **sinngemäß**: Die Stelle passt zum Thema, der Bericht fasst sie aber freier zusammen. Bitte kurz selbst lesen.
- **schwach**: Die Seite stützt die Aussage nur am Rande. Hier würde ich die Angabe vor der Abgabe noch einmal anpassen.
- **nicht geprüft**: Das konnte ich diesmal nicht nachlesen (siehe Hinweis).

---

## Kapitel 3.1 Ebenen der Automatisierung

| Aussage im Bericht | Quelle, Stelle | Was dort steht | Geprüft |
|---|---|---|---|
| Aufgaben werden in Ebenen gegliedert, die die Automatisierungspyramide bilden; Grundlage für Abb. 1 | Meudt/Pohl/Metternich 2017 [1], ganzer Bericht (Literaturüberblick, ohne Seitenangabe) | Vergleich verschiedener Pyramidenmodelle mit 3 bis 7 Ebenen | sinngemäß (nur Kurzfassung gelesen, keine Seitenangabe im Bericht) |
| Feld-, Steuerungs-, Prozessleit-, Betriebsleit-(MES) und Unternehmensebene (ERP); Grundlage für Abb. 1 | Babel 2024 [2], Abschn. 6.2 „Die Automatisierungspyramide von 1985“ mit 6.2.1 bis 6.2.5 (Kapitel umfasst S. 125–227) | Unterabschnitte 6.2.1 Feldebene, 6.2.2 SPS-Ebene, 6.2.3 SCADA-Ebene, 6.2.4 MES-Ebene, 6.2.5 ERP-Ebene | ja |
| Nach unten weniger Daten, dafür Echtzeit; Ebenen uneinheitlich benannt | Heinrich/Linke/Glöckler 2020 [7], Abschn. 1.2 „Automatisierungspyramide“ (Kapitel S. 1–29) | „kleine Datenmengen mit hoher Geschwindigkeit … Echtzeitanforderungen“; Prozessleitebene kann weiter in Anlagen-, Gruppen- und Einzelleitebene unterteilt werden | ja (Echtzeit), sinngemäß (uneinheitliche Benennung) |

## Kapitel 3.2 Prozessleitsysteme und System 800xA

| Aussage im Bericht | Quelle, Stelle | Was dort steht | Geprüft |
|---|---|---|---|
| PLS fasst Steuerungs- und Prozessleitebene zusammen, Änderungen im Betrieb, Redundanz, Prozessindustrie | Heinrich u. a. 2020 [7], Abschn. 1.4 „Grundkonzepte moderner Fertigung“ | Begriff Prozessleittechnik (entstanden um 1980 bei Bayer), Rund-um-die-Uhr-Betrieb, „Redundanzkonzepte … hohe Zuverlässigkeit“ | sinngemäß |
| Abb. 2 Topologie | T32x-02 System Architecture, S. 2-10 | Abschnitt 2.4 System Topology mit dem Bild | ja |
| System 800xA ist das PLS von ABB | T32x-02, S. 2-3 | 2.2 System Overview: „comprehensive process automation system“, mehr als ein klassisches DCS | ja |
| Fremd-SPS nur über Connectivity-Pakete angebunden | T32x-02, S. 2-6 | 2.2.2.1 Controller Integration: „connectivity packages … to bring 3rd party PLCs and DCS systems into an 800xA environment“ | ja |
| Aspect Objects, Aspekte | T32x-02, S. 2-7 | 2.3.1 Aspects and Objects: Ventil, Reaktor; Aspekte wie Grafik, Faceplate, Alarmliste, Trend | ja |
| Aspect Server = Kern, Connectivity Server | T32x-02, S. 2-11 | 2.4.2 Aspect Server: „It is the heart of the 800xA system“ | ja (Connectivity Server steht auf den Folgeseiten, bitte kurz prüfen) |
| Control Network, Feldbusse | T32x-02, S. 2-12 | 2.4.7 Control Network: „predictable response times“; „Field buses are used to interconnect field devices … normally via a controller“ | ja |
| Grafikbilder als Bedienbilder aus Grafikelementen | T32x-09 Graphic Displays, S. 9-3 bis 9-4 | 9.2.2 Graphic Aspects: Graphic Element Aspect (Bausteine), Graphic Display Aspect (für den Bediener) | ja |

## Kapitel 3.3 ABB AC 800M und Control Builder M

| Aussage im Bericht | Quelle, Stelle | Was dort steht | Geprüft |
|---|---|---|---|
| Aufbau AC 800M: CPU, bis 12 Kommunikationsmodule, S800-E/A, Hutschiene; Abb. 3 | T315C-05 AC 800M Hardware, S. 5-4 | 5.2.1 AC 800M Controller, Liste der Einheiten und Bild | ja |
| CPU aus Basisplatte und Prozessormodul PM8xx, teils redundant | T315C-05, S. 5-7 bis 5-8 | 5.3.1 Components (TP830, PM8xx), Tabelle mit Redundanz je Prozessormodul | ja |
| dasselbe | AC 800M Controller Hardware (öffentliches Handbuch) [9], ohne Seitenangabe | Hardware-Handbuch | nicht geprüft (keine Seite angegeben) |
| Soft Controller bildet den AC 800M auf dem PC nach | T315C-05, S. 5-70 | 5.14.2 Using the SoftController | ja (dass er sich „wie ein echter Controller“ verhält, steht auf S. 5-72) |
| dasselbe | Compact Control Builder Getting Started [10], ohne Seitenangabe | | nicht geprüft |
| Tasks mit Intervall und Priorität, Fast/Normal/Slow 50/250/1000 ms | T315C-10 Task Assignment, S. 10-6 bis 10-7 | 10.3.1 Interval Time: „Default values are 50 ms (Fast), 250 ms (Normal) and 1000 ms (Slow)“; 10.3.2 Priority | ja |
| dasselbe | AC 800M Configuration [11], ohne Seitenangabe | | nicht geprüft |
| Zyklus: Input Copy, Code ausführen, Output Copy; Abb. 4 | T315C-10, S. 10-3 | 10.2.1: „copies the states of all connected input signals into RAM (Input Copy) … executes the code … copies the results … (Output Copy). This is called a cycle or a scan.“ | ja |
| Programmierung in den Sprachen nach IEC 61131-3 | T315C-04 Project Framework, S. 4-31 | „Programs can be programmed using any of the 5 IEC 61131-3 languages.“ | ja |
| dasselbe | DIN EN 61131-3 [12], ohne Seitenangabe | Norm | nicht geprüft (Norm liegt nicht vor) |
| Funktion ohne Gedächtnis, Funktionsbaustein speichert Zustand, wird instanziiert | John/Tiegelkamp 2009 [14], S. 22 | Seite liegt im Kapitel „Bausteine der IEC 61131-3“ (S. 21–68) | nicht geprüft (Seite nicht nachgelesen, nur Kapitelzuordnung bestätigt) |
| Control Builder ergänzt Control Modules und Diagramme als POUs | T315C-04, S. 4-23 | 4.6.1 Program Organization Units: „The Control Builder also considers Control Modules and Diagrams as POUs.“ | ja |
| Control Modules: Reihenfolge legt das System fest | T315C-04, S. 4-30 | 4.6.5 Code Pane: „The execution order for control modules is set up by the system“ | ja |
| dasselbe | T315C-06 Libraries, S. 8-5 | 8.2.4 Data Types, 8.2.5 Diagram Types | **schwach**: Control Modules werden dort nicht behandelt |
| dasselbe | AC 800M Configuration [11] | | nicht geprüft |
| Diagramme tauschen Daten über Communication Variables aus | T315C-07 Variables, S. 7-4 | 7.2.1.2: „communication variables are used for cyclic communication between diagrams, programs …“ | ja |
| dasselbe | T315C-12 Diagrams, S. 12-4 | Verbindungen im FD-Editor, Split/Join-Blöcke | **schwach**: Communication Variables kommen auf dieser Seite nicht vor |
| Projekt aus Bibliotheken, Applications, Controllern mit Tasks | T315C-04, S. 4-2, 4-10 bis 4-14 | 4.2.1 Hierarchie Control Network/Project; 4.3.4.1 Libraries, 4.3.4.2 Applications, 4.3.4.3 Controllers (S. 4-14 auch die drei Standard-Tasks) | ja |
| Typen und Instanzen | T315C-06, S. 8-4 | 8.2.2 Types and Instances (Beispiel Ventiltyp) | ja |
| dasselbe | Getting Started [10] | | nicht geprüft |
| ArrayObject, CreateArray, GetArray, PutArray, InsertArray | CBM-Online-Hilfe [18] | deine Screenshots vom 25.11. | ja (keine Seiten, Online-Hilfe) |

## Kapitel 3.4 Sammelsteuerung von Aufzügen

| Aussage im Bericht | Quelle, Stelle | Was dort steht | Geprüft |
|---|---|---|---|
| Tabelle 2 Steuerungsarten | Unger 2025 „Elektrische Steuerung und Steuerungsarten“ [6], Abschn. 7.2 bis 7.5 (Kapitel S. 117–132) | 7.2 Ein-Knopf, 7.3 Zwei-Knopf, 7.4 Gruppe, 7.5 Zielwahl | ja |
| Richtungsprinzip, Gegenrichtung wird nicht mitgenommen | Unger [6], Abschn. 7.3 Zwei-Knopf-Steuerung | | sinngemäß |
| dasselbe | AMEV Aufzug 2022 [19], S. 45–47 | | nicht geprüft (siehe Hinweis) |
| Verriegelungskontakt im Sicherheitskreis, Abschaltung in der Hardware | Unger [6], Abschn. 7.1 Steuerschrank | Steuerung überwacht den Sicherheitskreis | sinngemäß (der Kontakt selbst steht in 9.3) |
| dasselbe | Unger „Türen“ [20], Abschn. 9.3 Schiebetüren (Kapitel S. 145–164) | „Verriegelungskontaktschalter … als Öffner ausgeführt und in den Sicherheitskreis …“ | ja |
| Lichtschranke/Lichtleiste öffnet schließende Tür wieder | Unger [20], Abschn. 9.11 Türüberwachungseinrichtungen | Lichtstrahl mit Reflektor, bei Unterbrechung „Signal an die Türsteuerung zum reversieren“ | ja |
| dasselbe | DIN EN 81-20 [21], ohne Seitenangabe | Norm | nicht geprüft |
| Offenhaltezeit 3 bis 6 s | AMEV [19], S. 77 | | nicht geprüft (siehe Hinweis) |

## Kapitel 7 Test

| Aussage im Bericht | Quelle, Stelle | Was dort steht | Geprüft |
|---|---|---|---|
| Test gegen Simulation = virtuelle Inbetriebnahme, Fehler früher beheben | Kübler/Krebser/Verl 2024 [22], Abschn. 12.1 Einleitung (Kapitel S. 193–211) | Ziel der VIBN: „vorgezogene Validierung, Fehlerfindung und -behebung“, damit die reale Inbetriebnahme schneller geht | ja |
| Tests von Hand lassen sich nicht exakt wiederholen | Kübler u. a. [22], Abschn. 12.4 | VIBN bleibt „fehleranfällig, die Tests werden manuell ausgeführt“ | sinngemäß (dort steht „fehleranfällig“, nicht „nicht wiederholbar“) |

---

## Hinweise

- **Springer-Kapitel:** Im Bericht stehen nur Abschnittsnummern. Die Seitenspanne des ganzen Kapitels habe ich ergänzt. Die genaue Druckseite eines Abschnitts steht im Kapitel-PDF, das du über den DHBW-Zugang laden kannst.
- **AMEV (S. 45–47 und S. 77):** Die Seiten stammen aus der Recherche vom 18.11. Diesmal konnte ich das PDF nicht durchsuchen. Bitte die beiden Stellen selbst nachschlagen.
- **Öffentliche ABB-Handbücher [9], [10], [11]:** Sie stehen ohne Seitenangabe im Bericht, weil die Aussagen mit Seite aus den Seminarunterlagen belegt sind.
- **Zwei schwache Angaben (T315C-06 S. 8-5 und T315C-12 S. 12-4):** Wenn du willst, ersetze ich sie durch passendere Seiten. Für Control Modules passt schon S. 4-30, für Communication Variables S. 7-4.
- Die Nummern in eckigen Klammern entsprechen dem aktuellen Literaturverzeichnis im PDF.

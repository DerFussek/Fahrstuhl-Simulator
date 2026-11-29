#import "../vorlage.typ": todo, offen, code-abbildung, abbildung-folgt

// Richtwert: ca. 2,5 Seiten (gekuerzt 25.11.2026). Code-Ausschnitte in Anhang A,
// vollstaendiger Code im Repository.
= Umsetzung <kap:umsetzung>

== Vorgehen und Arbeitsteilung <kap:vorgehen>

Das Projekt lief vom 26.10. bis 13.11.2026. In den ersten drei bis vier Tagen sammelte die Gruppe Ideen, skizzierte die Anlage und zeichnete die Abläufe als Diagramme (@anh:skizzen); daraus entstanden die Anforderungen (@kap:anforderungen). Auf Vorgabe des Betreuers setzte die Gruppe danach zuerst gemeinsam die Türsteuerung `DT_Door` um, um Control Builder M und Structured Text kennenzulernen.

Der gemeinsame Versuch, den Sortieralgorithmus der Zielliste direkt in Structured Text zu entwickeln, scheiterte. Auf Rat des Betreuers setzten drei Untergruppen deshalb je eine eigene Lösung in einer Programmiersprache ihrer Wahl um, testeten sie gegenseitig und wählten die beste aus (@kap:test-prototyp). In der letzten Woche wurden der Algorithmus eingebunden, die Taster angeschlossen, LED-Steuerung und Schachttüren umgesetzt und die Grafikbilder erstellt, die erstmals sichtbar machten, ob die Steuerung wie gewünscht arbeitete.

== Prototyp und Übertragung nach Structured Text <kap:uebertragung>
Die Untergruppe des Verfassers entwickelte den Algorithmus in C++, da sie diese Sprache am besten beherrschte; so ließ sich die Logik unabhängig von Control Builder M entwickeln und testen. Der Prototyp enthält bereits die Funktionen `SortBetweenLimits`, `InsertBetweenLimits` und `AddTargetToList` der endgültigen Umsetzung und liegt im Repository des Projekts (@anh:st).

Für die Übertragung wandelte das KI-Werkzeug Claude (#link(<kap:ki>)[KI-Anmerkung]) den C++-Code in Structured Text um, wobei jede Funktion einem Function Block entspricht. Die erste Version griff noch mit `TargetList[i]` auf Listen zu, was Control Builder M nicht kennt; mit Screenshots der Dokumentation zu den Array-Funktionen entstand eine zweite Version. In der virtuellen Maschine fielen drei weitere Fehler auf: Indizes begannen wie in C++ bei 0 statt bei 1, der Zähler `TargetCount` wurde zwischen den Bausteinen nicht richtig weitergegeben, und `InsertArray` verlor bei voller Liste das letzte Element, weil ein `ArrayObject` anders als ein `std::vector` nicht mitwächst. Die Logik selbst musste nicht geändert werden; @tab:uebertragung fasst die Unterschiede zusammen.

#figure(
  table(
    columns: (auto, 1fr, 1fr),
    table.header([*Merkmal*], [*C++-Prototyp*], [*Structured Text*]),
    [Liste], [`std::vector<Target>`], [`ArrayObject` mit Zähler `TargetCount`],
    [Zugriff], [`TargetList[i]`, `insert()`], [`GetArray`, `PutArray`, `InsertArray`],
    [Erster Index], [0, „kein Wechsel“ = −1], [1, „kein Wechsel“ = 0],
    [Volle Liste], [`std::vector` wächst mit], [Abfrage vor `InsertArray`],
  ),
  caption: [Unterschiede zwischen C++-Prototyp und Structured Text],
) <tab:uebertragung>

== Bausteine in Control Builder M <kap:bausteine>
Das Projekt besteht aus der Bibliothek `DT_FahrstuhlLib` mit den Typen aller Bausteine, der Application `TD_Appl` und dem Soft Controller `Controller_TD`, in dessen Task `Normal` die Application läuft. Die Function Blocks der Zielliste werden in `TD_Gondel` aufgerufen, alle übrigen Bausteine sind Control Modules in den Diagrammen `DT_Gondel` und `DT_Door` (@abb:systemaufbau). `TD_Gondel` schreibt die Zustände der 16 Taster in jedem Zyklus in drei ArrayObjects, bildet für jeden gedrückten Taster ein `Target` und übergibt es an `AddTargetToList`; die zugehörigen Code-Stellen enthält @anh:st.

Die Türsteuerung `DT_Door` erfüllt die sicherheitsrelevanten Anforderungen A6 bis A8. Weil Taster und Lichtschranke nur kurz aktiv sind, die Tür aber mehrere Zyklen bis zur Endlage braucht, sind `Oeffnen` und `Schliessen` als Merker mit Selbsthaltung umgesetzt: Ein Ereignis setzt den Merker, erst die Endlage setzt ihn zurück. Das Öffnen setzt `Schliessen` sofort zurück und hat damit Vorrang (A7), wie der Code-Ausschnitt aus `DT_Door` zeigt.

#code-abbildung(
  "../ControlBuilder/DT_FahrstuhlLib/ControlModuleTypes/DT_Door.st",
  [Öffnen mit Selbsthaltung im Control Module DT_Door, eigene Darstellung],
  zeilen: (62, 71),
) <abb:door-code>

Ankunft und Öffnungsanforderung wertet der Baustein als steigende Flanke aus, damit die Tür nicht in jedem Zyklus neu öffnet. Die Offenhaltezeit von 5~s (A8) misst ein `Timer`, der angehalten wird, solange Lichtschranke oder Tür-auf-Taster aktiv sind. Die Fahrtfreigabe `EnableGondel := EndlageZu and not Oeffnen` ist nur bei geschlossenen Türen ohne anstehendes Öffnen aktiv (A6).

== Visualisierung <kap:visualisierung>
Die Grafikbilder ersetzen die fehlende Anlage und dienen zugleich zur Bedienung (@abb:visualisierung). Das Grafikbild „Fahrstuhl Schacht“ zeigt die Stockwerke mit Außentastern und enthält eingebettet ein Grafikbild der Kabine. Taster und Lichtschranke werden per Klick betätigt, Kabine, Türen und Leuchten folgen den Werten der Steuerung.

#figure(
  image("../bilder/grafikbild-fahrstuhl-schacht.png", width: 58%),
  caption: [Grafikbild „Fahrstuhl Schacht“: Schacht mit Schachttüren (links), Außentaster (oben), eingebettete Kabinenansicht (unten), Quelle: Screenshot ABB Control Builder M, Version #offen[Versionsnummer]],
) <abb:visualisierung>

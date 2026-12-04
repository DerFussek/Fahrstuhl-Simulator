#import "../vorlage.typ": todo, offen, code-abbildung, abbildung-folgt

// Richtwert: ca. 2,5 Seiten (gekuerzt 25.11.2026). Code-Ausschnitte in Anhang A,
// vollstaendiger Code im Repository.
= Umsetzung <kap:umsetzung>

== Vorgehen und Arbeitsteilung <kap:vorgehen>

Das Projekt lief vom 26.10. bis 13.11.2026. In den ersten drei bis vier Tagen sammelte die Gruppe Ideen, skizzierte die Anlage und zeichnete die Abläufe als Diagramme (@anh:skizzen); daraus entstanden die Anforderungen (@kap:anforderungen). Auf Vorgabe des Betreuers setzte die Gruppe danach zuerst gemeinsam die Türsteuerung `DT_Door` um, um sich in Control Builder M und Structured Text einzuarbeiten.

Der erste gemeinsame Versuch, den Sortieralgorithmus für die Zielliste direkt in Structured Text zu entwickeln, scheiterte. Auf Rat des Betreuers erarbeiteten daraufhin drei Untergruppen jeweils eigene Lösungsansätze in einer frei gewählten Programmiersprache, testeten diese gegenseitig und wählten den besten Entwurf aus (@kap:test-prototyp). In der letzten Projektphase folgten die Integration des Algorithmus, die Anbindung der Taster, die Umsetzung der LED-Anzeigen und Schachttüren sowie der Aufbau der Grafikbilder, durch die das Programm erstmals grafisch getestet werden konnte.

== Prototyp und Übertragung nach Structured Text <kap:uebertragung>
Die Untergruppe des Verfassers entwickelte den Algorithmus in C++; dadurch ließ sich die Logik unabhängig von Control Builder M entwickeln und testen. Der Prototyp umfasst bereits die Funktionen SortBetweenLimits, InsertBetweenLimits und AddTargetToList der späteren Umsetzung und befindet sich im Repository des Projekts (@anh:st).

Für die Übertragung wandelte die KI Claude (#link(<kap:ki>)[KI-Anmerkung]) den C++ Code in Structured Text um, wobei jede Funktion einem Function Block entspricht. Die erste Version griff noch mit `TargetList[i]` auf Listen zu, was Control Builder M nicht kennt; mit Screenshots der Dokumentation zu den Array-Funktionen entstand eine zweite Version. In der virtuellen Maschine fielen drei weitere Fehler auf: Indizes begannen wie in C++ bei 0 statt bei 1, der Zähler `TargetCount` wurde zwischen den Bausteinen nicht richtig weitergegeben, und `InsertArray` verlor bei voller Liste das letzte Element, weil ein `ArrayObject` anders als ein `std::vector` nicht mitwächst. 

== Bausteine in Control Builder M <kap:bausteine>
Das Projekt umfasst die Bibliothek `DT_FahrstuhlLib` mit den verschiedenen Bausteinen, die Application `TD_Appl` sowie den Soft Controller `Controller_TD`, dessen Task `Normal` die Application ausführt. Die Function Blocks für die Zielliste werden in `TD_Gondel` aufgerufen, während alle weiteren Bausteine als Control Modules in den Diagrammen `DT_Gondel` und `DT_Door` angeordnet sind (@abb:systemaufbau). In jedem Zyklus schreibt `TD_Gondel` die Zustände der 16 Taster in drei ArrayObjects, erzeugt für jeden betätigten Taster ein `Target` und übergibt dieses an `AddTargetToList`; die Code-Stellen befinden sich in @anh:st.

Die Türsteuerung `DT_Door` deckt die sicherheitsrelevanten Anforderungen A6 bis A8 ab. Da Taster und Lichtschranke nur kurz ansprechen, die Tür aber mehrere Zyklen bis zur Endlage benötigt, sind `Oeffnen` und `Schliessen` als Merker mit Selbsthaltung ausgeführt: Ein auslösendes Ereignis setzt den jeweiligen Merker, erst das Erreichen der Endlage löscht ihn wieder. Beim Öffnen wird `Schliessen` direkt zurückgesetzt, sodass das Öffnen Vorrang hat (A7), wie der Code-Ausschnitt aus `DT_Door` veranschaulicht.

#code-abbildung(
  "../ControlBuilder/DT_FahrstuhlLib/ControlModuleTypes/DT_Door.st",
  [Öffnen mit Selbsthaltung im Control Module DT_Door, eigene Darstellung],
  zeilen: (62, 71),
) <abb:door-code>

Ankunft und Öffnungsanforderung wertet der Baustein über eine steigende Flanke aus, damit die Tür nicht in jedem Zyklus erneut öffnet. Die Offenhaltezeit von 5~s (A8) läuft über einen `Timer`, der pausiert, solange Lichtschranke oder Tür-auf-Taster aktiv sind. Die Fahrtfreigabe `EnableGondel := EndlageZu and not Oeffnen` ist nur aktiv bei geschlossener Tür und ohne aktives Öffnungssignal (A6).

== Grafikbilder <kap:visualisierung>
Die Grafikbilder ersetzen die fehlende Anlage und dienen zugleich zur Bedienung (@abb:visualisierung). Das Grafikbild „Fahrstuhl Schacht“ stellt die Stockwerke mit den Außentastern dar und bindet das Grafikbild der Kabine ein. Taster und Lichtschranke lassen sich per Klick auslösen, während Kabine, Türen und Anzeigen die Signale der Steuerung wiedergeben.

#figure(
  image("../bilder/grafikbild-fahrstuhl-schacht.png", width: 70%),
  caption: [Grafikbild „Fahrstuhl Schacht“: Schacht mit Schachttüren (links), Außentaster (oben), eingebettete Kabinenansicht (unten), Quelle: Screenshot ABB Control Builder M, Version #offen[Versionsnummer]],
) <abb:visualisierung>

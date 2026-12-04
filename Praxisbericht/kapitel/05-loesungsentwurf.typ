#import "../vorlage.typ": todo, abbildung-folgt

// Richtwert: ca. 3,5 Seiten (gekuerzt 25.11.2026). Das wichtigste Kapitel:
// warum die Steuerung so gebaut ist.
= Lösungsgenerierung und -bewertung <kap:loesungsentwurf>

== Systemaufbau und Ablauf einer Fahrt

Die Steuerung besteht aus neun Bausteinen für Ruf- und Zielverwaltung, Motor- und Türsteuerung sowie die Leuchten der Taster (@abb:systemaufbau). Der Kernbaustein `TD_Gondel` liest die sechs Innen- und zehn Außentaster aus und verwaltet die Zielliste, deren Einträge aus Stockwerk und Richtung bestehen; neue Ziele sortiert `AddTargetToList` ein, erreichte löscht `TD_RemoveAtIndex` (@kap:zielliste). Das erste Ziel geht als `ZielStock` an `TD_MotorController`, der die Gondelposition und beim Erreichen des Ziels das Signal `Done` zurückgibt. Die Türsteuerung `DT_Door` bewegt Kabinen- und Schachttüren und meldet mit `EnableGondel`, dass alle Türen geschlossen sind; erst die UND-Verknüpfung mit `HatZiel` gibt den Motor frei. `TD_LedSteuerung` beleuchtet die Taster der offenen Rufe.

#figure(
  image("../bilder/systemaufbau.svg", width: 100%),
  caption: [Systemaufbau der Aufzugssteuerung, eigene Darstellung, mit KI-Unterstützung umgesetzt],
) <abb:systemaufbau>

@abb:ablauf zeigt den Ablauf einer Fahrt. Rufbearbeitung sowie Fahrt- und Türablauf arbeiten parallel, sodass neue Rufe auch während einer Fahrt das Fahrtziel ändern können. Sobald die Liste ein Ziel enthält, ist `HatZiel` gesetzt; eine offene Tür schließt nach fünf Sekunden oder sofort mit dem Tür-zu-Taster (A8), Lichtschranke und Tür-auf-Taster haben dabei Vorrang (A7). Erst bei geschlossenen Türen fährt die Gondel (A6). Am Ziel setzt `TD_MotorController` das Signal `Done`, `DT_Door` öffnet Kabinen- und Schachttür, und `TD_Gondel` löscht das Ziel.

#figure(
  image("../bilder/ablauf-gesamt.svg", width: 90%),
  caption: [Ablauf vom Ruf bis zur Fahrt, eigene Darstellung, mit KI-Unterstützung umgesetzt],
) <abb:ablauf>

== Lösungsvarianten für die Rufverwaltung <kap:varianten>
Die Rufverwaltung legt fest, in welcher Reihenfolge die Gondel die Rufe bedient, und muss dabei das Richtungsprinzip einhalten (A3, @kap:sammelsteuerung). Die Gruppe diskutierte vier Ansätze:

+ *Rufspeicher ohne Zielliste:* Je ein Array für Innenrufe, Außenrufe hoch und Außenrufe runter mit einem Eintrag pro Stockwerk. Die Gondel prüft in jedem Stockwerk, ob ein Ruf in Fahrtrichtung ansteht, und wechselt die Richtung erst, wenn in Fahrtrichtung keiner mehr offen ist (Flussdiagramme in @anh:skizzen).
+ *Feste Umkehrpunkte:* Kommt während einer Aufwärtsfahrt ein Ruf nach unten, wird am höchsten Ziel ein Umkehrpunkt gesetzt; später eingehende Rufe weiter oben werden erst bei der nächsten Aufwärtsfahrt bedient. Das verkürzt in hohen Gebäuden die Wartezeit in Gegenrichtung.
+ *Einsortieren in eine sortierte Liste:* Jeder neue Ruf wird an der passenden Stelle der Zielliste einsortiert, die dadurch immer sortiert bleibt.
+ *Liste bei jedem Ruf neu sortieren:* Die Liste wird bei jedem Ruf aus allen Zielen komplett neu aufgebaut.

#figure(
  table(
    columns: (1fr, auto, auto, auto, auto),
    align: (left, center, center, center, center),
    table.header(
      [*Variante*], [*Richtungs-\ prinzip (A3)*], [*Fahr-\ verhalten*], [*Geringe\ Komplexität*], [*Geringer\ Rechenaufwand*],
    ),
    [1 Rufspeicher ohne Zielliste], [+], [--], [+], [+],
    [2 Feste Umkehrpunkte], [o], [+], [--], [o],
    [3 Einsortieren in sortierte Liste], [+], [+], [o], [+],
    [4 Bei jedem Ruf neu sortieren], [+], [+], [o], [--],
  ),
  caption: [Bewertung der Lösungsvarianten für die Rufverwaltung (+ gut, o mittel, -- schlecht)],
) <tab:varianten>

@tab:varianten zeigt die Bewertung. Ohne Zielliste müsste die Gondel in jedem Stockwerk anhalten, um über die Weiterfahrt zu entscheiden, und würde ruckartig fahren. Feste Umkehrpunkte bringen bei sechs Stockwerken kaum Nutzen, erhöhen aber die Komplexität deutlich. Die vollständige Neusortierung kostet nur Rechenaufwand, da beim Einsortieren ohnehin keine unsortierte Liste entstehen kann. Die Wahl fiel deshalb auf das Einsortieren, das bereits teilweise umgesetzt war, was bei noch etwa zwei verbleibenden Wochen den Ausschlag gab.

== Algorithmus der Zielliste <kap:zielliste>

Der Function Block `AddTargetToList` erhält die Zielliste, den neuen Ruf aus Stockwerk und Richtung und die Gondelposition (linke Seite von @abb:addtarget). Ist die Liste voll oder gibt es den Ruf schon, wird er ignoriert (A4). Steht die Gondel im Stockwerk des Rufs und zeigt er in Fahrtrichtung, öffnet sich nur die Tür (A5); in eine leere Liste kommt der Ruf als erstes Ziel.

#figure(
  image("../bilder/add-target.svg", width: 90%),
  caption: [Einsortieren eines Rufs mit `AddTargetToList`, eigene Darstellung, mit KI-Unterstützung umgesetzt],
) <abb:addtarget>

Die Liste besteht aus bis zu drei Abschnitten, die die Gondel nacheinander abfährt (rechte Seite von @abb:addtarget). Grundlage ist die Startrichtung: aufwärts, wenn die Gondel unter dem ersten Ziel steht, abwärts, wenn sie darüber steht, sonst die Richtung des ersten Ziels. Abschnitt 1 enthält die noch erreichbaren Ziele in Startrichtung, Abschnitt 2 die Ziele in Gegenrichtung und Abschnitt 3 die Ziele in Startrichtung, an denen die Gondel schon vorbei ist. Die Grenzen speichern die Marker `rWechsel1` und `rWechsel2`, die bei jedem Ruf neu bestimmt werden.

Ein Ruf in Gegenrichtung kommt in Abschnitt 2, ein erreichbarer Ruf in Startrichtung in Abschnitt 1, ein nicht mehr erreichbarer in Abschnitt 3. `InsertBetweenLimits` hängt ihn ans Ende des Abschnitts, `SortBetweenLimits` sortiert den Abschnitt danach in seiner Fahrtrichtung. @tab:zielliste-beispiel zeigt den Aufbau der Liste aus @abb:addtarget bei einer Gondel in Stock 3.

#figure(
  table(
    columns: (auto, auto, 1fr, auto),
    align: (center, center, left, left),
    table.header([*Nr.*], [*Ruf*], [*Sortierung*], [*Zielliste*]),
    [1], [5▲], [Liste leer --> erstes Ziel], [5▲],
    [2], [3▼], [Gegenrichtung --> Abschnitt 2], [5▲ | 3▼],
    [3], [1▲], [Startrichtung, nicht erreichbar --> Abschnitt 3], [5▲ | 3▼ | 1▲],
    [4], [6▼], [Gegenrichtung --> Abschnitt 2], [5▲ | 6▼ 3▼ | 1▲],
    [5], [4▲], [Startrichtung, erreichbar --> Abschnitt 1], [4▲ 5▲ | 6▼ 3▼ | 1▲],
    [6], [2▲], [Startrichtung, nicht erreichbar --> Abschnitt 3], [4▲ 5▲ | 6▼ 3▼ | 1▲ 2▲],
  ),
  caption: [Schrittweiser Aufbau der Beispiel-Zielliste, Gondel in Stock 3 (| trennt die Abschnitte)],
) <tab:zielliste-beispiel>

Erreichte Ziele löscht `TD_RemoveAtIndex` am Listenanfang; die übrigen rücken in unveränderter Reihenfolge nach, sodass die Liste sortiert bleibt und nach dem Wenden Abschnitt 2 zum neuen Abschnitt 1 wird.
  
#import "../vorlage.typ": todo, offen, abbildung-folgt

// Richtwert: ca. 1,5 Seiten (gekuerzt 25.11.2026). Deckt Anforderungsdefinition
// und -analyse der Vorlage ab. Skizzen der Anlage stehen in Anhang D.
= Anforderungsdefinition und -analyse <kap:anforderungen>

== Aufbau des simulierten Aufzugs <kap:aufbau>
Den Aufzug gibt es nur als Simulation. Sensoren und Aktoren sind Variablen im Soft Controller, die das Bedienbild (@kap:visualisierung) anzeigt und steuert. Beim Entwurf richtete sich die Gruppe trotzdem nach einer echten Anlage, die zu Projektbeginn skizziert wurde (@abb:aufzug in @anh:skizzen). Sie umfasst einen Schacht mit sechs Stockwerken und eine Kabine, die ein Antriebsmotor auf- und abwärts bewegt; ein Höhensensor meldet die aktuelle Position. Kabine und jedes Stockwerk besitzen jeweils eine Tür mit eigenem Antrieb sowie Endschaltern für „auf“ und „zu“, und eine Lichtschranke überwacht den Türbereich.

Gesteuert wird der Aufzug über sechs Stockwerkstaster sowie Taster zum Öffnen und Schließen der Tür in der Kabine und zehn Ruftaster an den Haltestellen: Aufwärtsrufe gibt es auf allen Etagen außer der obersten, Abwärtsrufe auf allen außer der untersten. Jeder Taster besitzt eine Anzeigeleuchte für einen aktiven Ruf. Im Bedienbild (@kap:visualisierung) sind die Etagen von 0 bis 5 gekennzeichnet, im Programmcode von 1 bis 6; die folgenden Tabellen nutzen die Nummerierung aus dem Code.

== Anforderungen an die Steuerung
Die Anforderungen legte die Gruppe in der ersten Projektwoche selbst fest (@kap:vorgehen). Aus der Aufgabenstellung, dem Richtungsprinzip (@kap:sammelsteuerung) sowie eigenen Festlegungen zur Abarbeitung der Rufe ergaben sich die Anforderungen in @tab:anforderungen, auf denen Entwurf und Tests aufbauen.

#figure(
  table(
    columns: (auto, 1fr, auto),
    align: (center, left, left),
    table.header([*Nr.*], [*Anforderung*], [*Umgesetzt in*]),
    [A1], [Sechs Stockwerke, Innentaster für jedes Stockwerk], [`TD_Gondel`],
    [A2], [Außentaster: hoch in Stock 1--5, runter in Stock 2--6], [`TD_Gondel`],
    [A3], [Rufe werden nach dem Richtungsprinzip abgearbeitet], [`AddTargetToList`],
    [A4], [Doppelte Rufe werden ignoriert, höchstens 12 Ziele], [`AddTargetToList`],
    [A5], [Ruf im aktuellen Stockwerk in Fahrtrichtung öffnet nur die Tür], [`AddTargetToList`],
    [A6], [Fahren nur bei geschlossener Tür], [`TD_MotorController`, `DT_Door`],
    [A7], [Lichtschranke und Tür-auf-Taste haben Vorrang vor dem Schließen], [`DT_Door`],
    [A8], [Tür schließt nach 5~s Offen-Zeit automatisch], [`DT_Door`],
    [A9], [Taster-LEDs zeigen offene Rufe, Reset nach Bedienung], [`TD_LedSteuerung`, `TD_ResetTaster`],
  ),
  caption: [Anforderungen an die Aufzugssteuerung],
) <tab:anforderungen>

== Analyse der Anforderungen <kap:analyse>
Die Hauptanforderung bildet A3. Über das Richtungsprinzip hinaus legte die Gruppe fest, dass bei sonst gleichwertigen Rufen der Zeitpunkt des Tastendrucks entscheidet. Da Mitnehmen oder Warten von der gewünschten Richtung abhängt, muss jeder Ruf neben dem Stockwerk auch seine Richtung speichern; bei einem Kabinenruf ergibt sie sich aus der Lage des Ziels zur Kabine. Die Steuerung benötigt daher eine geordnete Liste von Zielen aus Stockwerk und Richtung (@kap:loesungsentwurf). A4 und A5 regeln Sonderfälle dieser Liste. Die sicherheitsrelevanten Anforderungen A6 bis A8 müssen unabhängig von der Rufverwaltung immer gelten, weshalb die Türsteuerung einen eigenen Baustein erhielt. Bewusst ausgeklammert wurden Sonderbetriebsarten wie Brandfall, Störung und Not-Halt, Meldungen und Verlaufskurven im System sowie ein Kartenleser.

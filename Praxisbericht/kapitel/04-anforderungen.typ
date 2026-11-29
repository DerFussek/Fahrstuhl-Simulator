#import "../vorlage.typ": todo, offen, abbildung-folgt

// Richtwert: ca. 1,5 Seiten (gekuerzt 25.11.2026). Deckt Anforderungsdefinition
// und -analyse der Vorlage ab. Skizzen der Anlage stehen in Anhang D.
= Anforderungsdefinition und -analyse <kap:anforderungen>

== Aufbau des simulierten Aufzugs <kap:aufbau>
Der Aufzug existiert nur als Simulation; Sensoren und Aktoren sind Variablen im Soft Controller, die das Grafikbild (@kap:visualisierung) anzeigt und bedient. Beim Entwurf orientierte sich die Gruppe trotzdem an einer realen Anlage, die sie zu Projektbeginn skizzierte (@abb:aufzug in @anh:skizzen). Sie besteht aus einem Schacht mit sechs Stockwerken und einer Kabine, die ein Gondelmotor auf- und abwärts fährt; ein Positionsgeber meldet die Höhe. Kabine und jedes Stockwerk haben je eine Tür mit eigenem Türmotor und Endlagen für „auf“ und „zu“, eine Lichtschranke überwacht den Türbereich.

Bedient wird der Aufzug über sechs Stockwerkstaster sowie Tür-auf- und Tür-zu-Taster in der Kabine und zehn Außentaster: aufwärts in allen Stockwerken außer dem obersten, abwärts in allen außer dem untersten. Jeder Taster hat eine Leuchte, die einen offenen Ruf anzeigt. Im Grafikbild sind die Stockwerke mit 0 bis 5 beschriftet, im Code mit 1 bis 6; die folgenden Tabellen verwenden die Zählung des Codes.

== Anforderungen an die Steuerung
Die Anforderungen legte die Gruppe in der ersten Projektwoche selbst fest (@kap:vorgehen). Aus der Aufgabenstellung, dem Richtungsprinzip (@kap:sammelsteuerung) und eigenen Regeln für die Rufabarbeitung ergaben sich die neun Anforderungen in @tab:anforderungen, auf die sich Entwurf und Tests beziehen.

#figure(
  table(
    columns: (auto, 1fr, auto),
    align: (center, left, left),
    table.header([*Nr.*], [*Anforderung*], [*Umgesetzt in*]),
    [A1], [Sechs Stockwerke, Innentaster für jedes Stockwerk], [`TD_Gondel`],
    [A2], [Außentaster: hoch in Stock 1--5, runter in Stock 2--6], [`TD_Gondel`],
    [A3], [Rufe werden nach dem Richtungsprinzip abgearbeitet], [`AddTargetToList`],
    [A4], [Doppelte Rufe werden ignoriert, höchstens 10 Ziele], [`AddTargetToList`],
    [A5], [Ruf im aktuellen Stockwerk in Fahrtrichtung öffnet nur die Tür], [`AddTargetToList`],
    [A6], [Fahren nur bei geschlossener Tür], [`TD_MotorController`, `DT_Door`],
    [A7], [Lichtschranke und Tür-auf-Taste haben Vorrang vor dem Schließen], [`DT_Door`],
    [A8], [Tür schließt nach 5~s Offen-Zeit automatisch], [`DT_Door`],
    [A9], [Taster-LEDs zeigen offene Rufe, Reset nach Bedienung], [`TD_LedSteuerung`, `TD_ResetTaster`],
  ),
  caption: [Anforderungen an die Aufzugssteuerung],
) <tab:anforderungen>

== Analyse der Anforderungen <kap:analyse>
Den Kern bildet A3. Über das Richtungsprinzip hinaus legte die Gruppe fest, dass bei sonst gleichwertigen Rufen der Zeitpunkt des Tastendrucks entscheidet. Da Mitnehmen oder Warten von der gewünschten Richtung abhängt, muss jeder Ruf neben dem Stockwerk auch seine Richtung speichern; bei einem Innenruf ergibt sie sich aus der Lage des Ziels zur Kabine. Die Steuerung braucht also eine geordnete Liste von Zielen aus Stockwerk und Richtung (@kap:loesungsentwurf). A4 und A5 regeln Sonderfälle dieser Liste. Die sicherheitsrelevanten Anforderungen A6 bis A8 müssen unabhängig von der Rufverwaltung immer gelten, weshalb die Türsteuerung einen eigenen Baustein erhielt. Bewusst ausgeklammert wurden Sonderbetriebsarten wie Brandfall, Störung und Not-Halt, Alarme und Trends im Leitsystem sowie ein Kartenleser.

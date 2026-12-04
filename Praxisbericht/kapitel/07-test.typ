#import "../vorlage.typ": todo, offen

// Richtwert: ca. 1,8 Seiten (gekuerzt 25.11.2026).
= Test und Ergebnisse <kap:test>

== Test des Prototyps <kap:test-prototyp>
Die Überprüfung erfolgte in zwei Schritten: Zunächst wurde der Sortieralgorithmus der Zielliste anhand des C++-Prototyps getestet, anschließend nach der Übertragung die gesamte Steuerung in der Simulation. Der Prototyp durchlief vordefinierte Testfälle, welche die Zielliste jeweils vor und nach dem Einsortieren eines Rufs ausgaben und dabei Abläufe ohne, mit einem sowie mit zwei Richtungswechseln abdeckten; ein interaktives Testprogramm ermöglichte zudem manuelle Eingaben (@anh:st). Daraufhin wurde `AddTargetToList` mithilfe eines KI-Werkzeugs (#link(<kap:ki>)[KI-Anmerkung]) umfassender validiert: anhand von 241 Szenarien für sämtliche Gondelpositionen, den 20 Testfällen der Gruppe sowie fünf Zufallsläufen mit je 100.000 generierten Listen. Dabei wurde kontrolliert, ob Rufe verloren gehen, die Liste die Obergrenze von zehn Einträgen überschreitet oder ein erreichbarer Ruf in Fahrtrichtung ausgelassen wird.

Die Tests deckten dabei drei Fehler auf: Die Fahrtrichtung leitete sich zunächst nur aus dem ersten Ruf ab statt aus dem Verhältnis zwischen Gondelposition und erstem Ziel; dadurch wurden nicht mehr erreichbare Rufe teilweise hinten angehängt, zudem fehlte eine Abfrage auf eine volle Liste. Nach den entsprechenden Korrekturen bestand der Algorithmus sämtliche Testfälle, und auch die Zufallsläufe zeigten keine Abweichungen mehr. Im Vergleich der drei Untergruppen (@kap:vorgehen) setzte sich der C++-Prototyp durch: Die Python-Lösung der zweiten Untergruppe lief am Ende nicht fehlerfrei, während die dritte ihre Regeln lediglich mithilfe eines KI-Werkzeugs durchspielen ließ, ohne dabei direkt übertragbaren Programmcode zu erstellen.

== Test in der Simulation <kap:test-simulation>
Nach der Integration wurde die Steuerung auf dem Soft Controller über das Grafikbild (@kap:visualisierung) getestet. Ein formales Testprotokoll entstand dabei nicht; stattdessen wurden die Fälle aus @tab:testfaelle durchgespielt, die jeweils eine Anforderung abdecken, und jedes Gruppenmitglied testete die Steuerung zusätzlich frei. Zum Projektende zeigte die Steuerung in allen Fällen das erwartete Verhalten. Im Wesentlichen entspricht das einer virtuellen Inbetriebnahme, bei der Fehler früher und kostengünstiger erkannt und behoben werden als an einer echten Anlage @kuebler2024[Abschn. 12.1].

#figure(
  table(
    columns: (auto, 1fr, auto, 1fr),
    align: (center, left, center, left),
    table.header([*Nr.*], [*Testfall*], [*Prüft*], [*Erwartetes Verhalten*]),
    [T1], [Kabine in Stock 2 aufwärts, Innenrufe in 4, 1, 3], [A3], [Reihenfolge 3, 4, 1],
    [T2], [Gleicher Ruf zweimal], [A4], [Liste unverändert],
    [T3], [11 verschiedene Rufe], [A4], [11. Ruf wird ignoriert],
    [T4], [Ruf im aktuellen Stock in Fahrtrichtung], [A5], [Tür öffnet, kein neues Ziel],
    [T5], [Ruf im aktuellen Stock in Gegenrichtung], [A5], [Ruf wird einsortiert],
    [T6], [Ziel wählen, während die Tür offen ist], [A6], [Gondel fährt erst nach Tür zu],
    [T7], [Lichtschranke beim Schließen unterbrechen], [A7], [Tür öffnet wieder],
    [T8], [Tür offen, keine Bedienung], [A8], [Tür schließt nach 5~s],
  ),
  caption: [Geprüfte Fälle in der Simulation],
) <tab:testfaelle>

== Bewertung der Ergebnisse <kap:bewertung>
Am Ende der drei Wochen lief die Steuerung vollständig in der Simulation und erfüllt die Anforderungen A1 bis A9 aus @tab:anforderungen. Kurz vor Projektende festgestellte Fehler, wie eine fehlerhafte Tür-auf-Logik, ein Halt zwischen zwei Stockwerken sowie vertauschte Leuchten, wurden noch behoben.

Die höchste Absicherung erreichen die Anforderungen A3 bis A5 durch den geprüften Sortieralgorithmus für die Zielliste. Weil die Übertragung die Logik nicht veränderte (@kap:uebertragung), bleiben die Prototypergebnisse für Control Builder M gültig, obwohl der übertragene Code dort nur teilweise gegengeprüft wurde. Demgegenüber sind die Ergebnisse aus der Simulation weniger belastbar, da weder ein formales Testprotokoll geführt wurde noch manuelle Durchläufe exakt wiederholbar sind @kuebler2024[Abschn. 12.4]. Für die sicherheitsrelevanten Anforderungen A6 bis A8 liegt ebenfalls nur ein Nachweis in der Simulation vor; im realen Anlagenbetrieb greift für Abschaltungen ohnehin der hardwarebasierte Sicherheitskreis (@kap:sammelsteuerung).

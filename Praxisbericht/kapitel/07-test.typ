#import "../vorlage.typ": todo, offen

// Richtwert: ca. 1,8 Seiten (gekuerzt 25.11.2026).
= Test und Ergebnisse <kap:test>

== Test des Prototyps <kap:test-prototyp>
Getestet wurde in zwei Stufen: zuerst der Algorithmus der Zielliste als C++-Prototyp, nach der Übertragung die gesamte Steuerung in der Simulation. Der Prototyp wurde mit Testfällen geprüft, die die Zielliste vor und nach dem Einsortieren eines Rufs ausgeben und Listen ohne, mit einem und mit zwei Richtungswechseln abdecken; ein interaktives Testprogramm erlaubte zusätzlich Eingaben von Hand (@anh:st). Anschließend wurde `AddTargetToList` mit einem KI-Werkzeug (#link(<kap:ki>)[KI-Anmerkung]) umfassender geprüft: mit 241 Szenarien für alle Gondelpositionen, den 20 Testfällen der Gruppe und fünf Zufallsläufen mit je 100.000 zufälligen Listen. Geprüft wurde, ob Rufe verloren gehen, die Liste mehr als zehn Einträge erhält oder ein erreichbarer Ruf in Fahrtrichtung nicht mitgenommen wird.

Die Tests deckten drei Fehler auf: Die Fahrtrichtung wurde aus dem ersten Ruf statt aus Gondelposition und erstem Ziel abgeleitet, nicht mehr erreichbare Rufe wurden deshalb teilweise nur angehängt, und eine volle Liste wurde nicht abgefragt. Nach der Korrektur bestand der Algorithmus alle Testfälle, und die Zufallsläufe ergaben keine Abweichung mehr. Im Vergleich der Untergruppen (@kap:vorgehen) setzte sich der C++-Prototyp durch: Die Python-Lösung der zweiten Untergruppe funktionierte am Ende nicht, und die dritte hatte ihre Regeln nur von einem KI-Werkzeug durchspielen lassen, aber keinen übertragbaren Code geschrieben.

== Test in der Simulation <kap:test-simulation>
Nach der Integration wurde die Steuerung auf dem Soft Controller über das Grafikbild (@kap:visualisierung) getestet. Ein formales Testprotokoll führte die Gruppe nicht; stattdessen wurden die Fälle aus @tab:testfaelle durchgespielt, die je eine Anforderung prüfen, und jedes Gruppenmitglied probierte die Steuerung frei aus. Am Projektende verhielt sich die Steuerung in allen Fällen wie erwartet. Das entspricht im Kleinen einer virtuellen Inbetriebnahme, bei der Fehler früher und günstiger behoben werden als an der realen Anlage @kuebler2024[Abschn. 12.1].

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
Am Ende der drei Wochen lief die Steuerung vollständig in der Simulation und erfüllt die Anforderungen A1 bis A9 aus @tab:anforderungen. Kurz vor Projektende aufgefallene Fehler, eine fehlerhafte Tür-auf-Logik, ein Halt zwischen zwei Stockwerken und vertauschte Leuchten, wurden noch behoben.

Am gründlichsten abgesichert ist der Algorithmus der Zielliste (A3 bis A5). Da die Übertragung die Logik nicht verändert hat (@kap:uebertragung), gelten die Ergebnisse des Prototyps auch für Control Builder M, wo die Umsetzung nur stichprobenartig geprüft wurde. Weil es kein formales Protokoll gibt und sich Tests von Hand nicht exakt wiederholen lassen @kuebler2024[Abschn. 12.4], sind die Ergebnisse der Simulation weniger belastbar. Die sicherheitsrelevanten Anforderungen A6 bis A8 sind nur in der Simulation nachgewiesen; an einer realen Anlage übernimmt die Abschaltung ohnehin der Sicherheitskreis in der Hardware (@kap:sammelsteuerung).

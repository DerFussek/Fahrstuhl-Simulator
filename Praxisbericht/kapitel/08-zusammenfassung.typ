#import "../vorlage.typ": todo, offen

// Richtwert: ca. 1,2 Seiten (gekuerzt 25.11.2026). Reflexion unpersoenlich,
// ohne ich/wir/man (Til, 25.11.2026, Vorgabe Leitlinie wiss. Arbeiten).
= Zusammenfassung, Reflexion und Ausblick <kap:zusammenfassung>

== Zusammenfassung
Nach Einarbeitung und Seminar entwickelte die Gruppe innerhalb von drei Wochen eine Aufzugssteuerung für sechs Stockwerke in Structured Text mit Control Builder M. Im Zentrum steht eine Zielliste aus Stockwerk und Richtung, in welche eingehende Rufe unmittelbar an der passenden Position eingefügt werden, sodass die Kabine stets nur das jeweils nächste Ziel ansteuert. Der Sortieralgorithmus wurde zunächst als C++-Prototyp erstellt, umfassend überprüft und mithilfe eines KI-Werkzeugs nach Structured Text übertragen. Die fertige Steuerung läuft auf dem Soft Controller und erfüllt die Anforderungen (@kap:bewertung).

== Reflexion <kap:reflexion>
Die drei bis vier Tage für die Anforderungsdefinition zu Projektbeginn zahlten sich aus, da die festgelegten Vorgaben später als Maßstab für jede Lösungsvariante sowie jeden Testfall dienten. Weniger zielführend war der Versuch, den Sortieralgorithmus für die Zielliste zu sechst unmittelbar in Structured Text zu entwerfen, weil eine noch unklare Logik auf ein ungewohntes Werkzeug traf. Erst die Aufteilung in Untergruppen trennte beide Herausforderungen: In C++ ließ sich der Algorithmus zügig aufbauen und prüfen, während gegenseitige Tests Fehler aufdeckten, die der jeweiligen Untergruppe selbst verborgen geblieben waren. Für zukünftige Projekte folgt daraus, komplexe Teilaufgaben früh an kleine Teams zu vergeben und Logik erst nach erfolgten Tests auf die Zielplattform zu überführen.

Besonders hilfreich war die vertiefte Arbeit mit Control Builder M und System~800xA, auf welche das Einführungsseminar (@kap:praxisphase) lediglich vorbereiten konnte. Nachholbedarf zeigte sich bei der Projektplanung: Die Arbeit begann ohne festen Zeit- und Arbeitsplan, sodass ein strukturierter Abgleich von Ist- und Soll-Stand erst ab der zweiten Woche entstanden ist.

== Ausblick
Als Erweiterung bieten sich die in @kap:analyse ausgeklammerten Punkte an: Sonderbetriebsarten wie Brandfall, Störung und Not-Halt sowie Alarme und Trends im Leitsystem. Denkbar ist zudem eine Gruppensteuerung mehrerer Aufzüge mit gemeinsamen Außenrufen (@tab:steuerungsarten). Als nächster Schritt in Richtung einer echten Anlage käme ein Test auf einem physischen AC~800M in Betracht.

#import "../vorlage.typ": todo, offen

// Richtwert: ca. 1,2 Seiten (gekuerzt 25.11.2026). Reflexion unpersoenlich,
// ohne ich/wir/man (Til, 25.11.2026, Vorgabe Leitlinie wiss. Arbeiten).
= Zusammenfassung, Reflexion und Ausblick <kap:zusammenfassung>

== Zusammenfassung
Nach Einarbeitung und Seminar entwickelte eine Gruppe aus sechs Personen in drei Wochen eine Aufzugssteuerung für sechs Stockwerke in Structured Text mit Control Builder M. Kern ist eine Zielliste aus Stockwerk und Richtung, in die jeder neue Ruf sofort an der richtigen Stelle einsortiert wird, sodass die Kabine immer nur das erste Ziel anfahren muss. Der Algorithmus entstand als C++-Prototyp, wurde ausführlich getestet und mit Unterstützung eines KI-Werkzeugs nach Structured Text übertragen. Die fertige Steuerung läuft auf dem Soft Controller und erfüllt die Anforderungen (@kap:bewertung).

== Reflexion <kap:reflexion>
Die drei bis vier Tage für die Anforderungen zu Projektbeginn haben sich gelohnt, denn die festgelegten Regeln dienten später als Maßstab für jede Lösungsvariante und jeden Testfall. Weniger erfolgreich war der Versuch, den Algorithmus der Zielliste zu sechst direkt in Structured Text zu entwickeln, weil ein noch unklarer Algorithmus und ein neues Werkzeug zusammenkamen. Erst die Aufteilung in Untergruppen trennte beide Probleme: In C++ ließ sich die Logik schnell entwickeln und testen, und das gegenseitige Testen deckte Fehler auf, die der eigenen Untergruppe entgangen waren. Daraus ergibt sich für künftige Projekte, schwierige Teilprobleme früh an kleine Gruppen zu geben und eine Logik erst nach ihrer Prüfung auf die Zielplattform zu übertragen. Aus demselben Grund gelang auch die Übertragung mit dem KI-Werkzeug.

Besonders lehrreich war der vertiefte Einstieg in Control Builder M und System~800xA, den das Einführungsseminar (@kap:praxisphase) nur vorbereiten konnte. Verbesserungsbedarf bestand bei der Planung: Das Projekt startete ohne festen Plan, ein Vorgehen mit Ist- und Soll-Stand entstand erst ab der zweiten Woche. Für das Studium bleibt die Erfahrung, dass auch ein offen gestelltes Projekt beherrschbar wird, sobald es in kleine Schritte zerlegt ist.

== Ausblick
Als Erweiterung bieten sich die in @kap:analyse ausgeklammerten Punkte an: Sonderbetriebsarten wie Brandfall, Störung und Not-Halt sowie Alarme und Trends im Leitsystem. Denkbar ist auch eine Gruppensteuerung mehrerer Aufzüge mit gemeinsamen Außenrufen (@tab:steuerungsarten). Der nächste Schritt zur realen Anlage wäre ein Test auf einem echten AC~800M.

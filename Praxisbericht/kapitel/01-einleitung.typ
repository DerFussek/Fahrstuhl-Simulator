#import "../vorlage.typ": todo, offen

// Richtwert: ca. 0,8 Seiten (gekuerzt 25.11.2026).
= Einleitung <kap:einleitung>

== Aufgabenstellung
Neben der Einarbeitung und mehreren kleineren Aufgaben (@kap:praxisphase) stand ein dreiwöchiges Gruppenprojekt im Mittelpunkt der Praxisphase. Dabei stellte der Betreuer die Aufgabe, eine Fahrstuhlsteuerung auf einem Soft Controller zu simulieren, der einen AC 800M-Controller von ABB auf dem PC nachbildet, deren Anforderungen die Gruppe selbst festlegte. Ziel war die Simulation einer Fahrstuhlsteuerung mit sechs Stockwerken, die in Structured Text mit Control Builder M programmiert und über ein Grafikbild angesteuert werden kann. Eine Aufzugssteuerung vereint viele Aufgaben der Steuerungstechnik in einem überschaubaren System: Bedienelemente auslesen, Rufe in geordneter Reihenfolge abarbeiten, einen Antrieb ansteuern und dabei verschiedene Sicherheitsbedingungen einhalten.

== Einführung in das Projekt
Das Projekt verlief vom 26.10 bis 13.11.2026 und bestand aus einer Gruppe von sechs Personen, die neben dem Verfasser, aus Louis Bartsch, Anselm Eich, Erik Lehmann, Max Ruf und Samuel Steffen bestand. Anforderungen, Systemaufbau und Integration erarbeitete die Gruppe zusammen. Der eigene Beitrag des Verfassers lag beim Alogrithmus der Zielliste, der für die Rufabarbeitung erforderlich ist und aus einem C++ Prototyp mithilfe von Anselm Eich enstanden ist. Dieser setzte sich gegen die Lösungen der anderen Untergruppen druch und wurde nach Structured Text übertragen (@kap:vorgehen).

== Aufbau der Arbeit
Nach einem kurzen Überblick über die Praxisphase (@kap:praxisphase) erläutert @kap:grundlagen die benötigten Grundlagen von der Automatisierungspyramide bis hin zur Sammelsteuerung von Aufzügen. Danach beschreibt @kap:anforderungen die Anforderungen des simulierten Aufzugs, @kap:loesungsentwurf den Systemaufbau und verschiedenen Lösungsvarianten, sowie den ausgewählten Algorithmus. Zuletzt behandeln @kap:umsetzung und @kap:test die Umsetzung und Tests und @kap:zusammenfassung beendet mit einer Zusammenfassung, Reflexion und Ausblick den Bericht.

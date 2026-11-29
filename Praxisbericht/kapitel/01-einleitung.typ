#import "../vorlage.typ": todo, offen

// Richtwert: ca. 0,8 Seiten (gekuerzt 25.11.2026).
= Einleitung <kap:einleitung>

== Aufgabenstellung
Neben der Einarbeitung und mehreren kleineren Aufgaben (@kap:praxisphase) bildete ein dreiwöchiges Gruppenprojekt den Schwerpunkt der Praxisphase. Der Betreuer stellte die Aufgabe bewusst offen: Mit einem AC~800M-Controller von ABB sollte eine Fahrstuhlsimulation entstehen, deren Anforderungen die Gruppe selbst festlegt. Ziel war eine in der Simulation lauffähige Steuerung für einen Aufzug mit sechs Stockwerken, die in Structured Text mit Control Builder M programmiert und über ein Grafikbild bedient wird. Eine Aufzugssteuerung vereint viele typische Aufgaben der Steuerungstechnik in einem überschaubaren System: Bedienelemente einlesen, Rufe in sinnvoller Reihenfolge abarbeiten, einen Antrieb positionieren und dabei Sicherheitsbedingungen wie die geschlossene Tür vor jeder Fahrt einhalten.

== Einführung in das Projekt
Das Projekt bearbeitete vom 26.10. bis 13.11.2026 eine Gruppe aus sechs Personen: neben dem Verfasser Louis Bartsch, Anselm Eich, Erik Lehmann und Max Ruf sowie Samuel Steffen, der sein Studium bereits abgeschlossen hatte und das Projekt begleitete. Anforderungen, Systemaufbau und Integration erarbeitete die Gruppe gemeinsam. Der eigene Beitrag des Verfassers lag beim Algorithmus der Zielliste, der die Reihenfolge der Rufe festlegt. Er entstand mit Anselm Eich als C++-Prototyp, setzte sich gegen die Lösungen der anderen Untergruppen durch und wurde anschließend nach Structured Text übertragen (@kap:vorgehen).

== Aufbau der Arbeit
Nach dem Überblick über die Praxisphase (@kap:praxisphase) erläutert @kap:grundlagen die nötigen Grundlagen von der Automatisierungspyramide bis zur Sammelsteuerung von Aufzügen. @kap:anforderungen beschreibt den simulierten Aufzug und die Anforderungen, @kap:loesungsentwurf den Systemaufbau, die Lösungsvarianten und den gewählten Algorithmus. @kap:umsetzung und @kap:test behandeln Umsetzung und Tests, @kap:zusammenfassung schließt mit Zusammenfassung, Reflexion und Ausblick.

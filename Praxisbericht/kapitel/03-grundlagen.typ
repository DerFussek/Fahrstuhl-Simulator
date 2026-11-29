#import "../vorlage.typ": todo, offen

// Ziel (Til, 25.11.): Ein fachfremder Leser soll nach diesem Kapitel den Bericht
// verstehen. Gekuerzt 25.11.2026; Seminarabbildungen bleiben (Til).
// Herstellerangaben: Seminarunterlagen UND oeffentliche ABB-Handbuecher zitieren (Til).
= Grundlagen <kap:grundlagen>

== Ebenen der Automatisierung <kap:pyramide>

#figure(
  image("../bilder/kap3-automatisierungspyramide.svg", width: 65%),
  caption: [Automatisierungspyramide mit Einordnung des Fahrstuhlprojekts, eigene Darstellung nach @meudt2017 @babel2024, mit KI-Unterstützung umgesetzt],
) <abb:pyramide>

Die Aufgaben in einem automatisierten Betrieb werden üblicherweise in Ebenen gegliedert, die zusammen die Automatisierungspyramide bilden (@abb:pyramide) @meudt2017. Auf der Feldebene messen und beeinflussen Sensoren und Aktoren den Prozess, etwa Taster, Endschalter oder Motoren. Auf der Steuerungsebene werten Controller diese Signale aus und steuern oder regeln den Prozess. Auf der Prozessleitebene überwacht und bedient das Personal die Anlage über Bedienbilder, Alarme und Trends. Darüber planen die Betriebsleitebene mit einem Manufacturing Execution System (MES) und die Unternehmensebene mit einem ERP-System Produktion und betriebswirtschaftliche Abläufe @babel2024[Abschn. 6.2]. Nach unten nimmt die Datenmenge ab, die Anforderung an kurze Reaktionszeiten dagegen zu; benannt und abgegrenzt werden die Ebenen nicht einheitlich @heinrich2020[Abschn. 1.2].

Das Fahrstuhlprojekt deckt die unteren drei Ebenen ab: Taster, Türen und Antrieb gehören zur Feldebene, existieren aber nur als Variablen in der Simulation. Die Steuerung läuft auf einem AC~800M, bedient wird der Aufzug über ein Grafikbild.

== Prozessleitsysteme und System 800xA <kap:pls>

#figure(
  image("../bilder/seminar-800xa-topologie.png", width: 70%),
  caption: [Aufbau eines Systems 800xA aus Servern, Bedienplätzen (Workplaces), Controllern und Feldgeräten, Quelle: @abb-t32x-02[S. 2-10]],
) <abb:topologie>

Ein Prozessleitsystem (PLS) fasst Steuerungs- und Prozessleitebene zu einem durchgängigen System aus Leitrechnern, Netzwerken, Controllern und Feldkomponenten zusammen. Große, verteilte Systeme lassen Änderungen im laufenden Betrieb zu und erreichen durch Redundanz eine hohe Zuverlässigkeit; eingesetzt werden sie vor allem in der Prozessindustrie @heinrich2020[Abschn. 1.4].

System~800xA ist das Prozessleitsystem von ABB @abb-t32x-02[S. 2-3]. In seinem Aufbau (@abb:topologie) finden sich die Ebenen der Pyramide wieder: Bedienplätze (Workplaces) und Server bilden die Prozessleitebene, wobei der Aspect Server alle Objekte verwaltet und Connectivity Server die Verbindung zu den Controllern herstellen @abb-t32x-02[S. 2-11]. Die Controller bilden über ein eigenes Control Network die Steuerungsebene, an sie sind die Feldgeräte über Feldbusse angebunden @abb-t32x-02[S. 2-12]. Die Controller sind damit fester Bestandteil des Leitsystems; speicherprogrammierbare Steuerungen anderer Hersteller werden dagegen nur über eigene Connectivity-Pakete angebunden @abb-t32x-02[S. 2-6]. Jedes Anlagenteil ist ein Aspect Object, an dem alle Informationen wie Alarmliste, Trend oder Grafikbild als Aspekte hängen @abb-t32x-02[S. 2-7]; Grafikbilder sind die Bedienbilder des Systems @abb-t32x-09[S. 9-3--9-4].

== ABB AC 800M und Control Builder M <kap:ac800m>

#figure(
  image("../bilder/seminar-ac800m-aufbau.png", width: 55%),
  caption: [Aufbau eines AC~800M mit Kommunikationsmodulen, CPU und E/A-Modulen S800, Quelle: @abb-t315c-05[S. 5-4]],
) <abb:ac800m>

Der AC~800M ist der Controller von System~800xA, also das Gerät der Steuerungsebene, auf dem die Steuerungslogik des Leitsystems läuft. Er ist modular aus Einheiten auf einer Hutschiene aufgebaut (@abb:ac800m): Kern ist die Prozessoreinheit (CPU) mit einem Prozessormodul der Reihe PM8xx, daneben stecken Kommunikationsmodule für verschiedene Protokolle und E/A-Module der Reihe S800, die die Signale aus dem Feld ein- und ausgeben @abb-t315c-05[S. 5-4, 5-7--5-8] @abb-ac800m-hardware. Im Projekt kam keine Hardware zum Einsatz, an ihre Stelle trat ein Soft Controller, der den AC~800M auf dem PC nachbildet @abb-t315c-05[S. 5-70] @abb-ccb-getting-started.

#figure(
  image("../bilder/kap3-sps-zyklus.svg", width: 75%),
  caption: [Zyklische Ausführung einer Task im AC~800M, eigene Darstellung nach @abb-t315c-10[S. 10-3], mit KI-Unterstützung umgesetzt],
) <abb:sps-zyklus>

Der Controller führt seine Programme in Tasks aus, die jeweils ein eigenes Intervall und eine eigene Priorität haben; voreingestellt sind `Fast`, `Normal` und `Slow` mit 50, 250 und 1000~ms @abb-t315c-10[S. 10-6--10-7] @abb-ac800m-configuration. In jedem Durchlauf einer Task kopiert der Controller zuerst die Zustände aller Eingänge in den Speicher (Input Copy), führt dann den Code aus und schreibt die Ergebnisse auf die Ausgänge (Output Copy). Dieser Zyklus wiederholt sich im Takt des Task-Intervalls @abb-t315c-10[S. 10-3] (@abb:sps-zyklus, oben). Ein kurzes Signal wie ein Tastendruck ist deshalb nur in wenigen Zyklen sichtbar und muss gespeichert werden, wenn es länger wirken soll (@abb:sps-zyklus, unten).

Programmiert wird der AC~800M mit Control Builder M in den Sprachen der Norm DIN EN 61131-3 @din-en-61131-3 @abb-t315c-04[S. 4-31]; im Projekt wurde die an Pascal angelehnte textuelle Sprache Structured Text (ST) verwendet. Die Norm gliedert Programme in Programmorganisationseinheiten: Eine Funktion hat kein Gedächtnis, ein Funktionsbaustein (Function Block) dagegen speichert seinen Zustand in eigenen Variablen von Aufruf zu Aufruf und wird vor der Verwendung instanziiert @john2009[S. 22]. Control Builder M ergänzt diese um Control Modules und Diagramme @abb-t315c-04[S. 4-23]. Control Modules werden grafisch verschaltet, und das System legt ihre Ausführungsreihenfolge selbst fest, während ein Function Block im Code ausdrücklich aufgerufen wird @abb-t315c-06[S. 8-5] @abb-t315c-04[S. 4-30] @abb-ac800m-configuration. Diagramme tauschen Daten über Communication Variables aus @abb-t315c-07[S. 7-4] @abb-t315c-12[S. 12-4].

Ein Projekt in Control Builder M besteht aus Bibliotheken mit wiederverwendbaren Typen, Applications, in denen daraus Instanzen gebildet und verschaltet werden, und Controllern, deren Tasks die Applications ausführen @abb-t315c-04[S. 4-2, 4-10--4-14] @abb-t315c-06[S. 8-4] @abb-ccb-getting-started. Listen werden nicht wie in C++ mit `Liste[i]` angesprochen, sondern sind ein `ArrayObject`, das mit `CreateArray` angelegt und über Systemfunktionen wie `GetArray`, `PutArray` und `InsertArray` gelesen und beschrieben wird @abb-cbm-hilfe-arrays.

== Sammelsteuerung von Aufzügen <kap:sammelsteuerung>
Die Steuerung eines Aufzugs speichert die Außenrufe an den Haltestellen und die Innenrufe im Fahrkorb und legt fest, in welcher Reihenfolge sie gesammelt bedient werden. Die gängigen Steuerungsarten unterscheiden sich vor allem in den Außentastern (@tab:steuerungsarten).

#figure(
  table(
    columns: (auto, auto, 1fr),
    align: (left, left, left),
    table.header([*Steuerungsart*], [*Außentaster*], [*Rufabarbeitung*]),
    [Ein-Knopf], [ohne Richtung], [Rufe nur in einer festen Richtung gesammelt],
    [Zwei-Knopf (Richtung)], [auf und ab], [Halt nur bei Rufen in Fahrtrichtung],
    [Gruppe], [gemeinsam für mehrere Aufzüge], [Außenruf geht an den günstigsten Fahrkorb],
    [Zielwahl], [Zehnertastatur], [Fahrgast bekommt vorab einen Fahrkorb zugewiesen],
  ),
  caption: [Steuerungsarten von Aufzügen nach @unger2025steuerung[Abschn. 7.2--7.5]],
) <tab:steuerungsarten>

Das Projekt setzt die Richtungs-Sammelsteuerung für einen einzelnen Aufzug um. Sie folgt dem Richtungsprinzip: Der Aufzug bedient zuerst alle Rufe in seiner Fahrtrichtung, fährt diese Richtung bis zum letzten Ziel zu Ende und kehrt erst dann um; Fahrgäste in Gegenrichtung werden auf dem Weg nicht mitgenommen @amev-aufzug-2022[S. 45--47] @unger2025steuerung[Abschn. 7.3].

Für die Sicherheit ist die Tür entscheidend. Der Verriegelungskontakt jeder Schachttür liegt im Sicherheitskreis und unterbricht beim Öffnen den Stromkreis zum Antrieb, und zwar in der Hardware, nicht im Steuerungsprogramm @unger2025steuerung[Abschn. 7.1] @unger2025tueren[Abschn. 9.3]. Eine Lichtschranke oder Lichtleiste muss eine schließende Tür wieder öffnen, wenn sich etwas im Türbereich befindet @din-en-81-20 @unger2025tueren[Abschn. 9.11]. Übliche Offenhaltezeiten bis zum selbsttätigen Schließen liegen bei etwa drei bis sechs Sekunden @amev-aufzug-2022[S. 77].

#import "../vorlage.typ": todo, offen

// Ziel (Til, 25.11.): Ein fachfremder Leser soll nach diesem Kapitel den Bericht
// verstehen. Gekuerzt 25.11.2026; Seminarabbildungen bleiben (Til).
// Herstellerangaben: Seminarunterlagen UND oeffentliche ABB-Handbuecher zitieren (Til).
= Grundlagen <kap:grundlagen>

== Ebenen der Automatisierung <kap:pyramide>

Die Aufgaben in einem automatisierten Betrieb werden üblicherweise in Ebenen gegliedert, die zusammen die Automatisierungspyramide bilden (@abb:pyramide) @meudt2017. Auf der Feldebene erfassen und beeinflussen Sensoren und Aktoren den Prozess, zum Beispiel Taster, Endschalter oder Motoren. Auf der Steuerungsebene werten Controller diese Signale aus und steuern und regeln verschiedene Abläufe. Auf der Prozessleitebene überwacht und bedient das Personal die Anlage über Bedienbilder, Meldungen und Verlaufskurven. Darüber koordinieren die Betriebsleitebene mit einem System zur Produktionssteuerung und die Unternehmensebene mit einem System für Geschäftsprozesse die Fertigung sowie betriebswirtschaftliche Abläufe @babel2024[Abschn. 6.2]. Nach unten nimmt das Datenmenge ab, während die Anforderungen an kurze Reaktionszeiten steigen @heinrich2020[Abschn. 1.2].

#figure(
  image("../bilder/kap3-automatisierungspyramide.svg", width: 90%),
  caption: [Automatisierungspyramide mit Einordnung des Fahrstuhlprojekts, eigene Darstellung nach @meudt2017 @babel2024, mit KI-Unterstützung umgesetzt],
) <abb:pyramide>

Das Fahrstuhlprojekt deckt die unteren drei Ebenen ab: Taster, Türen und Antrieb gehören zur Feldebene, existieren aber nur als Variablen in der Simulation. Die Steuerung läuft auf einem Soft Controller, der einen AC~800M auf dem PC nachbildet (@kap:ac800m); ein echter AC~800M war nicht vorhanden. Bedient wird der Aufzug über ein Grafikbild.

== Prozessleitsysteme und System 800xA <kap:pls>
Ein Prozessleitsystem (PLS) fasst Steuerungs- und Prozessleitebene zu einem System aus Leitrechnern, Netzwerken, Controllern und Feldkomponenten zusammen. Große, verteilte Systeme lassen Änderungen im laufenden Betrieb zu und erreichen durch Redundanz eine hohe Zuverlässigkeit; eingesetzt werden sie vor allem in der Prozessindustrie @heinrich2020[Abschn. 1.4].

#figure(
  image("../bilder/seminar-800xa-topologie.png", width: 85%),
  caption: [Aufbau eines Systems 800xA aus Servern, Bedienplätzen (Workplaces), Controllern und Feldgeräten, Quelle: @abb-t32x-02[S. 2-10]],
) <abb:topologie>

Das System~800xA ist ein Prozessleitsystem von ABB @abb-t32x-02[S. 2-3]. Sein Aufbau (@abb:topologie) orientiert sich an der Automatisierungspyramide: Bedienplätze und Server bilden die Leitsystemebene. Dabei verwaltet der Aspect Server die zentralen Systemdaten, während Connectivity Server die Verbindung zu den Controllern aufbauen @abb-t32x-02[S. 2-11]. Über ein eigenes Steuerungsnetzwerk bilden die Controller die Steuerungsebene und sind über Feldbusse mit den Feldgeräten verbunden @abb-t32x-02[S. 2-12]. Diese Controller sind direkt in das System integriert; Steuerungen anderer Hersteller lassen sich hingegen erst über spezielle Anbindungspakete einbinden @abb-t32x-02[S. 2-6]. Jedes Anlagenteil wird als eigenständiges Objekt abgebildet, dem zugehörige Funktionen wie Alarme, Verlaufskurven oder Bedienbilder zugeordnet sind @abb-t32x-02[S. 2-7]. Die Bedienbilder dienen dabei als grafische Benutzeroberfläche für die Anlagenführung @abb-t32x-09[S. 9-3--9-4].

== ABB AC 800M und Control Builder M <kap:ac800m>
Der AC~800M ist der Controller von System~800xA und arbeitet auf der Steuerungsebene, wo er die Steuerungslogik des Systems ausführt. Sein Aufbau (@abb:ac800m) ist modular auf einer Tragschiene angeordnet: Den Mittelpunkt bildet ein Prozessormodul der Reihe PM8xx. Daneben befinden sich Kommunikationsmodule für unterschiedliche Übertragungsprotokolle sowie Ein- und Ausgabemodule der Reihe S800, die Signale aus dem Prozess aufnehmen und ausgeben @abb-t315c-05[S. 5-4, 5-7--5-8] @abb-ac800m-hardware. Im Projekt wurde keine physische Hardware verwendet; stattdessen kam ein Soft Controller zum Einsatz, der den Controller auf dem PC simuliert @abb-t315c-05[S. 5-70] @abb-ccb-getting-started.

#figure(
  image("../bilder/seminar-ac800m-aufbau.png", width: 75%),
  caption: [Aufbau eines AC~800M mit Kommunikationsmodulen, CPU und E/A-Modulen S800, Quelle: @abb-t315c-05[S. 5-4]],
) <abb:ac800m>

Der Controller bearbeitet seine Programme in Tasks mit jeweils festgelegtem Zeitintervall und eigener Priorität; standardmäßig stehen Fast, Normal und Slow mit 50, 250 und 1000~ms zur Verfügung @abb-t315c-10[S. 10-6--10-7] @abb-ac800m-configuration. Bei jedem Durchlauf liest der Controller zuerst alle Eingangszustände in den Speicher ein, berechnet anschließend den Programmcode und gibt die Ergebnisse an die Ausgänge aus. Dieser Ablauf wiederholt sich entsprechend dem zugewiesenem Task-Intervall @abb-t315c-10[S. 10-3] (@abb:sps-zyklus, oben). Ein kurzes Eingangssignal, etwa ein Tastendruck, wird daher nur in wenigen Durchläufen erkannt und muss im Programm gespeichert werden, um länger verwendbar zu bleiben (@abb:sps-zyklus, unten)

#figure(
  image("../bilder/kap3-sps-zyklus.svg", width: 85%),
  caption: [Zyklische Ausführung einer Task im AC~800M, eigene Darstellung nach @abb-t315c-10[S. 10-3], mit KI-Unterstützung umgesetzt],
) <abb:sps-zyklus>

Programmiert wird der AC~800M mit Control Builder M in den Sprachen der Norm DIN EN 61131-3 @din-en-61131-3 @abb-t315c-04[S. 4-31]; im Projekt kam die an Pascal angelehnte textbasierte Sprache Structured Text zum Einsatz. Die Norm unterteilt Programme in wiederverwendbare Bausteine: Eine Funktion merkt sich keine Werte zwischen Aufrufen, ein Funktionsbaustein speichert dagegen eigene Zustände von Durchlauf zu Durchlauf und wird vor dem Einsatz als eigenes Exemplar angelegt @john2009[S. 22]. Control Builder M erweitert dies um Control Modules und Diagramme @abb-t315c-04[S. 4-23]. Control Modules werden grafisch verknüpft, wobei das System die Abarbeitungsreihenfolge eigenständig bestimmt, während ein Funktionsbaustein im Programmcode gezielt aufgerufen wird @abb-t315c-06[S. 8-5] @abb-t315c-04[S. 4-30] @abb-ac800m-configuration. Diagramme tauschen Werte über Kommunikationsvariablen aus @abb-t315c-07[S. 7-4] @abb-t315c-12[S. 12-4].

Ein Projekt in Control Builder M gliedert sich in Bibliotheken mit wiederverwendbaren Vorlagen, Applications, in denen daraus einzelne Elemente erzeugt und verknüpft werden, sowie Controller, deren Tasks diese Applications ausführen @abb-t315c-04[S. 4-2, 4-10--4-14] @abb-t315c-06[S. 8-4] @abb-ccb-getting-started. Datenlisten werden nicht wie in C++ über einen direkten Index Liste[i] angesprochen, sondern als ArrayObject verwaltet, das mit CreateArray erzeugt und über Systemfunktionen wie GetArray, PutArray und InsertArray ausgelesen sowie geändert wird @abb-cbm-hilfe-arrays.

== Sammelsteuerung von Aufzügen <kap:sammelsteuerung>
Die Steuerung eines Aufzugs erfasst die Rufe an den Haltestellen und im Fahrkorb und legt fest, in welcher Reihenfolge diese gesammelt abgearbeitet werden. Die Betriebsarten unterscheiden sich vor allem in den Bedienelemente an den Haltestellen (@tab:steuerungsarten).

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

Das Projekt setzt die Richtungs-Sammelsteuerung für einen einzelnen Aufzug um. Dabei gilt das Richtungsprinzip: Der Aufzug arbeitet zuerst alle Rufe in der aktuellen Fahrtrichtung ab, fährt diese bis zum letzten Ziel vollständig ab und kehrt erst danach seine Richtung um; Rufe in Gegenrichtung werden währenddessen noch nicht bedient @amev-aufzug-2022[S. 45--47] @unger2025steuerung[Abschn. 7.3].

Für die Sicherheit ist die Tür entscheidend. Der Verriegelungskontakt jeder Schachttür gehört zum Sicherheitskreis und trennt beim Öffnen den Antriebsstrom direkt über die Schaltung, also nicht per Software im Steuerungsprogramm @unger2025steuerung[Abschn. 7.1] @unger2025tueren[Abschn. 9.3]. Eine Lichtschranke oder Sensorleiste muss eine schließende Tür wieder öffnen, sobald etwas den Türbereich blockiert @din-en-81-20 @unger2025tueren[Abschn. 9.11]. Offenhaltezeiten bis zum Schließen der Tür liegen bei etwa drei bis sechs Sekunden @amev-aufzug-2022[S. 77].

#todo[Ab hier weitermachen.]
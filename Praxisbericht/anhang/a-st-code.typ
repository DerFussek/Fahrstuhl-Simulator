#import "../vorlage.typ": code-abbildung

// Ausschnitte direkt aus ControlBuilder/ eingelesen (bleiben damit aktuell).
// Braucht beim Kompilieren --root . im Repo-Wurzelordner.
// Nur Stellen, auf die der Text verweist; der vollstaendige Code liegt im Repository.
// TODO nach dem Umbau des Repos: konkrete Pfade der Code-Ordner ergaenzen.
= Ausschnitte aus dem Structured-Text-Code <anh:st>

Dieser Anhang enthält nur die Teile des Codes, auf die der Text verweist. Der vollständige Code aller Bausteine sowie der C++-Prototyp mit seinem Testprogramm liegen im Git-Repository des Projekts: #link("https://github.com/DerFussek/Fahrstuhl-Simulator")[github.com/DerFussek/Fahrstuhl-Simulator].

== Datentyp Target
#code-abbildung("../ControlBuilder/DT_FahrstuhlLib/Target.st", [Datentyp Target (@kap:zielliste), eigene Darstellung])

== Rufe abfragen in TD_Gondel
#code-abbildung("../ControlBuilder/DT_FahrstuhlLib/ControlModuleTypes/TD_Gondel.st", [Abfrage der Innentaster und Aufruf von AddTargetToList im Control Module TD_Gondel (@kap:bausteine), eigene Darstellung], zeilen: (150, 180))

== Function Block AddTargetToList
#code-abbildung("../ControlBuilder/DT_FahrstuhlLib/FunctionBlockTypes/AddTargetToList.st", [Einsortieren eines Rufs im Function Block AddTargetToList (@kap:zielliste), ohne Kopfkommentar, eigene Darstellung], zeilen: (36, 210))

// Praxisbericht Fahrstuhl-Steuerung
// Form nach dem T1000-Musterbericht (Projektarbeit I, ABB Mannheim), seit 19.11.2026.
// Kompilieren aus dem Repo-Wurzelordner (damit der Anhang den Code einlesen kann):
//   typst watch --root . Praxisbericht/main.typ

#import "vorlage.typ": *

#show: praxisbericht.with(
  titel: [Entwicklung einer Aufzugssteuerung in Structured Text mit ABB Control Builder M],
  art: [Praxisbericht],
  studiengang: [Elektrotechnik],
  studienrichtung: [Automation],
  autor: [Til Dussel],
  ort: [Mannheim],
  abgabedatum: [04.12.2026],           // eine Woche nach Ende der Praxisphase (Til, 24.11.)
  bearbeitungszeitraum: [05.10.2026 -- 27.11.2026],   // Praxisphase; Bericht geschrieben 16.11.--04.12.
  matrikelnummer: [2519231],
  kurs: [TEIT26A],
  abteilung: [Service-Region Mannheim, Energy Industries],  // Til, 24.11.
  firma: [ABB AG, Mannheim],                 // laut Til 24.11.: ABB AG, ABB Campus Mannheim
  betreuer-firma: [Joachim A. Müller],
  gutachter-hochschule: none,          // Uebung der ABB: kein Gutachter der DHBW

  // Reihenfolge im PDF wie im Muster: Sperrvermerk, Erklaerung, Taetigkeiten,
  // Verzeichnisse, Abkuerzungen, Vorwort
  sperrvermerk: include "vorspann/sperrvermerk.typ",
  erklaerung-ki: include "vorspann/erklaerung-ki.typ",
  taetigkeiten: include "vorspann/taetigkeiten.typ",
  abkuerzungen: include "vorspann/abkuerzungen.typ",
  vorwort: include "vorspann/vorwort.typ",

  // Im Muster gibt es keine Kurzzusammenfassung. Falls der Betreuer eine will:
  // kurzfassung: include "vorspann/kurzfassung.typ",

  // Vor der Abgabe auf false setzen: blendet alle grauen Platzhalter aus
  zeige-entwurf: true,
)

// Hauptteil: Richtwert 10-15 Seiten reiner Text
// Abbildungen stehen im Quelltext direkt hinter dem Absatz, der sie behandelt,
// und gleiten nicht (Til, 29.11.2026: gleitende Bilder landeten vor der
// Kapitelueberschrift bzw. zwischen fremden Absaetzen).

#include "kapitel/01-einleitung.typ"
#include "kapitel/02-praxisphase.typ"
#include "kapitel/03-grundlagen.typ"
#include "kapitel/04-anforderungen.typ"
#include "kapitel/05-loesungsentwurf.typ"
#include "kapitel/06-umsetzung.typ"
#include "kapitel/07-test.typ"
#include "kapitel/08-zusammenfassung.typ"

// Literaturverzeichnis wie im Muster ohne Kapitelnummer, Stil IEEE
#kapitel-ohne-nummer[Literaturverzeichnis] <kap:literatur>
#bibliography("literatur.bib", style: "ieee", title: none, full: false)

#include "kapitel/09-ki-anmerkung.typ"

#show: anhang
#include "anhang/a-st-code.typ"
#include "anhang/d-skizzen.typ"

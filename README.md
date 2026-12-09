# Pipeline-Dashboard

Ein Dashboard für die Vertriebspipeline als einzelne Webseite. Es liest eine CSV-Datei mit Deals ein und zeigt:

- Offene Pipeline (Summe der nicht abgeschlossenen Deals)
- Gewichtete Prognose (Amount × Probability)
- Gefährdete Deals: letzter Kontakt vor mehr als 10 Tagen, ältester zuerst
- Pipeline nach Phase
- Prioritäten: offene Deals nach frühestem CloseDate, mit nächstem Schritt und Status

Fehlende Daten werden nie ergänzt, sondern gelb als „No date“ markiert. Farben gibt es nur für den Status: rot = gefährdet, grün = gesund, gelb = Daten fehlen.

## Starten

- **Online:** https://ingomoesche-coder.github.io/pipeline-dashboard/ (lädt die Beispieldaten; über „Neue CSV hochladen“ lassen sich eigene Daten anzeigen, sie bleiben im Browser und werden nicht hochgeladen)
- **Mac:** `Dashboard starten.command` doppelklicken. Das Dashboard öffnet sich im Browser und lädt `Beispiel-Pipeline.csv` aus diesem Ordner.
- **Ohne Startdatei:** `index.html` im Browser öffnen und die CSV über „Neue CSV hochladen“ auswählen.

## CSV-Format

Spalten: `Account, Contact, Stage, Amount, Probability, CloseDate, LastContact, NextStep`

- Stage: Discovery, Demo, Proposal, Negotiation, Closed Won, Closed Lost
- Datumsangaben als `JJJJ-MM-TT` oder `TT.MM.JJJJ`
- Trennzeichen Komma oder Semikolon

`Beispiel-Pipeline.csv` enthält erfundene Testdaten.

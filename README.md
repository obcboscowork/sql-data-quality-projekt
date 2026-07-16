SQL Datenqualitäts-Projekt

Ein selbst entwickeltes MySQL-Projekt, das typische Datenqualitätsprobleme in schnell entwickelten Systemen simuliert — und zeigt, wie man sie systematisch findet und behebt.

Worum geht es?

Schnell entwickelte Tools lösen Probleme sofort, sammeln aber über Zeit oft Datenfehler an — zum Beispiel doppelte Einträge oder uneinheitliche Schreibweisen. Dieses Projekt bildet ein realistisches Szenario nach: eine Datenbank für Kunden, Fälle und Agenten, mit absichtlich eingebauten Datenqualitätsproblemen, wie sie in einem echten, gewachsenen System vorkommen könnten.

Aufbau


schema.sql — Datenbankstruktur: vier verknüpfte Tabellen (kunden, agenten, faelle, anrufe) mit Primär- und Fremdschlüsseln
seed_data.sql — Realistische Testdaten, inklusive absichtlicher Fehler: ein doppelter Kunde, uneinheitliche Status-Schreibweisen, ein Ausreißer-Betrag
audit_queries.sql — Fünf Abfragen, die diese Probleme systematisch aufdecken, plus eine Korrektur-Abfrage, die eines der Probleme behebt


Was das Projekt zeigt


Datenbankdesign mit korrekten Constraints (NOT NULL, PRIMARY KEY, FOREIGN KEY)
Erkennung von Duplikaten, fehlenden Werten, unmöglichen Daten und Ausreißern
Normalisierung uneinheitlicher Daten mit UPDATE und LOWER()
Verknüpfung mehrerer Tabellen mit JOIN, um Rohdaten in lesbare Berichte umzuwandeln


Warum dieses Projekt

Ich habe es gebaut, um zu üben, wie man Datenqualität in einem produktiven System systematisch prüft — nicht nur Probleme zu finden, sondern sie auch nachvollziehbar zu dokumentieren und zu beheben.

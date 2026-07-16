/* Fälle mit unmöglichem Datum: geschlossen vor der Erstellung. */
/* Cases with an impossible date: closed before they were created. */
SELECT fall_id, erstellt_am, geschlossen_am
FROM faelle
WHERE erstellt_am > geschlossen_am;

/* Kundennamen, die mehrfach vorkommen - mögliche Duplikate. */
/* Customer names that appear more than once - possible duplicates. */
SELECT name, COUNT(*)
FROM kunden
GROUP BY name
HAVING COUNT(*) > 1;

/* Korrektur: Status wird auf Kleinschreibung normalisiert. */
/* Fix: status is normalized to lowercase. */
SET SQL_SAFE_UPDATES = 0;
UPDATE faelle
SET status = LOWER(status)
WHERE BINARY status != LOWER(status);

/* Status-Schreibweisen mit Hexwert - zeigt Groß-/Kleinschreibungsunterschiede. */
/* Status spellings with hex value - shows case differences. */
SELECT status, HEX(status), COUNT(*)
FROM faelle
GROUP BY status, HEX(status);

/* Kunden ohne E-Mail-Adresse. */
/* Customers with no email address. */
SELECT kunde_id, name, email
FROM kunden
WHERE email IS NULL;

/* Fall mit einem Betrag über dem Dreifachen des Durchschnitts. */
/* Case with an amount over three times the average. */
SELECT fall_id, status, betrag
FROM faelle
WHERE betrag > (SELECT AVG(betrag) * 3 FROM faelle);

/* Verknüpft Fälle mit Kunden- und Agentennamen statt nur IDs. */
/* Joins cases with customer and agent names instead of just IDs. */
SELECT fall_id, kunden.name AS kunde_name, agenten.name AS agent_name, status
FROM faelle
JOIN kunden ON faelle.kunde_id = kunden.kunde_id
JOIN agenten ON faelle.agent_id = agenten.agent_id;
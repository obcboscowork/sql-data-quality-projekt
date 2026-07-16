use gutcontact_datenqualitat;

/* Kunden, die nach dem 01.03.2024 erstellt wurden. */
/* Customers created after 2024-03-01. */
select kunde_id, name, erstellt_am
from kunden
where erstellt_am > '2024-03-01';

/* Fälle mit einem Betrag zwischen 100 und 500. */
/* Cases with an amount between 100 and 500. */
select fall_id , betrag
from faelle
where betrag > 100 AND betrag < 500;

/* Anzahl der Fälle pro Agent. */
/* Number of cases per agent. */
select agenten.name, count(*)
from faelle
join agenten on faelle.agent_id = agenten.agent_id
group by agenten.name;

/* Kunden sortiert nach Erstellungsdatum, neueste zuerst. */
/* Customers sorted by creation date, newest first. */
select kunde_id, name, erstellt_am
from kunden
order by erstellt_am desc;

/* Die drei teuersten Fälle nach Betrag. */
/* The three most expensive cases by amount. */
select fall_id, betrag
from faelle
order by betrag desc
limit 3;

/* Gesamtanzahl der Kunden. */
/* Total number of customers. */
select count(*) from kunden;

/* Verknüpft Kunde, Agent und Status zu jedem Fall. */
/* Joins customer, agent, and status for each case. */
select faelle.status, kunden.name as kunden_name, agenten.agent_id, agenten.name as agent_name
from faelle
join kunden on faelle.kunde_id = kunden.kunde_id
join agenten on faelle.agent_id = agenten.agent_id;

/* Kunde mit der kürzesten Adresse. */
/* Customer with the shortest address. */
select kunde_id , name , adresse
from kunden
order by length(adresse) asc
limit 1;

/* Gesamtsumme aller Beträge über alle Fälle. */
/* Total sum of all amounts across all cases. */
select sum(betrag)
from faelle;

/* Jeder Fall mit der Telefonnummer des Kunden statt des Namens. */
/* Each case with the customer's phone number instead of their name. */
select fall_id, kunden.telefon
from faelle
join kunden on faelle.kunde_id = kunden.kunde_id;





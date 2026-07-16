USE gutcontact_datenqualitat;

INSERT INTO agenten (agent_id, name) VALUES
(1, 'Sabine Meler'),
(2, 'Jonas Krüger'),
(3, 'Petra Wolf'),
(4, 'Timo Fischer');

INSERT INTO kunden (kunde_id, name, email, telefon, adresse, erstellt_am) VALUES
(1, 'Michael Schmidt', 'm.schmidt@web.de', '015112345', 'Bahnhofstraße 4, Magdeburg', '2024-01-10'),
(2, 'Michael Schmidt', 'm.schmidt@web.de', '015112345', 'Bahnhofstraße 4, Magdeburg', '2024-01-10'),
(3, 'Anna Krause', NULL, '017798765', 'Ringweg 9, Halle', '2024-02-03'),
(4, 'Farid Hossain', NULL, '017795666', 'Wiesenweg 2, Leipzig', '2024-02-20'),
(5, 'Julia Bauer', 'julia.bauer@mail.de', '016611223', 'Amselweg 7, Magdeburg', '2024-03-01');

INSERT INTO kunden (kunde_id, name, email, telefon, adresse, erstellt_am) VALUES
(6, 'Karl Neumann', NULL, '015533221', 'Feldstraße 12, Dessau', '2024-03-15'),
(7, 'Sven Otto', 'sven.otto@web.de', '017788990', 'Parkallee 5, Magdeburg', '2024-04-02'),
(8, 'Lena Vogel', 'lena.vogel@gmx.de', '015998877', 'Hauptstraße 88, Halle', '2024-04-18');

INSERT INTO faelle (fall_id, kunde_id, agent_id, status, betrag, erstellt_am, geschlossen_am) VALUES
(101, 1, 1, 'offen', 450.00, '2024-02-01', NULL),
(102, 2, 1, 'Offen', 120.00, '2024-02-05', NULL),
(103, 3, 2, 'geschlossen', 80.50, '2024-02-10', '2024-02-20'),
(104, 5, 3, 'OFFEN', 9999.00, '2024-03-05', NULL),
(105, 6, 2, 'geschlossen', 60.00, '2024-03-10', '2024-03-02'),
(106, 7, 4, 'in Bearbeitung', 210.00, '2024-04-05', NULL),
(107, 8, 3, 'geschlossen', 95.00, '2024-04-20', '2024-04-25');

select * from agenten;
select * from kunden;
select * from faelle;
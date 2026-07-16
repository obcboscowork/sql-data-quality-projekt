use gutcontact_datenqualitat;

set foreign_key_checks = 0;
truncate table faelle;
set foreign_key_checks = 1;

INSERT INTO faelle (fall_id, kunde_id, agent_id, status, betrag, erstellt_am, geschlossen_am) VALUES
(101, 1, 1, 'offen', 450.00, '2024-02-01', NULL),
(102, 2, 1, 'Offen', 120.00, '2024-02-05', NULL),
(103, 3, 2, 'geschlossen', 80.50, '2024-02-10', '2024-02-20'),
(104, 5, 3, 'OFFEN', 9999.00, '2024-03-05', NULL),
(105, 6, 2, 'geschlossen', 60.00, '2024-03-10', '2024-03-02'),
(106, 7, 4, 'in Bearbeitung', 210.00, '2024-04-05', NULL),
(107, 8, 3, 'geschlossen', 95.00, '2024-04-20', '2024-04-25');
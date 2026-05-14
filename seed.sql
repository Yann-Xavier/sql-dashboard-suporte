-- Base pequena para validar indicadores de suporte.

INSERT INTO customers (customer_id, customer_name, segment) VALUES
    (1, 'Atlas Tecnologia', 'SaaS'),
    (2, 'Alpha Contabil', 'Contabilidade'),
    (3, 'Beta Servicos', 'Servicos');

INSERT INTO agents (agent_id, agent_name, team) VALUES
    (1, 'Ana', 'N1'),
    (2, 'Bruno', 'N2'),
    (3, 'Camila', 'CS');

INSERT INTO tickets (
    ticket_id,
    customer_id,
    agent_id,
    priority,
    status,
    opened_at,
    resolved_at,
    sla_due_at
) VALUES
    (1, 1, 1, 'high', 'resolved', '2024-03-01 08:00:00', '2024-03-01 10:30:00', '2024-03-01 12:00:00'),
    (2, 2, 2, 'critical', 'open', '2024-03-01 09:15:00', NULL, '2024-03-01 11:15:00'),
    (3, 1, 1, 'medium', 'pending', '2024-03-02 14:00:00', NULL, '2024-03-03 14:00:00'),
    (4, 3, 3, 'low', 'resolved', '2024-03-03 10:00:00', '2024-03-04 09:00:00', '2024-03-05 10:00:00'),
    (5, 2, 2, 'high', 'resolved', '2024-03-04 11:00:00', '2024-03-04 17:00:00', '2024-03-04 15:00:00');

INSERT INTO csat_responses (csat_id, ticket_id, rating, responded_at) VALUES
    (1, 1, 5, '2024-03-01 11:00:00'),
    (2, 4, 4, '2024-03-04 10:00:00'),
    (3, 5, 3, '2024-03-04 18:00:00');


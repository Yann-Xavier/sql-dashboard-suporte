-- Backlog atual por prioridade.
SELECT
    priority,
    COUNT(*) AS open_tickets
FROM tickets
WHERE status IN ('open', 'pending')
GROUP BY
    priority
ORDER BY
    open_tickets DESC;

-- Tickets resolvidos dentro e fora do SLA.
SELECT
    CASE
        WHEN resolved_at <= sla_due_at THEN 'within_sla'
        ELSE 'breached_sla'
    END AS sla_status,
    COUNT(*) AS total_tickets
FROM tickets
WHERE status = 'resolved'
GROUP BY
    CASE
        WHEN resolved_at <= sla_due_at THEN 'within_sla'
        ELSE 'breached_sla'
    END;

-- Produtividade por analista.
SELECT
    a.agent_name,
    a.team,
    COUNT(t.ticket_id) AS assigned_tickets,
    SUM(CASE WHEN t.status = 'resolved' THEN 1 ELSE 0 END) AS resolved_tickets
FROM agents AS a
LEFT JOIN tickets AS t
    ON t.agent_id = a.agent_id
GROUP BY
    a.agent_id,
    a.agent_name,
    a.team
ORDER BY
    resolved_tickets DESC;

-- Tempo medio de resolucao em horas por prioridade.
SELECT
    priority,
    ROUND(AVG((julianday(resolved_at) - julianday(opened_at)) * 24), 2) AS avg_resolution_hours
FROM tickets
WHERE status = 'resolved'
GROUP BY
    priority
ORDER BY
    avg_resolution_hours DESC;

-- CSAT medio por analista.
SELECT
    a.agent_name,
    ROUND(AVG(c.rating), 2) AS average_csat,
    COUNT(c.csat_id) AS total_responses
FROM csat_responses AS c
INNER JOIN tickets AS t
    ON t.ticket_id = c.ticket_id
INNER JOIN agents AS a
    ON a.agent_id = t.agent_id
GROUP BY
    a.agent_id,
    a.agent_name
ORDER BY
    average_csat DESC;


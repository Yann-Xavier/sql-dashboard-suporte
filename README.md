# SQL Dashboard de Suporte

Projeto SQL para indicadores de suporte, CS e atendimento.

## Objetivo

Criar consultas para acompanhar:

- volume de tickets;
- backlog aberto;
- SLA vencido;
- tempo medio de resolucao;
- produtividade por analista;
- CSAT medio.

## Como executar com SQLite

```bash
sqlite3 suporte.db < schema.sql
sqlite3 suporte.db < seed.sql
sqlite3 suporte.db < queries.sql
```


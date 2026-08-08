# ETL Process

```mermaid

---
config:
  theme: dark
---

flowchart TD

download[Download .csv from ML]
sftp[SFTP to rpi3]
pandas_read[pandas reads csv]
pandas_to_sql[pandas writes
  to holdings_staging
  in postgresql]
update_accts[make accts updates]
update_securities[make securities updates]
insert_prices[add prices]
position_history[update position history]
positions[add update delete positions]

download --> sftp
sftp --> pandas_read
pandas_read --> pandas_to_sql
pandas_to_sql --> update_accts
update_accts --> update_securities
update_securities --> insert_prices
insert_prices --> position_history
position_history --> positions
```

```mermaid
architecture-beta
    service user(mdi:account)
    service lambda(logos:aws-lambda)

    user:R --> L:lambda
```

## To Do

⬜ trigger to update modified date fields

⬜ create pricing table in db

⬜ stored procedure to update prices

⬜ add sql folder in project

⬜ put sql files required to create the investments database, including tables, keys, stored procs, triggers, etc.

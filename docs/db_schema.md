# Securities

| Field       | Type | NULL | Special     |
| ----------- | ---- | ---- | ----------- |
| SecId       | text | no   | primary key |
| Description | text | no   |             |
| AssetType   | text | no   | check/enum  |

## Positions

| Field      | Type          | NULL | Special     |
| ---------- | ------------- | ---- | ----------- |
| PositionId | int           | no   | primary key |
| Amount     | float/decimal | no   | pos & neg   |
| Cost       | float/decimal | no   | pos         |

## Prices

| Field      | Type          | NULL | Special               |
| ---------- | ------------- | ---- | --------------------- |
| PriceId    | integer       | no   | primary key           |
| SecId      | text          | no   | foreign key           |
| price_date | Date          | no   | C.O.B. only - no time |
| price      | numeric(12,6) | no   |                       |

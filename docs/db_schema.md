## Securities

| Field       | Type        | NULL | Special     |
| ----------- | ----------- | ---- | ----------- |
| SecId       | varchar(20) | no   | primary key |
| Description | varchar(50) | no   |             |
| AssetType   | varchar(10) | no   | check/enum  |

## Positions

| Field      | Type          | NULL | Special     |
| ---------- | ------------- | ---- | ----------- |
| PositionId | int           | no   | primary key |
| Amount     | float/decimal | no   | pos & neg   |
| Cost       | float/decimal | no   | pos         |

## Prices

| Field   | Type        | NULL | Special               |
| ------- | ----------- | ---- | --------------------- |
| PriceId | int         | no   | primary key           |
| SecId   | varchar(20) | no   | foreign key           |
| Date    | Date        | no   | C.O.B. only - no time |

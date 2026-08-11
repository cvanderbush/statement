import pandas as pd  # noqa: I001
from db_config import DB

from sqlalchemy import create_engine, text
from sqlalchemy.engine import URL  # method to create the connection string

engine = create_engine(
    URL.create(
        "postgresql+psycopg",
        username=DB.user,
        password=DB.password,
        host=DB.host,
        port=DB.port,
        database=DB.database,
    ),
    echo=False,
)

raw = pd.read_csv('data/Holdings_08072026.csv')

# grab only the columns we're interested in
df = raw[['COB Date', 'Symbol', 'CUSIP #', 'Security Description', 'Account Nickname', 'Account #', 'Quantity', 'Price ($)', 'Value ($)']]

# rename the columns
df.columns=['position_date', 'symbol', 'cusip', 'security_description', 'account_description', 'account_number', 'quantity', 'price', 'value']

# convert columns that should be numeric
numeric_columns = ['quantity', 'price', 'value']
for col in numeric_columns:
    df[col] = pd.to_numeric(df[col]
                               .str.replace(",", "")
                                .str.replace("$", "") # need to remove , and $, to_numeric can't handle
                               )

# convert columns that should be datetime
df['position_date'] = pd.to_datetime(df['position_date'])

# divide the prices of bonds by 100
# using the criteria that quantity * price is going to be more than 90 times 
# greater than the value (have to consider accrued interest), when the bond price is not taken as a percent
df.loc[df['quantity'] * df['price'] > 90 * df['value'], 'price'] = df['price']/100

# no longer need the 'value' column
df = df.drop(columns='value')


with engine.begin() as conn:
    conn.execute(text("TRUNCATE TABLE holdings_staging"))

    # save df to Postgresql database 'holdings_staging' via SQL Alchemy engine connection
    df.to_sql('holdings_staging', conn, if_exists='append', index=False)

    conn.execute(text("call load_positions()"))
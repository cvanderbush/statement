import pandas as pd
from sqlalchemy import create_engine
from sqlalchemy.sql import text
import pymysql # import may not be needed, only used in connection string


# create the SQLAlchemy engine
engine = create_engine('mysql+pymysql://db_username:db_pw@localhost/db_name?charset=utf8')


# create the query and parameterize any input
query = text("SELECT started, title, channelCode " +
             "FROM songs " +
             "WHERE started= :started" +
             "   and title = :title " +
             "    and channelCode = :channelCode"
             )

params = {
    'started': song['started'],
    'title': song['title'],
    'channelCode': song['channelCode']
}


# execute query
with engine.connect() as conn:
    result = conn.execute(query, params)

    if result.rowcount > 0:
        #do something
        pass

# append pandas df contents to an existing db
with engine.connect() as conn:
    df.to_sql(name='table_name', con=conn, if_exists='append', index=False)

 
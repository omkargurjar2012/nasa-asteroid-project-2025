
import streamlit as st
import sqlite3
import pandas as pd

# Define queries dictionary here
queries = {
    "1. Count approaches per asteroid": '''
        SELECT a.id, a.name, COUNT(ca.close_approach_date) AS num_approaches
        FROM asteroids a
        JOIN close_approach ca ON a.id = ca.neo_reference_id
        GROUP BY a.id, a.name
        ORDER BY num_approaches DESC
        LIMIT 10;
    ''',
    "2. Top 10 fastest asteroids": '''
        SELECT ca.neo_reference_id, a.name, ca.close_approach_date, ca.relative_velocity_kmph
        FROM close_approach ca
        JOIN asteroids a ON ca.neo_reference_id = a.id
        ORDER BY ca.relative_velocity_kmph DESC
        LIMIT 10;
    ''',
    "3. Find potentially hazardous asteroids (more than 3 approaches)": '''
        SELECT a.id, a.name, COUNT(*) as approach_count
        FROM asteroids a
        JOIN close_approach ca ON a.id = ca.neo_reference_id
        WHERE a.is_potentially_hazardous_asteroid = 1
        GROUP BY a.id, a.name
        HAVING approach_count > 3
        ORDER BY approach_count DESC;
    '''
}

# Streamlit UI
st.title("NASA NEO Asteroids Dashboard")
conn = sqlite3.connect('nasa_asteroids.db')

query_name = st.sidebar.selectbox("Choose a Query", list(queries.keys()))
st.header(f"Results for: {query_name}")
df = pd.read_sql_query(queries[query_name], conn)
st.dataframe(df)
conn.close()

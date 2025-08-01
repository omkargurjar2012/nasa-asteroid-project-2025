NASA Near-Earth Object (NEO) Tracking & Insights Project

1. 01_data_extraction.ipynb
    - Fetches asteroid data from NASA API
    - Outputs cleaned lists: asteroids_raw and close_approaches

2. sample_asteroids.csv
    - Example CSV to use if API is unavailable (for offline DB testing)

3. 02_db_setup_and_insert.ipynb
    - Creates SQLite tables: asteroids, close_approach
    - Inserts cleaned data

4. 03_sql_queries.sql
    - 125+ required analytical queries for insight and business questions

5. 04_streamlit_app.py
    - Streamlit app for query selection, results display, and user filtering

Instructions:
- Start with 01_data_extraction.ipynb (run all, save data).
- Use sample_asteroids.csv if offline.
- Move to 02_db_setup_and_insert.ipynb to build your DB.
- Explore queries in 03_sql_queries.sql.
- Launch dashboard with 04_streamlit_app.py.


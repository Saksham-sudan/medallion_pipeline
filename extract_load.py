import requests
import duckdb
import json
from datetime import datetime

def main():
    print("Fetching data from Open-Meteo....")
    url = "https://api.open-meteo.com/v1/forecast"

    params = {
        "latitude": 51.5085,  # London
        "longitude": -0.1257,
        "daily": ["temperature_2m_max", "temperature_2m_min", "precipitation_sum"],
        "past_days": 7,
        "timezone": "auto"
    }

    response = requests.get(url, params=params)
    data = response.json()

    print("Connecting to Duckdb....")
    con = duckdb.connect('medallion_pipeline.db')

    con.execute("""
            CREATE TABLE IF NOT EXISTS bronze_raw_api_data (
                ingestion_timestamp TIMESTAMP,
                raw_json JSON
                )
                """)
    insert_query = """
        INSERT INTO bronze_raw_api_data(ingestion_timestamp, raw_json)
        VALUES(?,?)
    """

    con.execute(insert_query, (datetime.now(), json.dumps(data)))

    print("Sucess raw json data loaded into table")
    con.close()

if __name__ == "__main__":
    main()
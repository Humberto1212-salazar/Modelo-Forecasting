from pathlib import Path
from airflow.providers.postgres.hooks.postgres import PostgresHook
import pandas as pd
import yaml
import logging


class Read:

    def __init__(self, postgres_conn_id="postgres_pipeline"):

        self.postgres_hook = PostgresHook(
            postgres_conn_id=postgres_conn_id
        )

        ruta = Path("/opt/airflow/configure.yaml")
        with open(ruta, "r") as f:
            self.confi = yaml.safe_load(f)
        
        logging.info("YAML completado")

    def read_sql(self):

        try:
            engine = self.postgres_hook.get_sqlalchemy_engine()
            tablas = self.confi["tablas"]
            ruta_data = Path(__file__).resolve().parent.parent / "data" / "processed"
            ruta_data.mkdir(parents=True, exist_ok=True)

            for num, chunk in enumerate(
                pd.read_sql_query(
                    f"SELECT * FROM {tablas['train']} ORDER BY date",
                    engine,
                    chunksize=1_000_000
                )
            ):
                chunk.to_parquet(
                    ruta_data/f"train{num}.parquet",
                    index=False
                )

            engine.dispose()
            logging.info("Read Completado")

        except Exception as e:
            logging.error(f"Error en extracción: {e}")
            raise
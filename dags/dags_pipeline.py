import sys
from pathlib import Path
ruta_src=Path(__file__).parent.parent / "src"
sys.path.insert(0,str(ruta_src))
from pipeline import Main
from read import Read
from airflow.sdk import dag, task
from airflow.providers.standard.sensors.python import PythonSensor
from datetime import datetime
import logging

@dag(
    dag_id="pipeline_read",
    start_date=datetime(2026,12,11),
    schedule="@daily",
    catchup=False,
    tags=["orderflow","bronze","silver"]
)

def pipeline_main():

    @task()
    def consultar():
        try:
            pipe_consultar=Read()
            pipe_consultar.read_sql()
            logging.info("Consulta Airflow Completado")
        except Exception as e:
            logging.error(f"Error Consulta: {e}")
            raise

    @task(
        trigger_rule="all_success"
    )
    def bronze_pipeline():
        try:
            pipe_bronze=Main()
            pipe_bronze.clean_data()
            logging.info("Bronze Airflow Completado")
        except Exception as e:
            logging.error(f"Error Bronze Airflow: {e}")
            raise

    @task(
        trigger_rule="all_success"
    )
    def features_pipeline():
        try:
            pipe_features=Main()
            pipe_features.feature_engineering()
            logging.info("Features Airflow Completado")

        except Exception as e:
            logging.error(f"Error Features Airflow: {e}")
            raise

    @task(
        trigger_rule="all_success"
    )
    def silver_pipeline():

        try:
            pipe_silver=Main()
            pipe_silver.modelos_train
            logging.info("Silver Airflow Completado")

        except Exception as e:
            logging.error(f"Error Silver Airflow: {e}")
            raise

    def archivo_existe(ruta):
        return Path(ruta).is_file()


    sensor_silver = PythonSensor(
        task_id="sensor_silver",
        python_callable=archivo_existe,
        op_kwargs={
        "ruta": "/opt/airflow/data/processed/semanal_features.parquet"
        },
        poke_interval=30,
        timeout=600,
        mode="reschedule"
    )

    sensor_silver2 = PythonSensor(
        task_id="sensor_silver2",
        python_callable=archivo_existe,
        op_kwargs={
        "ruta": "/opt/airflow/data/processed/semanal2.parquet"
        },
        poke_interval=30,
        timeout=600,
        mode="reschedule"
    )

    consultar_task = consultar()
    bronze_task = bronze_pipeline()
    features_task = features_pipeline()
    silver_task = silver_pipeline()

    consultar_task >> bronze_task >> features_task

    features_task >> [sensor_silver, sensor_silver2]

    [sensor_silver, sensor_silver2] >> silver_task


pipeline_main()
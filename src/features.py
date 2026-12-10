import pandas as pd 
import numpy as np
from pathlib import Path
import yaml
import logging


class features:
    def __init__(self,semanal,semanal2):
        self.semanal=semanal
        self.semanal2=semanal2

    def create_features(self):
        try:
            self.semanal["shift_1"]=self.semanal["log_sales"].shift(1)
            self.semanal["shift_2"]=self.semanal["log_sales"].shift(2)
            self.semanal["shift_3"]=self.semanal["log_sales"].shift(3)
            self.semanal["rolling_mean_2"]=self.semanal["log_sales"].shift(2).rolling(2).mean()    
            self.semanal["rolling_mean_3"]=self.semanal["log_sales"].shift(3).rolling(3).mean()
            self.semanal["shift_1_diff"]=self.semanal["diff_sales"].shift(1)
            self.semanal["shift_2_diff"]=self.semanal["diff_sales"].shift(2)
            self.semanal["shift_3_diff"]=self.semanal["diff_sales"].shift(3)
            self.semanal["month"]=self.semanal.index.month
            self.semanal["dayofweek"]=self.semanal.index.dayofweek
            logging.info("Features Completado")
            return self.semanal

        except Exception as e:
            logging.error(f"Error Features: {e}")
    
    def guardar_silver(self):
        try:
            ruta = Path("../data/processed")
            ruta.mkdir(parents=True, exist_ok=True)

            self.semanal.to_parquet(ruta / "semanal.parquet", index=True)
            self.semanal2.to_parquet(ruta / "semanal2.parquet", index=True)
            logging.info("Guardar Silver Completado")
        except Exception as e:
            logging.error(f"Error Guardar Silver: {e}")
import yaml
import logging
import pandas as pd
import numpy as np
from pathlib import Path
from pandas.api.types import is_string_dtype,is_float_dtype,is_integer_dtype

class limpieza:
    def __init__(self):
        self.df=None
        try: 
            configure=Path("/opt/airflow/configure.yaml")
            with open(configure,"r") as f:
                self.config=yaml.safe_load(f)
                logging.info("Configuracion cargada correctamente")
            self.target=self.config["target"]

        except Exception as e:
            logging.error(f"Error al cargar la configuracion: {e}")
            raise

    def create_dataframe(self):
        try:
            dataframe=[]
            BASE_DIR = Path(__file__).resolve().parent.parent
            for rutas in range(0, 4):
                ruta = BASE_DIR / "data" / "bronze" / f"train{rutas}.parquet"
                parque = pd.read_parquet(ruta)
                dataframe.append(parque)

            self.df = pd.concat(dataframe, ignore_index=True)
            logging.info("Create_data Completado")

        except Exception as e:
            logging.error(f"Error create_data: {e}")
            raise

    def memoria(self):
        try:
            self.df["date"]=pd.to_datetime(self.df["date"])
            for col in self.df.columns:
                if is_string_dtype(self.df[col]):
                    self.df[col]=self.df[col].astype("category")
            
                elif is_float_dtype(self.df[col]):
                    self.df[col]=pd.to_numeric(self.df[col],downcast="float")
            
                elif is_integer_dtype(self.df[col]):
                        self.df[col]=pd.to_numeric(self.df[col],downcast="integer")
            logging.info("Memoria Completado")

        except Exception as e:
            logging.error(f"Error Memoria: {e}")
            raise

    def rellenado_null(self):
        try:
            for col,i in self.df.isnull().sum().items():
                if 0<i<20:
                    if is_integer_dtype(self.df[col]) or is_float_dtype(self.df[col]):
                        self.df[col]=self.df[col].fillna(self.df[col].median())

                elif i>=20:
                    logging.warning(f"WARNING LIMPIEZA NULL: {col}")

                    raise ValueError(f"Demasiados valores nulos en {col}")
                    
            return self.df

        except Exception as e:
            logging.error(f"Error Rellenado null: {e}")
            raise

    def create_semanal(self):
        try:
            self.df.drop(columns=["id", "store_nbr"], inplace=True)
            self.df.set_index("date", inplace=True)
            semanal = self.df.select_dtypes(include="number").resample("W").sum()
            semanal["log_sales"] = np.log1p(semanal[self.target])

            semanal2 = semanal.copy()

            ruta = Path("/opt/airflow/data/processed")
            ruta.mkdir(parents=True, exist_ok=True)

            semanal.to_parquet(ruta / "semanal.parquet", index=True)
            semanal2.to_parquet(ruta / "semanal2.parquet", index=True)

            self.df = semanal

            logging.info("Create_semanal completado y archivos guardados")

            return semanal2, semanal
        except Exception as e:
            logging.error(f"ERROR Create_semanal: {e}")
            raise
import sys
from pathlib import Path

ruta_src = Path(__file__).resolve().parent.parent / "src"
sys.path.insert(0, str(ruta_src))
import pytest
import pandas as pd
import numpy as np
from limpieza import limpieza

BASE_DIR = Path(__file__).resolve().parent.parent


@pytest.mark.limpieza()
class Test_clean():

    def test_limpieza_create(self):
        dataframe=[]
        for rutas in range(0, 4):
            ruta = BASE_DIR / "data" / "bronze" / f"train{rutas}.parquet"
            parque = pd.read_parquet(ruta)
            dataframe.append(parque)
            esperado=pd.concat(dataframe,ignore_index=True)
            return dataframe
        resultado = limpieza()
        obtenido = resultado.create_dataframe()

        pd.testing.assert_frame_equal(obtenido, esperado)

    def test_memoria(self,dataframe_create_limpieza):
        resultado=limpieza()
        resultado.df=dataframe_create_limpieza
        resultado.memoria()
        assert resultado.df["family"].dtype == "category"
    
    def test_valores_nulos(self,dataframe_create_limpieza):
        resultado=limpieza()
        resultado.df=dataframe_create_limpieza
        resultado.rellenado_null()
        assert resultado.df.isnull().sum().sum() == 0

    def test_create_semanal(self, dataframe_features):
        resultado = limpieza()
        resultado.df = dataframe_features

        resultado.create_semanal()

        assert "store_nbr" not in resultado.df.columns
        assert "log_sales" in resultado.df.columns

        assert resultado.df.index.name == "date"
        assert isinstance(resultado.df.index, pd.DatetimeIndex)

        assert len(resultado.df) == 2
        assert resultado.df["sales"].tolist() == [1140, 710]

        pd.testing.assert_series_equal(
            resultado.df["log_sales"],
            np.log1p(resultado.df["sales"]).rename("log_sales"))
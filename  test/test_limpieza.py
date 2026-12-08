import sys
sys.path.insert(0,"../src")
sys.path.insert(0,"./conftest.py")
import pytest
import pandas as pd
import numpy as np
from limpieza import limpieza
from pandas.api.types import is_string_dtype,is_float_dtype,is_integer_dtype

@pytest.mark.limpieza()
class test_clean():

    def test_limpieza_create(self):
        dataframe=[]
        for rutas in range(0, 4):
            ruta = f"../data/bronze/train{rutas}.parquet"
            parque = pd.read_parquet(ruta)
            dataframe.append(parque)
        esperado=pd.concat(dataframe,ignore_index=True)
        resultado = limpieza()
        obtenido = resultado.create_dataframe(dataframe)

        pd.testing.assert_frame_equal(obtenido, esperado)

    def test_memoria(self,dataframe_create_limpieza):
        df=dataframe_create_limpieza()
        resultado=limpieza(df)
        resultado.memoria()
        obtenido=resultado.df
        
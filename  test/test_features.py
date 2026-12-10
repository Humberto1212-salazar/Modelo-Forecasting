import sys
from pathlib import Path

ruta_src = Path(__file__).resolve().parent.parent / "src"
sys.path.insert(0, str(ruta_src))
from features import features
import pandas as pd
import numpy as np
import pytest

@pytest.mark.features()
class Test_Features:

    def test_create_clumns(self, dataframe_features):
        dataframe_features["log_sales"] = np.log1p(dataframe_features["sales"])
        semanal = dataframe_features.copy()
        semanal2 = dataframe_features.copy()
        resultado = features(semanal, semanal2)
        resultado.create_features()

        assert "shift_1" in resultado.semanal.columns
        pd.testing.assert_series_equal(
            resultado.semanal["shift_1"],
            resultado.semanal["log_sales"].shift(1).rename("shift_1")
        )

    def test_guardar(self,dataframe_features):
        semanal=dataframe_features.copy()
        semanal2=dataframe_features.copy()
        resultado=features(semanal,semanal2)
        resultado.guardar_silver()
        assert Path("../data/processed/semanal.parquet").exists()
        assert Path("../data/processed/semanal2.parquet").exists()

import sys
sys.path.insert(0,"../src")
sys.path.insert(0,"./conftest.py")
import pandas as pd
import numpy as np
import pytest
from modelos import modelos
from sklearn.ensemble import RandomForestRegressor
from xgboost import XGBRegressor
from sklearn.tree import DecisionTreeRegressor

@pytest.mark.modelos()
class Test_model:

    def test_read(self):
        semanal=pd.read_parquet("../data/processed/semanal.parquet")
        semanal2=pd.read_parquet("../data/processed/semanal2.parquet")
        assert isinstance(semanal,pd.DataFrame)
        assert isinstance(semanal2,pd.DataFrame)

    def test_random(self):
        resultado=modelos()
        obtener=resultado.model_random()
        assert isinstance(obtener,RandomForestRegressor)

    def test_xboost(self):
        resultado=modelos()
        obtener=resultado.model_xboost()
        assert isinstance(obtener,XGBRegressor)

    def test_tree(self):
        resultado=modelos()
        obtener=resultado.model_tree()
        assert isinstance(obtener,DecisionTreeRegressor)

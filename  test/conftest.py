import pytest
import pandas as pd
import numpy as np

## LIMPIEZA ##

@pytest.fixture()
def dataframe_limpieza():
    return pd.DataFrame({
    "store_type": ["A", "B", np.nan, "A", "C", "B"],
    "product": ["Oil", "Milk", "Bread", np.nan, "Oil", "Milk"],
    "sales": [100, 200, 150, np.nan, 300, 250],
    "oil_price": [2.5, 2.7, np.nan, 2.8, 3.0, 2.9]
    })

@pytest.fixture()
def dataframe_limpieza2():
    return pd.DataFrame({
        "store_type": ["C", "A", np.nan, "B", "C", "A"],
        "product": ["Bread", "Oil", "Milk", "Bread", np.nan, "Oil"],
        "sales": [400, 350, 280, np.nan, 500, 450],
        "oil_price": [3.1, 2.6, 2.8, 3.2, np.nan, 2.7]
    })

@pytest.fixture()
def dataframe_create_limpieza():
    return pd.DataFrame({
        "id": [1, 2, 3],
        "store_nbr": [1, 2, 3],
        "date": ["2024-01-01", "2024-01-02", "2024-01-03"],
        "sales": [100.5, 200.5, 300.5],
        "family": ["Oil", "Milk", "Bread"]
    })

## FEATURES ## 

@pytest.fixture()
def dataframe_features():
    return pd.DataFrame({
    "id": range(1, 11),
    "store_nbr": range(1, 11),
    "date": pd.date_range("2024-01-01", periods=10),
    "sales": [120, 150, 135, 160, 180, 175, 220, 240, 210, 260],
    "store": ["A", "B"] * 5
})
import sys 
sys.path.insert(0,"./src")
import logging
from limpieza import limpieza
from features import features
from modelos import modelos
from pathlib import Path

logging.basicConfig(
    level=logging.INFO,
    format="%(asctime)s - %(levelname)s - %(message)s"
)

class Main:
    def __init__(self):
        self.df=None

    def clean_data(self):
        try:
            limpieza_obj=limpieza(self.df)
            limpieza_obj.create_dataframe()
            limpieza_obj.memoria()
            limpieza_obj.rellenado_null()
            self.df=limpieza_obj.df
            logging.info("Clean_data Completado")

        except Exception as e:
            logging.error(f"Error clean_data: {e}")
            raise

    def feature_engineering(self):
        try:
            features_obj=features(self.df)
            features_obj.feature_engineering()
            self.df=features_obj.df
            logging.info("Feature_engineering Completado")

        except Exception as e:
            logging.error(f"Error feature_engineering: {e}")
            raise

    def modelos_train(self):
        try:
            model=modelos(self.df)
            model.read_semanal()
            model.model_random()
            model.model_xboost()
            model.model_tree()
            model.model_entrenamineto()
            model.model_sarimax()
            model.validacion_modelos()
            logging.info("Modelos_train Completado")

        except Exception as e:
            logging.error("Error Modelos_train Completado")
            raise


def run():
    pipe=Main()
    pipe.clean_data()
    pipe.feature_engineering()
    pipe.modelos_train()


if __name__ == "__main__":
     run()
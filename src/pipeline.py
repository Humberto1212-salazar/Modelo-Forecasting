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
        self.semanal = None
        self.semanal2 = None

    def clean_data(self):
        try:
            limpieza_obj=limpieza()
            limpieza_obj.create_dataframe()
            limpieza_obj.memoria()
            limpieza_obj.rellenado_null()
            self.df=limpieza_obj.df
            self.semanal2, self.semanal = limpieza_obj.create_semanal()
            logging.info("Clean_data Completado")

        except Exception as e:
            logging.error(f"Error clean_data: {e}")
            raise

    def feature_engineering(self):
        try:
            features_obj=features()
            features_obj.create_features()
            features_obj.guardar_silver()
            logging.info("Feature_engineering Completado")

        except Exception as e:
            logging.error(f"Error feature_engineering: {e}")
            raise

    def modelos_train(self):
        try:
            model=modelos(self.semanal,self.semanal2)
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
import pandas as pd
import numpy as np
from sklearn.metrics import mean_absolute_error,mean_absolute_percentage_error,mean_squared_error
from sklearn.ensemble import RandomForestRegressor
from xgboost import XGBRegressor
from sklearn.tree import DecisionTreeRegressor
from statsmodels.tsa.statespace.sarimax import SARIMAX
import logging
import joblib

class modelos:
    def __init__(self):
        self.semanal=None
        self.semanal2=None        

    def read_semanal(self):
        try:
            self.semanal=pd.read_parquet("../data/processed/semanal_features.parquet")
            self.semanal2=pd.read_parquet("../data/processed/semanal2.parquet")
            logging.info("Read_semanal Completado")
            return self.semanal,self.semanal2

        except Exception as e:
            logging.error(f"Error read_semanal: {e}")

    def model_random(self):
        try:
            return RandomForestRegressor(
            n_estimators=200,
            min_samples_split=2,
            min_samples_leaf=1,
            max_features="log2",
            max_depth=20,
            random_state=42
            )

        except Exception as e:
            logging.error(f"Error model_random: {e}")
            raise
        
    def model_xboost(self):
        try:
            return XGBRegressor(
            subsample=0.7,
            reg_lambda=10,
            n_estimators=200,
            max_depth=2,
            learning_rate=0.05,
            colsample_bytree=0.8,
            random_state=42
            )

        except Exception as e:
            logging.error(f"Error model_xboost: {e}")
            raise

    def model_tree(self):
        try:
            return DecisionTreeRegressor(
            min_samples_split=2,
            min_samples_leaf=2,
            max_features="sqrt",
            max_depth=5,
            random_state=42
            )

        except Exception as e:
            logging.error(f"Error model_tree: {e}")
            raise

    def model_entrenamineto(self):
        try:
            features=[ "shift_1",'shift_2', 'shift_3',
            "rolling_mean_2", 'rolling_mean_3', 'shift_1_diff',
            'shift_2_diff', 'shift_3_diff', 'month', 'dayofweek']
            model=[]
            model.append(("random",self.model_random()))
            model.append(("xboost",self.model_xboost()))
            model.append(("tree",self.model_tree()))
            names=[]
            for name,modelo in model:
                resultados=[]
                windows=4
                start = int(len(self.semanal) * 0.8)
                for i in range(start,len(self.semanal)-windows+1):
                    train=self.semanal.iloc[:i]
                    test=self.semanal.iloc[i:i+windows]
                    Xtrain=train[features]
                    ytrain=train["log_sales"]
                    Xtest=test[features]
                    ytest=test["log_sales"]
                    modelo.fit(Xtrain,ytrain)
                    ypred=np.expm1(modelo.predict(Xtest))
                    ytest=np.expm1(ytest)
                
                    names.append(name)
                    resultados.append({
                        "name": name,
                        "MAE":mean_absolute_error(ytest,ypred),
                        "MAPE":mean_absolute_percentage_error(ytest,ypred),
                        "RMSE":np.sqrt(mean_squared_error(ytest,ypred)),
                        "MSE":mean_squared_error(ytest,ypred)
                    })
            df_resultados=pd.DataFrame(resultados)
            df_resultados.to_csv(f"../data/processed/resultados_modelos.csv",index=False)
            logging.info("Model_entrenamiento Completado")
                
        except Exception as e:
            logging.error(f"Error model_entrenamiento: {e}")
            raise
    
    def model_sarimax(self):
        try:
            resultado_sarimax=[]
            windows=4
            start = int(len(self.semanal2) * 0.8)
            for i in range(start,len(self.semanal2)-windows+1):
                train=self.semanal2.iloc[:i]
                test=self.semanal2.iloc[i:i+windows]
                modelo_sarimax=SARIMAX(train["log_sales"],order=(1,1,1),seasonal_order=(1,0,0,52))
                resultado=modelo_sarimax.fit(disp=False)
                forencast=resultado.forecast(steps=windows)
                real=np.expm1(test["log_sales"].values)
                pred=np.expm1(forencast)
                resultado_sarimax.append({
                "MAE":mean_absolute_error(real,pred),
                "MSE":mean_squared_error(real,pred),
                "RMSE":np.sqrt(mean_squared_error(real,pred)),
                "MAPE":mean_absolute_percentage_error(real,pred)
                })
            df_resultados_sarimax=pd.DataFrame(resultado_sarimax)
            df_resultados_sarimax.to_csv(f"../data/processed/resultados_sarimax.csv",index=False)
            logging.info("Model_sarimax Completado")

        except Exception as e:
            logging.error(f"Error model_sarimax: {e}")
            raise
        
    def validacion_modelos(self):
        try:
            comparacion = self.df_resultados.groupby("name").mean(numeric_only=True)

            mejor_modelo = comparacion["mae"].idxmin()
            mejor_mae = comparacion["mae"].min()

            mae_sarimax = self.df_resultados_sarimax["mae"].mean()

            if mejor_mae < mae_sarimax:
                logging.info(f"El modelo {mejor_modelo} es mejor que SARIMAX")
                final_model = modelos[mejor_modelo]
                return joblib.dump(final_model, f"../modelo/{mejor_modelo}_modelo.pkl")
            
            else:
                logging.info("SARIMAX tiene menor MAE")
                self.semanal2=self.semanal2[self.semanal2.index<"2017-08-20"]
                final_sarimax=SARIMAX(self.semanal2["log_sales"], order=(1, 1, 1), seasonal_order=(1, 0, 0, 52)).fit(disp=False)
                return joblib.dump(final_sarimax, "../modelo/sarimax_modelo.pkl")
        
        except Exception as e:
            logging.error(f"Error validacion_modelos: {e}")
            raise
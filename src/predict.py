import joblib
import pandas as pd

from src.config import MODEL_PATH
from src.feature_engineering import add_features


def load_model():
    return joblib.load(MODEL_PATH)


def assign_risk_category(approval_probability: float) -> str:
    if approval_probability >= 0.75:
        return "Low Risk"
    elif approval_probability >= 0.50:
        return "Medium Risk"
    return "High Risk"


def predict_loan(input_data: dict) -> dict:
    model = load_model()

    input_df = pd.DataFrame([input_data])
    input_df = add_features(input_df)

    prediction = int(model.predict(input_df)[0])
    approval_probability = float(model.predict_proba(input_df)[0, 1])

    return {
        "prediction": "Approved" if prediction == 1 else "Rejected",
        "prediction_label": prediction,
        "approval_probability": round(approval_probability, 4),
        "risk_category": assign_risk_category(approval_probability)
    }

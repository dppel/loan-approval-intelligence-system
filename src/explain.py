import joblib
import pandas as pd
import shap

from src.config import MODEL_PATH
from src.feature_engineering import add_features


def load_model():
    return joblib.load(MODEL_PATH)


def get_feature_names(preprocessor):
    numeric_features = preprocessor.transformers_[0][2]

    encoder = preprocessor.named_transformers_["cat"].named_steps["encoder"]
    categorical_input_features = preprocessor.transformers_[1][2]
    categorical_features = encoder.get_feature_names_out(categorical_input_features).tolist()

    return list(numeric_features) + categorical_features


def explain_prediction(input_data: dict, top_n: int = 10) -> dict:
    pipeline = load_model()

    input_df = pd.DataFrame([input_data])
    input_df = add_features(input_df)

    preprocessor = pipeline.named_steps["preprocessor"]
    model = pipeline.named_steps["model"]

    transformed_input = preprocessor.transform(input_df)

    if hasattr(transformed_input, "toarray"):
        transformed_input = transformed_input.toarray()

    feature_names = get_feature_names(preprocessor)

    transformed_df = pd.DataFrame(
        transformed_input,
        columns=feature_names
    )

    explainer = shap.TreeExplainer(model)
    shap_values = explainer.shap_values(transformed_df)

    if isinstance(shap_values, list):
        shap_values = shap_values[1]

    sample_values = shap_values[0]

    explanation = pd.DataFrame({
        "feature": feature_names,
        "shap_value": sample_values,
        "feature_value": transformed_df.iloc[0].values
    })

    explanation["impact"] = explanation["shap_value"].apply(
        lambda value: "Pushes toward approval" if value > 0 else "Pushes toward rejection"
    )

    explanation = explanation.reindex(
        explanation["shap_value"].abs().sort_values(ascending=False).index
    )

    return {
        "top_reasons": explanation.head(top_n).to_dict(orient="records"),
        "base_value": float(explainer.expected_value),
    }

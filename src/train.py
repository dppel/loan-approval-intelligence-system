import joblib
from sklearn.model_selection import train_test_split
from sklearn.pipeline import Pipeline
from xgboost import XGBClassifier

from src.config import DATA_PATH, MODEL_DIR, MODEL_PATH, RANDOM_STATE, TARGET_COLUMN, TEST_SIZE
from src.data_loader import load_data
from src.feature_engineering import add_features
from src.preprocessing import build_preprocessor
from src.evaluate import evaluate_model


def train_model():
    data = load_data(DATA_PATH)

    if "Loan_ID" in data.columns:
        data = data.drop(columns=["Loan_ID"])

    data = add_features(data)

    y = data[TARGET_COLUMN].map({"Y": 1, "N": 0})
    X = data.drop(columns=[TARGET_COLUMN])

    X_train, X_test, y_train, y_test = train_test_split(
        X,
        y,
        test_size=TEST_SIZE,
        random_state=RANDOM_STATE,
        stratify=y
    )

    preprocessor = build_preprocessor(X_train)

    model = XGBClassifier(
        n_estimators=200,
        max_depth=4,
        learning_rate=0.05,
        subsample=0.8,
        colsample_bytree=0.8,
        objective="binary:logistic",
        eval_metric="logloss",
        random_state=RANDOM_STATE
    )

    pipeline = Pipeline(steps=[
        ("preprocessor", preprocessor),
        ("model", model)
    ])

    pipeline.fit(X_train, y_train)

    y_pred = pipeline.predict(X_test)
    y_prob = pipeline.predict_proba(X_test)[:, 1]

    metrics = evaluate_model(y_test, y_pred, y_prob)

    MODEL_DIR.mkdir(parents=True, exist_ok=True)
    joblib.dump(pipeline, MODEL_PATH)

    return metrics


if __name__ == "__main__":
    metrics = train_model()
    print("Training completed.")
    print(metrics)

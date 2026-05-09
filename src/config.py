from pathlib import Path

BASE_DIR = Path(__file__).resolve().parent.parent

DATA_PATH = BASE_DIR / "data" / "train_u6lujuX_CVtuZ9i.csv"
MODEL_DIR = BASE_DIR / "models"
MODEL_PATH = MODEL_DIR / "loan_xgb_model.joblib"

TARGET_COLUMN = "Loan_Status"
RANDOM_STATE = 42
TEST_SIZE = 0.2

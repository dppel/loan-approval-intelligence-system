# Demo Script

Use this flow for interviews, portfolio walkthroughs, or GitHub videos.

## 1. Problem

Banks need loan approval decisions that are fast, consistent, and explainable.
This project predicts whether a loan should be approved and explains the
decision using SHAP.

## 2. Architecture

Show:

- Flutter frontend
- FastAPI backend
- trained XGBoost model
- SHAP explainability layer
- Docker deployment setup

## 3. Live Demo Flow

1. Start backend:

   ```bash
   uvicorn app.main:app --reload
   ```

2. Open API docs:

   ```text
   http://127.0.0.1:8000/docs
   ```

3. Start Flutter:

   ```bash
   cd flutter_app
   flutter run
   ```

4. Enter sample application data.
5. Run prediction.
6. Show approval probability and risk category.
7. Run SHAP explanation.
8. Run what-if analysis by changing income, loan amount, or credit history.

## 4. Technical Talking Points

- Logistic Regression was used as a baseline.
- XGBoost is the final model.
- Joblib stores the trained pipeline.
- FastAPI separates routes, schemas, and services.
- Flutter separates screens, widgets, models, services, and utilities.
- SHAP provides local explanation for each decision.
- Docker prepares the backend for deployment.

## 5. Future Roadmap

- authentication
- database persistence
- admin dashboard
- model monitoring
- CI/CD
- cloud deployment


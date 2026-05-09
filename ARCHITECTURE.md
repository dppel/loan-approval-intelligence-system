# Architecture

## High-Level Design

```text
User
 |
 v
Flutter Frontend
 |
 | HTTP JSON
 v
FastAPI Backend
 |
 | validates request with Pydantic
 v
Prediction Service
 |
 | loads trained joblib pipeline
 v
Feature Engineering + Preprocessing + XGBoost
 |
 | optional SHAP explanation
 v
JSON Response
```

## Backend Layers

```text
app/
|-- main.py              # FastAPI app factory and middleware
|-- routes/              # API route definitions
|-- schemas/             # Pydantic request/response contracts
`-- services/            # Application business logic

src/
|-- data_loader.py
|-- feature_engineering.py
|-- preprocessing.py
|-- train.py
|-- predict.py
|-- explain.py
`-- evaluate.py
```

Why this split matters:

- routes stay thin
- schemas protect API inputs
- services coordinate use cases
- ML code remains reusable outside FastAPI

## Frontend Layers

```text
flutter_app/lib/
|-- models/              # Typed response/request models
|-- screens/             # Page-level UI
|-- services/            # API calls
|-- utils/               # Constants and validators
`-- widgets/             # Reusable UI components
```

Why this split matters:

- UI does not own API parsing
- API service can be tested or replaced
- widgets remain reusable
- model changes are isolated

## Main Data Flow

1. User fills the loan application form.
2. Flutter builds a `LoanApplication`.
3. `LoanApiService` sends JSON to FastAPI.
4. FastAPI validates input using Pydantic.
5. Service layer calls the ML prediction or explanation module.
6. The joblib pipeline applies feature engineering and prediction.
7. Backend returns JSON.
8. Flutter renders decision, confidence, risk, and SHAP reasons.

## Deployment Shape

```text
Flutter Web / Desktop / Mobile
        |
        v
Dockerized FastAPI Backend
        |
        v
Saved Model Artifact
```


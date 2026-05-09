# Loan Approval Intelligence System

Production-style AI fintech application that predicts loan approval decisions
and explains each result with SHAP-based feature contributions.

## Project Summary

This project simulates a banking loan approval assistant. A user enters loan
application details in a Flutter frontend. The frontend calls a FastAPI backend,
which serves a trained machine learning pipeline and returns:

- approval decision
- approval probability
- risk category
- SHAP explanation
- what-if simulation results

## Tech Stack

Frontend:

- Flutter
- Dart
- Material Design
- HTTP REST integration

Backend:

- Python
- FastAPI
- Pydantic
- Uvicorn
- Joblib

Machine Learning:

- pandas
- scikit-learn
- XGBoost
- SHAP

Deployment and QA:

- Docker
- Docker Compose
- pytest
- Flutter analyze/test

## Features

- Loan approval prediction
- Low / Medium / High risk categorization
- SHAP explainability for individual decisions
- What-if analysis for income, loan amount, and credit history
- Modular FastAPI backend
- Structured Flutter frontend
- Automated backend and frontend validation

## Architecture

```text
Flutter App
    |
    | REST API
    v
FastAPI Backend
    |
    | joblib model pipeline
    v
Preprocessing + XGBoost Model
    |
    | SHAP
    v
Explainable Decision Output
```

## Project Structure

```text
loan-approval-ml/
|-- app/                 # FastAPI application
|-- data/                # Dataset
|-- flutter_app/         # Flutter frontend
|-- models/              # Saved model artifacts
|-- src/                 # ML pipeline modules
|-- tests/               # Backend tests
|-- Dockerfile
|-- docker-compose.yml
|-- requirements.txt
|-- TESTING.md
|-- DEPLOYMENT.md
`-- README.md
```

## Run Backend Locally

```bash
cd C:\Users\dppel\Desktop\loan-approval-ml
.\venv\Scripts\activate
uvicorn app.main:app --reload
```

Open:

```text
http://127.0.0.1:8000/docs
```

## Run Flutter App

```bash
cd C:\Users\dppel\Desktop\loan-approval-ml\flutter_app
flutter pub get
flutter run
```

## Run Tests

Backend:

```bash
python -m pytest
```

Flutter:

```bash
cd flutter_app
flutter analyze
flutter test
```

## Docker

Start Docker Desktop, then run:

```bash
docker compose up --build
```

Backend docs:

```text
http://127.0.0.1:8000/docs
```

## API Endpoints

- `GET /`
- `POST /predict`
- `POST /explain`
- `POST /what-if`

## Portfolio Highlights

This project demonstrates:

- end-to-end ML product development
- model serving with FastAPI
- explainable AI with SHAP
- Flutter frontend integration
- clean architecture and modular code
- deployment preparation with Docker
- automated validation

## Future Improvements

- user authentication
- database logging for loan applications
- admin dashboard
- CI/CD pipeline
- cloud deployment
- model monitoring


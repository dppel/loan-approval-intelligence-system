# Deployment Guide

This phase prepares the Loan Approval Intelligence System for production-style
deployment.

## Backend Deployment With Docker

From the project root:

```bash
cd C:\Users\dppel\Desktop\loan-approval-ml
docker build -t loan-approval-backend .
docker run --rm -p 8000:8000 loan-approval-backend
```

Open:

```text
http://127.0.0.1:8000/docs
```

## Backend Deployment With Docker Compose

```bash
docker compose up --build
```

Stop:

```bash
docker compose down
```

## Environment Variables

Copy `.env.example` when you need custom deployment settings:

```text
APP_ENV=production
CORS_ALLOW_ORIGINS=http://localhost,http://127.0.0.1
```

For a hosted Flutter web app, add the deployed frontend URL to
`CORS_ALLOW_ORIGINS`.

## Flutter Web Build

From the Flutter app folder:

```bash
cd C:\Users\dppel\Desktop\loan-approval-ml\flutter_app
flutter build web
```

The web build output is created under:

```text
flutter_app/build/web
```

Host that folder on a static hosting provider.

## API URL Per Target

For Windows desktop or Flutter web running locally:

```dart
static const String apiBaseUrl = 'http://127.0.0.1:8000';
```

For Android emulator:

```dart
static const String apiBaseUrl = 'http://10.0.2.2:8000';
```

For production:

```dart
static const String apiBaseUrl = 'https://your-backend-domain.com';
```

## Production Checklist

- Train the model and confirm `models/loan_xgb_model.joblib` exists.
- Run `python -m pytest`.
- Run `flutter analyze`.
- Run `flutter test`.
- Build and run the Docker backend.
- Confirm `/predict`, `/explain`, and `/what-if` from `/docs`.
- Update Flutter API URL for the deployment target.
- Add the frontend origin to `CORS_ALLOW_ORIGINS`.

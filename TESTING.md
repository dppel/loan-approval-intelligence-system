# Testing Workflow

Run these checks before demos, commits, or deployment.

## Backend

From the project root:

```bash
cd C:\Users\dppel\Desktop\loan-approval-ml
.\venv\Scripts\activate
python -m pytest
```

The backend tests validate:

- health check
- `/predict`
- `/explain`
- `/what-if`
- invalid input validation

## Flutter

From the Flutter app folder:

```bash
cd C:\Users\dppel\Desktop\loan-approval-ml\flutter_app
flutter analyze
flutter test
```

The Flutter checks validate:

- static analysis
- application shell rendering
- main dashboard actions are visible

## Manual Integration Check

Start the backend:

```bash
uvicorn app.main:app --reload
```

Start the Flutter app:

```bash
cd flutter_app
flutter run
```

Then test:

1. Predict
2. Explain
3. Run What-if

If Flutter cannot connect to the API, confirm:

```text
http://127.0.0.1:8000/docs
```

For Android emulator, use:

```text
http://10.0.2.2:8000
```

# Flutter Frontend

Flutter client for the Loan Approval Intelligence System.

## Structure

```text
lib/
|-- models/
|-- screens/
|-- services/
|-- utils/
|-- widgets/
`-- main.dart
```

## Run

Start the FastAPI backend first from the project root:

```bash
uvicorn app.main:app --reload
```

Then run the Flutter app:

```bash
cd flutter_app
flutter pub get
flutter run
```

The frontend calls:

```text
http://127.0.0.1:8000
```

Update `lib/utils/app_constants.dart` if the backend runs on another host.

For Android emulator testing, change the API URL to:

```text
http://10.0.2.2:8000
```

## Integration Check

Use this order:

1. Start FastAPI.
2. Open `http://127.0.0.1:8000/docs` and confirm the API is alive.
3. Start Flutter.
4. Run Predict, Explain, and What-if from the app.

## Features

- Loan approval prediction
- Confidence and risk category
- SHAP explanation list
- What-if analysis for income, loan amount, and credit history

# FastAPI Backend

This backend exposes the ML model through REST endpoints used by the Flutter
client.

## Run

```bash
python -m pip install -r requirements.txt
uvicorn app.main:app --reload
```

Docker:

```bash
docker compose up --build
```

The API documentation is available at:

```text
http://127.0.0.1:8000/docs
```

## Flutter Integration

The Flutter client expects the backend at:

```text
http://127.0.0.1:8000
```

Local CORS origins are enabled in `app/main.py` for Flutter web and local
development tools.

If you run the Flutter app on an Android emulator, use `10.0.2.2` in the
Flutter API base URL instead of `127.0.0.1`.

## Endpoints

- `GET /` health check
- `POST /predict` loan approval prediction
- `POST /explain` prediction plus SHAP feature contributions
- `POST /what-if` original vs modified prediction

## Example Request

```json
{
  "Gender": "Male",
  "Married": "Yes",
  "Dependents": "1",
  "Education": "Graduate",
  "Self_Employed": "No",
  "ApplicantIncome": 5000,
  "CoapplicantIncome": 1500,
  "LoanAmount": 150,
  "Loan_Amount_Term": 360,
  "Credit_History": 1.0,
  "Property_Area": "Urban"
}
```

from fastapi.testclient import TestClient

from app.main import app


client = TestClient(app)


VALID_APPLICATION = {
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
    "Property_Area": "Urban",
}


def test_health_check():
    response = client.get("/")

    assert response.status_code == 200
    assert response.json()["status"] == "ok"


def test_predict_returns_decision_probability_and_risk():
    response = client.post("/predict", json=VALID_APPLICATION)

    assert response.status_code == 200
    body = response.json()
    assert body["prediction"] in {"Approved", "Rejected"}
    assert body["prediction_label"] in {0, 1}
    assert 0 <= body["approval_probability"] <= 1
    assert body["risk_category"] in {"Low Risk", "Medium Risk", "High Risk"}


def test_explain_returns_prediction_and_shap_reasons():
    response = client.post("/explain", json=VALID_APPLICATION)

    assert response.status_code == 200
    body = response.json()
    assert "prediction" in body
    assert "explanation" in body
    assert len(body["explanation"]["top_reasons"]) > 0

    reason = body["explanation"]["top_reasons"][0]
    assert {"feature", "shap_value", "feature_value", "impact"} <= set(reason)


def test_what_if_returns_original_and_modified_predictions():
    response = client.post(
        "/what-if",
        json={
            "application": VALID_APPLICATION,
            "changes": {
                "ApplicantIncome": 7000,
                "LoanAmount": 120,
                "Credit_History": 1.0,
            },
        },
    )

    assert response.status_code == 200
    body = response.json()
    assert "original_prediction" in body
    assert "modified_prediction" in body
    assert body["changes"]["ApplicantIncome"] == 7000
    assert body["changes"]["LoanAmount"] == 120


def test_predict_rejects_invalid_negative_loan_amount():
    invalid_application = VALID_APPLICATION.copy()
    invalid_application["LoanAmount"] = -10

    response = client.post("/predict", json=invalid_application)

    assert response.status_code == 422

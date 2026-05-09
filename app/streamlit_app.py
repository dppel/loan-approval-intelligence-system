import requests
import streamlit as st
import pandas as pd

API_URL = "http://127.0.0.1:8000"

st.set_page_config(
    page_title="Loan Approval Intelligence System",
    layout="wide"
)

st.title("Loan Approval Intelligence System")

st.sidebar.header("Loan Application")

gender = st.sidebar.selectbox("Gender", ["Male", "Female"])
married = st.sidebar.selectbox("Married", ["Yes", "No"])
dependents = st.sidebar.selectbox("Dependents", ["0", "1", "2", "3+"])
education = st.sidebar.selectbox("Education", ["Graduate", "Not Graduate"])
self_employed = st.sidebar.selectbox("Self Employed", ["No", "Yes"])
applicant_income = st.sidebar.number_input("Applicant Income", min_value=0.0, value=5000.0, step=500.0)
coapplicant_income = st.sidebar.number_input("Coapplicant Income", min_value=0.0, value=1500.0, step=500.0)
loan_amount = st.sidebar.number_input("Loan Amount", min_value=1.0, value=150.0, step=10.0)
loan_amount_term = st.sidebar.selectbox("Loan Amount Term", [360.0, 180.0, 120.0, 60.0, 480.0, 300.0, 240.0, 84.0, 36.0, 12.0])
credit_history = st.sidebar.selectbox("Credit History", [1.0, 0.0])
property_area = st.sidebar.selectbox("Property Area", ["Urban", "Semiurban", "Rural"])

application = {
    "Gender": gender,
    "Married": married,
    "Dependents": dependents,
    "Education": education,
    "Self_Employed": self_employed,
    "ApplicantIncome": applicant_income,
    "CoapplicantIncome": coapplicant_income,
    "LoanAmount": loan_amount,
    "Loan_Amount_Term": loan_amount_term,
    "Credit_History": credit_history,
    "Property_Area": property_area
}

col1, col2 = st.columns(2)

with col1:
    st.subheader("Prediction")

    if st.button("Predict Loan Approval"):
        response = requests.post(f"{API_URL}/predict", json=application)

        if response.status_code == 200:
            result = response.json()

            st.metric("Decision", result["prediction"])
            st.metric("Approval Probability", f"{result['approval_probability']:.2%}")
            st.metric("Risk Category", result["risk_category"])
        else:
            st.error(response.text)

with col2:
    st.subheader("Explainability")

    if st.button("Explain Decision"):
        response = requests.post(f"{API_URL}/explain", json=application)

        if response.status_code == 200:
            result = response.json()

            st.write("Prediction")
            st.json(result["prediction"])

            reasons = result["explanation"]["top_reasons"]
            reasons_df = pd.DataFrame(reasons)

            st.write("Top SHAP Reasons")
            st.dataframe(reasons_df, use_container_width=True)
        else:
            st.error(response.text)

st.divider()

st.subheader("What-if Analysis")

what_if_col1, what_if_col2 = st.columns(2)

with what_if_col1:
    new_income = st.number_input(
        "New Applicant Income",
        min_value=0.0,
        value=applicant_income,
        step=500.0
    )

with what_if_col2:
    new_loan_amount = st.number_input(
        "New Loan Amount",
        min_value=1.0,
        value=loan_amount,
        step=10.0
    )

if st.button("Run What-if Analysis"):
    what_if_payload = {
        "application": application,
        "changes": {
            "ApplicantIncome": new_income,
            "LoanAmount": new_loan_amount
        }
    }

    response = requests.post(f"{API_URL}/what-if", json=what_if_payload)

    if response.status_code == 200:
        result = response.json()

        original = result["original_prediction"]
        modified = result["modified_prediction"]

        left, right = st.columns(2)

        with left:
            st.write("Original Prediction")
            st.metric("Decision", original["prediction"])
            st.metric("Approval Probability", f"{original['approval_probability']:.2%}")
            st.metric("Risk Category", original["risk_category"])

        with right:
            st.write("Modified Prediction")
            st.metric("Decision", modified["prediction"])
            st.metric("Approval Probability", f"{modified['approval_probability']:.2%}")
            st.metric("Risk Category", modified["risk_category"])
    else:
        st.error(response.text)

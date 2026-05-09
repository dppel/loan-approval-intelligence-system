from app.schemas.loan_schema import LoanApplication, WhatIfRequest
from src.explain import explain_prediction
from src.predict import predict_loan


def predict_application(application: LoanApplication) -> dict:
    input_data = application.model_dump()
    return predict_loan(input_data)


def explain_application(application: LoanApplication) -> dict:
    input_data = application.model_dump()

    return {
        "prediction": predict_loan(input_data),
        "explanation": explain_prediction(input_data),
    }


def run_what_if_analysis(request: WhatIfRequest) -> dict:
    original_input = request.application.model_dump()
    changes = request.changes.model_dump(exclude_none=True)

    modified_input = original_input.copy()
    modified_input.update(changes)

    return {
        "original_input": original_input,
        "changes": changes,
        "modified_input": modified_input,
        "original_prediction": predict_loan(original_input),
        "modified_prediction": predict_loan(modified_input),
    }


from fastapi import APIRouter

from app.schemas.loan_schema import LoanApplication, WhatIfRequest
from app.services.loan_service import (
    explain_application,
    predict_application,
    run_what_if_analysis,
)

router = APIRouter(tags=["Loan Approval"])


@router.get("/")
def health_check():
    return {
        "status": "ok",
        "message": "Loan Approval Intelligence System API is running",
    }


@router.post("/predict")
def predict(application: LoanApplication):
    return predict_application(application)


@router.post("/explain")
def explain(application: LoanApplication):
    return explain_application(application)


@router.post("/what-if")
def what_if(request: WhatIfRequest):
    return run_what_if_analysis(request)


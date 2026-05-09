from typing import Optional

from pydantic import BaseModel, Field


class LoanApplication(BaseModel):
    Gender: str = Field(..., examples=["Male"])
    Married: str = Field(..., examples=["Yes"])
    Dependents: str = Field(..., examples=["1"])
    Education: str = Field(..., examples=["Graduate"])
    Self_Employed: str = Field(..., examples=["No"])
    ApplicantIncome: float = Field(..., ge=0, examples=[5000])
    CoapplicantIncome: float = Field(..., ge=0, examples=[1500])
    LoanAmount: float = Field(..., gt=0, examples=[150])
    Loan_Amount_Term: float = Field(..., gt=0, examples=[360])
    Credit_History: float = Field(..., ge=0, le=1, examples=[1.0])
    Property_Area: str = Field(..., examples=["Urban"])


class PredictionResponse(BaseModel):
    prediction: str
    prediction_label: int
    approval_probability: float
    risk_category: str


class WhatIfChanges(BaseModel):
    Gender: Optional[str] = None
    Married: Optional[str] = None
    Dependents: Optional[str] = None
    Education: Optional[str] = None
    Self_Employed: Optional[str] = None
    ApplicantIncome: Optional[float] = Field(default=None, ge=0)
    CoapplicantIncome: Optional[float] = Field(default=None, ge=0)
    LoanAmount: Optional[float] = Field(default=None, gt=0)
    Loan_Amount_Term: Optional[float] = Field(default=None, gt=0)
    Credit_History: Optional[float] = Field(default=None, ge=0, le=1)
    Property_Area: Optional[str] = None


class WhatIfRequest(BaseModel):
    application: LoanApplication
    changes: WhatIfChanges


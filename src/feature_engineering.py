import numpy as np
import pandas as pd


def add_features(data: pd.DataFrame) -> pd.DataFrame:
    data = data.copy()

    data["Total_Income"] = data["ApplicantIncome"] + data["CoapplicantIncome"]
    data["Loan_Income_Ratio"] = data["LoanAmount"] / data["Total_Income"].replace(0, np.nan)
    data["LoanAmount_log"] = np.log(data["LoanAmount"] + 1)
    data["Total_Income_log"] = np.log(data["Total_Income"] + 1)

    return data

from dataclasses import asdict, is_dataclass
from datetime import datetime
from datetime import date

def mongo_important_fields():
    return [
        "chief_complaint",
        "assessment",
        "plan",
        "urgency",
    ]

def format_scalar(value):
    if isinstance(value, datetime):
        return value.strftime("%Y-%m-%d %H:%M")
    if isinstance(value, date):
        return value.isoformat()
    if isinstance(value, bool):
        return "Yes" if value else "No"
    return str(value)

def format_label(key: str) -> str:
    """Convert snake_case DB column names to Title Case labels."""
    special = {
        "npi": "NPI",
        "id": "ID",
        "mrn": "MRN",
        "_id": "Mongo ID",
        "dob": "DOB",
        "icd10": "ICD-10",
        "icd10_codes": "ICD-10 Codes",
    }
    return " ".join(special.get(w.lower(), w.capitalize()) for w in key.split("_"))

def normalize(result):
    if is_dataclass(result) and not isinstance(result, type):
        return asdict(result)

    if isinstance(result, list):
        return [normalize(r) for r in result]

    if hasattr(result, "__dict__") and not isinstance(result, (str, int, float, bool, date, datetime)):
        try:
            return vars(result)
        except TypeError:
            return result

    return result

def validate_empty(field, value):
    if value:
        return True
    print(f"{field} cannot be empty")

def isOnlyTenDigits(field, value):
    if value.isdigit() and len(value) == 10:
        return True
    print(f"{field} has to contain exactly 10 digits")

def isOnlyDigits(field, value):
    if value.isdigit():
        return True
    print(f"{field} has to contain only numbers")
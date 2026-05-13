"""
ENPM818T_Healthcare_Team4/cli/main.py
Prints menu, takes user input, and calls service functions to display results.
Catches ValueError from services and prints user-friendly messages.
"""

from services.patient_service import PatientService
from services.provider_service import ProviderService
from services.dashboard_service import DashboardService
from services.prescription_service import PrescriptionService
from cli import helper

def main() -> None:
    patient_service = PatientService()
    provider_service = ProviderService()
    dashboard_service = DashboardService()
    prescription_service = PrescriptionService()
    
    while True:
        _print_menu()
        choice = input("Select option: ").strip()
        
        if choice == "1":
            mrn = input("\nEnter MRN: ").strip()
            if helper.validate_empty("MRN", mrn) and helper.isOnlyTenDigits("MRN", mrn):
                _call_function("Patient Record", patient_service.get_patient_by_mrn, mrn)
        elif choice == "2":
            provider_id = input("\nEnter Provider ID: ").strip()
            if helper.validate_empty("Provider ID", provider_id) and helper.isOnlyDigits("Provider ID", provider_id):
               _call_function(f"Appointments for Provider {provider_id}", provider_service.show_appointments, provider_id)
        elif choice == "3":
            _call_function("Dashboard Results", dashboard_service.main)
        elif choice == "4":
            npi = input("\nEnter NPI: ").strip()
            if helper.validate_empty("NPI", npi) and helper.isOnlyTenDigits("NPI", npi):
                _call_function("Provider Details", provider_service.get_provider_by_npi, npi)
        elif choice == "5":
            mrn = input("\nEnter MRN: ").strip()
            if helper.validate_empty("MRN", mrn) and helper.isOnlyTenDigits("MRN", mrn):
                _call_function("Patient Complete Record", patient_service.get_complete_record, mrn)
        elif choice == "6":
            mrn = input("\nEnter MRN: ").strip()
            if helper.validate_empty("MRN", mrn) and helper.isOnlyTenDigits("MRN", mrn):
                medication = input("Enter Medication: ").strip()
                if helper.validate_empty("Medication", medication):  
                    dosage = input("Enter Dosage: ").strip()
                    if helper.validate_empty("Dosage", dosage):
                        _call_function("Prescription Safety Check", prescription_service.check_safety, mrn, medication, dosage)
        elif choice == "7":
            print("Exiting...")
            break
        else:
            print("Invalid choice. Please choose an option from 1 - 7.")

def _print_menu() -> None:
    print("\n=== Healthcare Management System ===")
    print("1. Look up patient by MRN")
    print("2. Show provider appointments")
    print("3. System dashboard")
    print("4. Lookup provider by NPI")
    print("5. Complete patient record")
    print("6. Prescription safety check")
    print("7. Exit")
    print("----------------------")

def _call_function(title: str, service_func, *args) -> None:
    """Call a service function and print the results, handling ValueError exceptions."""
    try:
        result = service_func(*args)
        if not result:
            print("\nNo data found.")
            return

        if title == "Patient Complete Record":
            _print_complete_record(result, *args)
        elif title == "Prescription Safety Check":
            _print_prescription_safety(title, result, *args)
        else:
            _print_output(title, result)
    except ValueError as e:
        print(f"Error: {e}")

def _print_kv(label: str, value: str, label_width: int = 22) -> None:
    print(f"  {label:<{label_width}} {value}")
    
def _print_complete_record(data: dict, mrn: str) -> None:
    demo = data.get("demographics")
    print("\n" + "═" * 62)
    print(f"{f'COMPLETE PATIENT RECORD — MRN: {mrn}':^62}")
    print("═" * 62)

    print("\n── PostgreSQL: Demographics & Medications " + "─" * 18)
    _print_kv("Name:", f"{demo.get('first_name', '')} {demo.get('last_name', '')}".strip())
    _print_kv("DOB:", helper.format_scalar(demo.get("dob")))
    _print_kv("Gender:", demo.get("gender", "N/A"))
    _print_kv("MRN:", mrn)
    _print_kv("Insurance:", f"{demo.get('insurance_company', 'N/A')} (ID: {demo.get('insurance_id', 'N/A')})")
    
    provider_text = demo.get("provider_name") or "N/A"
    if demo.get("provider_name") and demo.get("primary_provider_npi"):
        provider_text += f" (NPI: {demo.get("primary_provider_npi")})"
    _print_kv("Primary Provider:", provider_text)

    appointments = data.get("appointments", [])
    print(f"\n  Appointments ({len(appointments)}):")
    if appointments:
        for i, p in enumerate(appointments, 1):
            slot_id = p.get("slot_id")
            appt_type = p.get("appt_type")
            appt_status = p.get("appt_status")
            print(f"    {i}. Slot {slot_id} — {appt_type} type — {appt_status}")

    prescriptions = data.get("active_prescriptions", [])
    print(f"\n  Active Medications ({len(prescriptions)}):")
    if prescriptions:
        for i, p in enumerate(prescriptions, 1):
            med_name = p.get("medication_name")
            dosage = p.get("dosage") or "N/A"
            frequency = p.get("frequency") or "N/A"
            date_prescribed = helper.format_scalar(p.get("date_prescribed"))
            print(f"    {i}. {med_name} — {dosage} — {frequency} — since {date_prescribed}")

    labs = data.get("labs", [])
    print(f"\n  Lab Orders ({len(labs)}):")
    if labs:
        for i, p in enumerate(labs, 1):
            order_id = p.get("order_id")
            lab_priority = p.get("lab_priority")
            is_completed = "Completed" if p.get("is_completed") else "In progress"
            date_ordered = helper.format_scalar(p.get("date_ordered"))
            print(f"    {i}. Order {order_id} — {lab_priority} — {is_completed} — ordered on {date_ordered}")

    notes = data.get("clinical_notes", [])
    plans = data.get("care_plans", [])
    print("\n── MongoDB: Recent Clinical Notes and Care Plans " + "─" * 26)
    print(f"  Notes Found: {len(notes)}")

    if notes:
        for note in notes:
            note_type = note.get("note_type")
            provider = note.get("provider_name") or note.get("provider_id")
            enc_date = helper.format_scalar(note.get("encounter_date"))

            print(f"\n  {enc_date} | {note_type} | Provider: {provider}")
            for field in helper.mongo_important_fields():
                if note.get(field):
                    print(f"    {helper.format_label(field)}: {note[field]}")

    print(f"\n  Plans Found: {len(plans)}")
    if plans:
        for i, p in enumerate(plans, 1):
            print(f"    {i}. Plan Type: {p.get("care_plan_type")} — Priority: {p.get("priority")} — Status: {p.get("status")}")

    alerts = data.get("safety_alerts", [])
    print("\n── Neo4j: Drug Interaction Check " + "─" * 27)
    print(f"  Checked {len(prescriptions)} active medications.")

    if alerts:
        for alert in alerts:
            severity = str(alert.get("severity")).upper()
            med1 = alert.get("medication_1")
            med2 = alert.get("medication_2")
            desc = alert.get("description", "")
            print(f"\n  ⚠ {severity}: {med1} ↔ {med2}")
            if desc:
                print(f"    {desc}")
    else:
        print("\n  ✓ No interactions found among active medications.")

    print("\n" + "═" * 62)

def _print_prescription_safety(title:str, data:dict, mrn: str, medication_name: str, dosage: str) -> None:
    patient_name = data.get("patient_name")

    print("\n" + "═" * 62)
    print(f"{title.upper():^62}")
    print("═" * 62)

    print("\n── PostgreSQL: Patient Lookup " + "─" * 29)
    print(f"  ✓ Patient found: {patient_name} (MRN: {mrn})")

    active_meds = data.get("active_medications", [])
    if active_meds:
        print(f"  Active medications: {', '.join(active_meds)}")
    else:
        print("  Active medications: None")

    print("\n── Neo4j: Interaction Check " + "─" * 31)
    print(f"  Checking {medication_name} against {len(active_meds)} active medications...")

    interactions = data.get("interactions", [])
    if interactions:
        for item in interactions:
            severity = str(item.get("severity")).upper()
            med1 = item.get("medication_1")
            med2 = item.get("medication_2")
            desc = item.get("description", "")

            print(f"\n  ✗ {severity}: {med1} ↔ {med2}")
            if desc:
                print(f"    {desc}")

        major_count = sum(1 for i in interactions if str(i.get("severity", "")).lower() == "major")
        print(f"\n  RESULT: UNSAFE — {len(interactions)} interaction(s) detected", end="")
        if major_count:
            print(f" ({major_count} major).")
        else:
            print(".")
        print("  ✗ Prescription NOT inserted.")
    else:
        for med in active_meds:
            print(f"  ✓ {medication_name} ↔ {med} — no interaction")
        print("\n  RESULT: SAFE — no interactions detected.")
    
        prescription = data.get("prescription") if data.get("prescription") else None
        if prescription:
            print("\n── PostgreSQL: Inserting Prescription " + "─" * 22)
            print(f"  ✓ Prescription  #{prescription.prescription_id} created")
            print(f"    Medication:   {medication_name}")
            print(f"    Dosage:       {prescription.dosage}")
            print(f"    Frequency:    {prescription.frequency}")

            provider_text = data.get('prescription_provider_name') or "N/A"
            if data.get('prescription_provider_name') and data.get("prescription_provider_npi"):
                provider_text += f" (NPI: {data.get("prescription_provider_npi")})"
            print(f"    Prescriber:   {provider_text}")

            if prescription.date_prescribed:
                print(f"    Start Date:   {helper.format_scalar(prescription.date_prescribed)}")

    print("\n" + "═" * 62)

def _print_output(title:str, data: dict) -> None:
    """Print the output data in a formatted way."""
    print("\n" + "=" * 60)
    print(f"{title:^60}")
    print("=" * 60)

    if isinstance(data, dict):
        flat_keys = [k for k, v in data.items() if not isinstance(v, (list, dict))]
        max_len = max((len(helper.format_label(str(k))) for k in flat_keys), default=20)
        for key, value in data.items():
            label = helper.format_label(str(key))
            if isinstance(value, list):
                print(f"\n{label}")
                print("-" * len(label))
                for i, item in enumerate(value, 1):
                    print(f"  [{i}]")
                    _print_nested_block(item, indent=4)
            elif isinstance(value, dict):
                print(f"\n{label}")
                print("-" * len(label))
                _print_nested_block(value, indent=2)
            else:
                print(f"{label:<{max_len}}  { helper.format_scalar(value) }")
    else:
        print(helper.format_scalar(data))


def _print_nested_block(data, indent=2):
    prefix = " " * indent
    if isinstance(data, dict):
        scalar_keys = [k for k, v in data.items() if not isinstance(v, (dict, list))]
        max_len = max((len(helper.format_label(str(k))) for k in scalar_keys), default=20)
        for key, value in data.items():
            label = helper.format_label(str(key))
            if isinstance(value, dict):
                print(f"{prefix}{label}:")
                _print_nested_block(value, indent + 2)
            elif isinstance(value, list):
                print(f"{prefix}{label}:")
                for item in value:
                    if isinstance(item, dict):
                        print(f"{prefix}  -")
                        _print_nested_block(item, indent + 4)
                    else:
                        print(f"{prefix}  - {helper.format_scalar(item)}")
            else:
                print(f"{prefix}{label:<{max_len}}  {helper.format_scalar(value)}")
    else:
        print(f"{prefix}{helper.format_scalar(data)}")






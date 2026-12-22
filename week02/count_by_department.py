import json
from pathlib import Path

contacts_path = Path(__file__).with_name("contacts.json")
with contacts_path.open(encoding="utf-8") as file:
    contacts = json.load(file)

department_counts = {}
for contact in contacts:
    department = contact["department"]
    department_counts[department] = department_counts.get(department, 0) + 1

for department, count in department_counts.items():
    print(f"{department} {count} 人")

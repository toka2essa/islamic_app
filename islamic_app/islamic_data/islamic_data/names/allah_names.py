import requests
from firebase import db, safe_set


def upload_allah_names():
    url = "https://ummahapi.com/api/asma-ul-husna"
    response = requests.get(url)
    response.raise_for_status()

    data = response.json().get("data", {})
    names = data.get("names", [])

    for item in names:
        number = str(item.get("number"))
        doc_ref = db.collection("allah_names").document(number)
        safe_set(doc_ref, item)

    print(f"Uploaded {len(names)} Allah names (Asma-ul-Husna) successfully!")


if __name__ == "__main__":
    upload_allah_names()

import requests
from firebase import db, safe_set


def upload_duas_data():
    url = "https://ummahapi.com/api/duas"
    response = requests.get(url)
    response.raise_for_status()

    data = response.json().get("data", {})
    categories = data.get("categories", [])
    duas = data.get("duas", [])

    # Upload dua_categories
    for cat in categories:
        cat_id = str(cat.get("id") or cat.get("name"))
        doc_ref = db.collection("dua_categories").document(cat_id)
        safe_set(doc_ref, cat)

    print(f"Uploaded {len(categories)} dua categories successfully!")

    # Upload duas
    for dua in duas:
        dua_id = str(dua.get("id"))
        doc_ref = db.collection("duas").document(dua_id)
        safe_set(doc_ref, dua)

    print(f"Uploaded {len(duas)} duas successfully!")


if __name__ == "__main__":
    upload_duas_data()

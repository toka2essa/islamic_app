import requests
from firebase import db, safe_set


def upload_zakat_guide():
    url = "https://ummahapi.com/api/zakat/nisab"
    response = requests.get(url)
    response.raise_for_status()

    data = response.json().get("data", {})

    doc_data = {
        "title": "Zakat & Nisab Guide",
        "zakat_rate": data.get("zakat_rate", "2.5%"),
        "gold_nisab": data.get("gold"),
        "silver_nisab": data.get("silver"),
        "currency": data.get("currency", "USD"),
        "prices_used": data.get("prices_used"),
        "note": data.get("note")
    }

    doc_ref = db.collection("zakat_guide").document("info")
    safe_set(doc_ref, doc_data)
    print("Uploaded zakat_guide successfully!")


if __name__ == "__main__":
    upload_zakat_guide()

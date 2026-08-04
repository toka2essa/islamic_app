import requests
from firebase import db, safe_set


def upload_reciters():
    url = "https://ummahapi.com/api/quran/reciters"
    response = requests.get(url)
    response.raise_for_status()

    data = response.json().get("data", {})
    reciters = data.get("reciters", [])

    for reciter in reciters:
        reciter_id = str(reciter.get("id"))
        doc_ref = db.collection("reciters").document(reciter_id)
        safe_set(doc_ref, reciter)

    print(f"Uploaded {len(reciters)} reciters successfully!")


if __name__ == "__main__":
    upload_reciters()

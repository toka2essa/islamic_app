import requests
from firebase import db, safe_set


def upload_hadith_collections():
    url = "https://ummahapi.com/api/hadith/collections"
    response = requests.get(url)
    response.raise_for_status()

    data = response.json().get("data", {})
    collections = data.get("collections", [])

    for item in collections:
        key = item.get("key") or item.get("name")
        if key:
            doc_ref = db.collection("hadith_collections").document(str(key))
            safe_set(doc_ref, item)

    print(f"Uploaded {len(collections)} hadith collections successfully!")
    return collections


def upload_hadiths(collection_key="nawawi", limit=50):
    url = f"https://ummahapi.com/api/hadith/{collection_key}?page=1&limit={limit}"
    response = requests.get(url)
    if response.status_code != 200:
        return

    data = response.json().get("data", {})
    hadith_list = data.get("hadiths", [])

    for h in hadith_list:
        h_id = str(h.get("hadithnumber") or h.get("id"))
        doc_ref = db.collection("hadiths") \
            .document(collection_key) \
            .collection("items") \
            .document(h_id)
        safe_set(doc_ref, h)

    print(f"Uploaded {len(hadith_list)} hadiths for collection '{collection_key}' successfully!")


def upload_all_hadith_data():
    collections = upload_hadith_collections()
    upload_hadiths("nawawi", limit=42)


if __name__ == "__main__":
    upload_all_hadith_data()

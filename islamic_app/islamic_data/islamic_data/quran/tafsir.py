import requests
from firebase import db, safe_set


def upload_tafasir():
    # 1. Store Tafsir books metadata in 'tafasir' collection
    url = "https://ummahapi.com/api/tafsir"
    response = requests.get(url)
    response.raise_for_status()

    data = response.json().get("data", {})
    tafasir_list = data.get("tafasir", [])

    for tafsir_item in tafasir_list:
        key = tafsir_item.get("key")
        if key:
            doc_ref = db.collection("tafasir").document(key)
            safe_set(doc_ref, tafsir_item)

    print(f"Uploaded {len(tafasir_list)} tafasir books metadata successfully!")

    # 2. Upload Tafsir sample interpretations for Surah Al-Fatihah
    edition = "muyassar"
    for ayah in range(1, 8):
        ayah_url = f"https://ummahapi.com/api/tafsir/{edition}/surah/1/ayah/{ayah}"
        r = requests.get(ayah_url)
        if r.status_code == 200:
            content = r.json().get("data", {})
            doc_ref = db.collection("tafsir") \
                .document(edition) \
                .collection("surahs") \
                .document("1") \
                .collection("verses") \
                .document(str(ayah))
            safe_set(doc_ref, content)

    print(f"Uploaded tafsir interpretations for Surah 1 ({edition}) successfully!")


if __name__ == "__main__":
    upload_tafasir()

import requests
from firebase import db, safe_set


def upload_quran():
    url = "https://ummahapi.com/api/quran/surahs"

    response = requests.get(url)
    response.raise_for_status()

    data = response.json()
    surahs = data["data"]["surahs"]

    for surah in surahs:
        number = surah["number"]

        # نخزن بيانات السورة بدون الآيات
        doc_ref = db.collection("quran").document(str(number))
        safe_set(doc_ref, {
            "number": number,
            "name": surah.get("name_arabic") or surah.get("name"),
            "name_english": surah.get("name_english"),
            "name_translation": surah.get("name_translation"),
            "revelation": surah.get("revelation_place") or surah.get("revelation"),
            "revelation_order": surah.get("revelation_order"),
            "verses_count": surah.get("verses_count")
        })

        # جلب آيات السورة من Endpoint الخاص بكل سورة
        surah_res = requests.get(f"https://ummahapi.com/api/quran/surah/{number}")
        surah_res.raise_for_status()
        surah_details = surah_res.json()["data"]
        verses = surah_details.get("verses", [])

        # نخزن الآيات في subcollection
        for verse in verses:
            verse_number = verse.get("number") or verse.get("ayah")
            verse_ref = db.collection("quran") \
                .document(str(number)) \
                .collection("verses") \
                .document(str(verse_number))
            safe_set(verse_ref, verse)

    print(f"Uploaded {len(surahs)} surahs successfully!")


if __name__ == "__main__":
    upload_quran()
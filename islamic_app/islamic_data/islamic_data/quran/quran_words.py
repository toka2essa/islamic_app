import requests
from firebase import db, safe_set


def upload_quran_words(surah_number=1, ayah_number=1):
    url = f"https://ummahapi.com/api/quran/words/{surah_number}/{ayah_number}"
    response = requests.get(url)
    if response.status_code != 200:
        return

    data = response.json().get("data", {})
    words = data.get("words", [])
    verse_key = data.get("verse_key", f"{surah_number}:{ayah_number}")

    doc_ref = db.collection("quran_words").document(verse_key)
    safe_set(doc_ref, {
        "surah": surah_number,
        "ayah": ayah_number,
        "verse_key": verse_key,
        "word_count": data.get("word_count", len(words)),
        "words": words
    })

    print(f"Uploaded quran_words for verse {verse_key} ({len(words)} words) successfully!")


def upload_sample_quran_words():
    for ayah in range(1, 8):
        upload_quran_words(1, ayah)


if __name__ == "__main__":
    upload_sample_quran_words()

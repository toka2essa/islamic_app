import requests
from firebase import db, safe_set


def upload_duas_data():
    categories = []
    duas = []

    # 1. Try fetching full Hisn al-Muslim dataset
    try:
        url = "https://raw.githubusercontent.com/rn0x/Adhkar-json/main/adhkar.json"
        response = requests.get(url, timeout=10)
        if response.status_code == 200:
            raw_data = response.json()
            global_id = 1
            for cat in raw_data:
                cat_name = (cat.get("category") or "أذكار عامة").strip()
                cat_id = str(cat.get("id"))
                categories.append({"id": cat_id, "name": cat_name})
                items = cat.get("array") or []
                for item in items:
                    text = (item.get("text") or "").strip()
                    count = item.get("count") or 1
                    ref = f"التكرار: {count} مرات" if count > 1 else "مرة واحدة"
                    if text:
                        duas.append({
                            "id": global_id,
                            "category": cat_name,
                            "arabic": text,
                            "english": "",
                            "reference": ref,
                        })
                        global_id += 1
    except Exception as e:
        print(f"Fallback to ummahapi due to: {e}")

    # 2. Fallback to ummahapi if primary dataset failed
    if not duas:
        try:
            url = "https://ummahapi.com/api/duas"
            response = requests.get(url, timeout=10)
            response.raise_for_status()
            data = response.json().get("data", {})
            categories = data.get("categories", [])
            duas = data.get("duas", [])
        except Exception as e:
            print(f"Failed to fetch duas from API: {e}")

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


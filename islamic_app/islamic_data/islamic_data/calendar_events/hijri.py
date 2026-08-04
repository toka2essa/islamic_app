import requests
from firebase import db, safe_set


HIJRI_MONTHS_DATA = [
    {"number": 1, "name_arabic": "محرم", "name_english": "Muharram", "is_sacred": True, "description": "First month of Hijri calendar, one of the four sacred months."},
    {"number": 2, "name_arabic": "صفر", "name_english": "Safar", "is_sacred": False, "description": "Second month of Hijri calendar."},
    {"number": 3, "name_arabic": "ربيع الأول", "name_english": "Rabi' al-Awwal", "is_sacred": False, "description": "Third month of Hijri calendar, month of Prophet's birth."},
    {"number": 4, "name_arabic": "ربيع الثاني", "name_english": "Rabi' al-Thani", "is_sacred": False, "description": "Fourth month of Hijri calendar."},
    {"number": 5, "name_arabic": "جمادى الأولى", "name_english": "Jumada al-Awwal", "is_sacred": False, "description": "Fifth month of Hijri calendar."},
    {"number": 6, "name_arabic": "جمادى الآخرة", "name_english": "Jumada al-Thani", "is_sacred": False, "description": "Sixth month of Hijri calendar."},
    {"number": 7, "name_arabic": "رجب", "name_english": "Rajab", "is_sacred": True, "description": "Seventh month of Hijri calendar, one of the four sacred months."},
    {"number": 8, "name_arabic": "شعبان", "name_english": "Sha'ban", "is_sacred": False, "description": "Eighth month of Hijri calendar, month preceding Ramadan."},
    {"number": 9, "name_arabic": "رمضان", "name_english": "Ramadan", "is_sacred": False, "description": "Ninth month of Hijri calendar, month of fasting and revelation of Quran."},
    {"number": 10, "name_arabic": "شوال", "name_english": "Shawwal", "is_sacred": False, "description": "Tenth month of Hijri calendar, month of Eid al-Fitr."},
    {"number": 11, "name_arabic": "ذو القعدة", "name_english": "Dhu al-Qadah", "is_sacred": True, "description": "Eleventh month of Hijri calendar, one of the four sacred months."},
    {"number": 12, "name_arabic": "ذو الحجة", "name_english": "Dhu al-Hijjah", "is_sacred": True, "description": "Twelfth month of Hijri calendar, month of Hajj and Eid al-Adha."}
]


def upload_calendar_data():
    # 1. Upload islamic_months
    for month in HIJRI_MONTHS_DATA:
        month_num = str(month["number"])
        doc_ref = db.collection("islamic_months").document(month_num)
        safe_set(doc_ref, month)

    print("Uploaded 12 islamic_months successfully!")

    # 2. Upload islamic_events
    url = "https://ummahapi.com/api/islamic-events"
    response = requests.get(url)
    if response.status_code == 200:
        data = response.json().get("data", {})
        events = data.get("events", [])
        for idx, ev in enumerate(events, start=1):
            doc_ref = db.collection("islamic_events").document(str(idx))
            safe_set(doc_ref, ev)

        print(f"Uploaded {len(events)} islamic_events successfully!")


if __name__ == "__main__":
    upload_calendar_data()

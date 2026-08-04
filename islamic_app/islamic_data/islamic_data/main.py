import requests
from firebase import db
from quran.quran import upload_quran
from quran.reciters import upload_reciters
from quran.tafsir import upload_tafasir
from quran.quran_words import upload_sample_quran_words
from hadith.hadith import upload_all_hadith_data
from duas.duas import upload_duas_data
from names.allah_names import upload_allah_names
from names.islamic_names import upload_islamic_names
from prayer.prayer_methods import upload_prayer_methods
from calendar_events.hijri import upload_calendar_data
from zakat.zakat import upload_zakat_guide


def main():
    print("--- Starting Islamic Data Upload to Firestore ---")

    # 1. Upload Quran Surahs
    print("\n[1/15] Uploading Quran Surahs...")
    upload_quran()

    # 2. Upload Quran Reciters
    print("\n[2/15] Uploading Reciters...")
    upload_reciters()

    # 3 & 4. Upload Tafasir Metadata & Sample Verse Interpretations
    print("\n[3&4/15] Uploading Tafasir & Tafsir...")
    upload_tafasir()

    # 5. Upload Quran Words
    print("\n[5/15] Uploading Quran Words...")
    upload_sample_quran_words()

    # 6 & 7. Upload Hadith Collections & Hadiths
    print("\n[6&7/15] Uploading Hadith Collections & Hadiths...")
    upload_all_hadith_data()

    # 8 & 9. Upload Dua Categories & Duas
    print("\n[8&9/15] Uploading Dua Categories & Duas...")
    upload_duas_data()

    # 10. Upload Allah 99 Names
    print("\n[10/15] Uploading 99 Names of Allah...")
    upload_allah_names()

    # 11. Upload Islamic Baby Names
    print("\n[11/15] Uploading Islamic Names...")
    upload_islamic_names()

    # 12 & 13. Upload Calculation Methods & Method Aliases
    print("\n[12&13/15] Uploading Prayer Calculation Methods & Aliases...")
    upload_prayer_methods()

    # 14. Upload Islamic Months & Events
    print("\n[14/15] Uploading Islamic Months & Events...")
    upload_calendar_data()

    # 15. Upload Zakat Guide
    print("\n[15/15] Uploading Zakat Guide...")
    upload_zakat_guide()

    print("\nAll 15 Islamic Datasets Uploaded Successfully to Firestore!")


if __name__ == "__main__":
    main()

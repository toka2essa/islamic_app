import requests
from firebase import db, safe_set


def upload_islamic_names():
    total_uploaded = 0
    page = 1
    total_pages = 1

    while page <= total_pages:
        url = f"https://ummahapi.com/api/names?page={page}&limit=100"
        response = requests.get(url)
        if response.status_code != 200:
            break

        data = response.json().get("data", {})
        total_pages = data.get("total_pages", 1)
        names = data.get("names", [])

        for item in names:
            name_id = str(item.get("id") or item.get("name"))
            doc_ref = db.collection("islamic_names").document(name_id)
            safe_set(doc_ref, item)
            total_uploaded += 1

        page += 1

    print(f"Uploaded {total_uploaded} Islamic names successfully!")


if __name__ == "__main__":
    upload_islamic_names()

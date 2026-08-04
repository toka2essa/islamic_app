import requests
from firebase import db, safe_set


def upload_prayer_methods():
    url = "https://ummahapi.com/api/prayer-times/methods"
    response = requests.get(url)
    response.raise_for_status()

    data = response.json().get("data", {})
    methods = data.get("methods", [])
    madhabs = data.get("madhabs", [])
    high_lat = data.get("high_latitude_rules", {})
    usage = data.get("usage", {})

    # Upload calculation_methods
    for method in methods:
        key = str(method.get("key"))
        doc_ref = db.collection("calculation_methods").document(key)
        safe_set(doc_ref, method)

    print(f"Uploaded {len(methods)} calculation methods successfully!")

    # Upload method_aliases / metadata
    doc_ref = db.collection("method_aliases").document("config")
    safe_set(doc_ref, {
        "default_method": data.get("default_method"),
        "default_madhab": data.get("default_madhab"),
        "madhabs": madhabs,
        "high_latitude_rules": high_lat,
        "usage": usage
    })

    print("Uploaded method_aliases configuration successfully!")


if __name__ == "__main__":
    upload_prayer_methods()

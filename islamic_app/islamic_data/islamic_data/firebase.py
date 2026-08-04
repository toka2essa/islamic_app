import time
import firebase_admin
from firebase_admin import credentials, firestore
from google.api_core.exceptions import ResourceExhausted, RetryError, GoogleAPICallError

cred = credentials.Certificate("firebase_key.json")

firebase_admin.initialize_app(cred)

db = firestore.client()


def safe_set(doc_ref, data, delay=0.02):
    max_retries = 4
    backoff = 2.0
    for attempt in range(max_retries):
        try:
            doc_ref.set(data)
            if delay > 0:
                time.sleep(delay)
            return True
        except Exception as e:
            err_str = str(e)
            if "Quota exceeded" in err_str or "429" in err_str or isinstance(e, (ResourceExhausted, RetryError, GoogleAPICallError)):
                if attempt == max_retries - 1:
                    print(f"⚠️ Daily Firestore write quota exceeded. Skipping document upload.")
                    return False
                wait_time = backoff ** (attempt + 1)
                print(f"⚠️ Quota rate limit hit. Retrying in {wait_time:.1f}s...")
                time.sleep(wait_time)
            else:
                raise e
    return False
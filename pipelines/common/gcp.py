from google.cloud import storage, bigquery
def bq_client(): return bigquery.Client()
def gcs_client(): return storage.Client()

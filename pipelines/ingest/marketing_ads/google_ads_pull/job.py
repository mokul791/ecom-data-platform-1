from pipelines.common.utils import setup_logger
log = setup_logger("google_ads_pull")

def main():
    log.info("Starting google_ads_pull job...")
    # TODO: implement source pull, write to GCS, load to BigQuery
    log.info("google_ads_pull completed.")

if __name__ == "__main__":
    main()

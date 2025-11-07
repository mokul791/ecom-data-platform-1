from pipelines.common.utils import setup_logger
log = setup_logger("meta_ads_pull")

def main():
    log.info("Starting meta_ads_pull job...")
    # TODO: implement source pull, write to GCS, load to BigQuery
    log.info("meta_ads_pull completed.")

if __name__ == "__main__":
    main()

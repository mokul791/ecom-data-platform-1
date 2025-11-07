from pipelines.common.utils import setup_logger
log = setup_logger("orders_api_pull")

def main():
    log.info("Starting orders_api_pull job...")
    # TODO: implement source pull, write to GCS, load to BigQuery
    log.info("orders_api_pull completed.")

if __name__ == "__main__":
    main()

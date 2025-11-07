from pipelines.common.utils import setup_logger
log = setup_logger("qbo_payments_pull")

def main():
    log.info("Starting qbo_payments_pull job...")
    # TODO: implement source pull, write to GCS, load to BigQuery
    log.info("qbo_payments_pull completed.")

if __name__ == "__main__":
    main()

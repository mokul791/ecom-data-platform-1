from pipelines.common.utils import setup_logger
log = setup_logger("qbo_invoices_pull")

def main():
    log.info("Starting qbo_invoices_pull job...")
    # TODO: implement source pull, write to GCS, load to BigQuery
    log.info("qbo_invoices_pull completed.")

if __name__ == "__main__":
    main()

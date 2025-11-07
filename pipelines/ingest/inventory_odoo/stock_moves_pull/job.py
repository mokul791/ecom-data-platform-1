from pipelines.common.utils import setup_logger
log = setup_logger("odoo_stock_moves_pull")

def main():
    log.info("Starting odoo_stock_moves_pull job...")
    # TODO: implement source pull, write to GCS, load to BigQuery
    log.info("odoo_stock_moves_pull completed.")

if __name__ == "__main__":
    main()

from airflow import DAG
from airflow.utils.dates import days_ago
from airflow.operators.empty import EmptyOperator

with DAG("ingest_odoo", start_date=days_ago(1), schedule_interval="@daily", catchup=False) as dag:
    start = EmptyOperator(task_id="start")
    done = EmptyOperator(task_id="done")
    start >> done

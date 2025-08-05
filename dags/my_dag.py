from airflow import DAG
from airflow.operators.python import PythonOperator
from datetime import datetime

def hello_world():
    print("Hello, Airflow!")

default_args = {
    'owner': 'airflow',
    'start_date': datetime(2023, 1, 1),
    'retries': 1
}

with DAG(
    dag_id='hello_world_dag',
    default_args=default_args,
    schedule_interval='@daily',
    catchup=False,
    tags=['example'],
) as dag:

    task = PythonOperator(
        task_id='say_hello',
        python_callable=hello_world
    )

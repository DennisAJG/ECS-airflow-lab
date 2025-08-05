#!/bin/bash
echo "Iniciando container do Airflow..."

# Espera o banco ficar disponível
if [ "$AIRFLOW__CORE__SQL_ALCHEMY_CONN" ]; then
  echo "Esperando o banco de dados ficar pronto..."
  while ! nc -z $(echo $AIRFLOW__CORE__SQL_ALCHEMY_CONN | sed -e 's/^.*@//' -e 's/:.*$//') 5432; do
    sleep 1
  done
fi

# Inicializa o DB do airflow
airflow db upgrade

# Cria usuário admin (se necessário)
airflow users create \
    --username admin \
    --firstname Admin \
    --lastname User \
    --role Admin \
    --email admin@example.com \
    --password admin

# Executa o serviço especificado
exec airflow "$@"

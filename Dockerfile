# Imagem base oficial do Apache Airflow com Python 3.9
FROM apache/airflow:2.9.1-python3.9

# Instala bibliotecas e dependências extras do sistema operacional
USER root

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        vim \
        curl \
        netcat-openbsd \
        gcc \
        g++ \
        libpq-dev \
        libssl-dev \
        libffi-dev \
        build-essential \
        git \
        nano \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# Troca para o usuário airflow (não root) para continuar a build
USER airflow

# Copia scripts personalizados de entrada e manutenção
COPY --chown=airflow:root scripts/in_container/prod/entrypoint_prod.sh /entrypoint
COPY --chown=airflow:root scripts/in_container/prod/clean-logs.sh /clean-logs

# Permite execução dos scripts
RUN chmod +x /entrypoint /clean-logs

# Copia arquivos/pacotes extras se existirem (ex: requirements.txt ou DAGs)
COPY --chown=airflow:airflow requirements.txt /requirements.txt

# Instala dependências Python personalizadas (caso necessário)
RUN pip install --no-cache-dir --upgrade pip && \
    pip install --no-cache-dir -r /requirements.txt

# (Opcional) Copia DAGs customizados
COPY --chown=airflow:airflow dags/ /opt/airflow/dags/

# (Opcional) Plugins customizados
COPY --chown=airflow:airflow plugins/ /opt/airflow/plugins/

# (Opcional) Configurações adicionais do airflow.cfg
# COPY airflow.cfg /opt/airflow/airflow.cfg

EXPOSE 8080

# Define o entrypoint customizado
ENTRYPOINT ["/entrypoint"]
CMD ["webserver"]

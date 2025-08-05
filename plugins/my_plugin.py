from airflow.plugins_manager import AirflowPlugin
from flask import Blueprint

# Flask blueprint for custom UI (opcional)
my_plugin_bp = Blueprint(
    "my_plugin_bp", __name__,
    template_folder='templates',
    static_folder='static',
    static_url_path='/static/my_plugin'
)

# Define o plugin
class MyCustomPlugin(AirflowPlugin):
    name = "my_custom_plugin"
    flask_blueprints = [my_plugin_bp]

import os
from dotenv import load_dotenv

# Cargar variables de entorno desde .env
load_dotenv()

# API Key de Groq
GROQ_API_KEY = os.getenv("GROQ_API_KEY")

# Configuración de la base de datos
DB_CONFIG = {
    "host": os.getenv("DB_HOST", "127.0.0.1"),
    "user": os.getenv("DB_USER", "root"),
    "password": os.getenv("DB_PASSWORD", ""),
    "database": os.getenv("DB_NAME", "bd_agentr")
}

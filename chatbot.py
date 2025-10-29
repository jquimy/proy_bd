import os
from groq import Groq

# Cargar la clave API desde la variable de entorno
api_key = os.getenv("GROQ_API_KEY")
if not api_key:
    raise ValueError("La clave API de Groq no está configurada.")

# Inicializar el cliente de Groq
client = Groq(api_key=api_key)

def iniciar_chat():
    print("Chatbot Groq (escribe 'salir' para terminar)")

    while True:
        mensaje_usuario = input("Tú: ")
        if mensaje_usuario.lower() in ['salir', 'exit', 'quit']:
            print("Chatbot: ¡Hasta luego!")
            break

        try:
            # Realizar la solicitud de completado de chat
            respuesta = client.chat.completions.create(
                messages=[
                    {"role": "system", "content": "Eres un asistente útil."},
                    {"role": "user", "content": mensaje_usuario}
                ],
                model="llama-3.3-70b-versatile"
            )
            print(f"Chatbot: {respuesta.choices[0].message.content}")
        except Exception as e:
            print(f"Error: {e}")

if __name__ == "__main__":
    iniciar_chat()

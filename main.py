import psycopg
import os

try:
        # Conectamos a la base de datos
        conexion = psycopg.connect(os.getenv("DATABASE_URL"))
        if conexion:
            print("Conexión exitosa a la base de datos")
            
        cursor = conexion.cursor()

except Exception as e:
        print("Error al conectar a la base de datos, reintentando...")
        print(e)
        
        
cursor.close()

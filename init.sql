SELECT 'CREATE DATABASE tiempo_atmosferico'
WHERE NOT EXISTS (SELECT FROM pg_database WHERE datname = 'tiempo_atmosferico')\gexec

\c tiempo_atmosferico;

CREATE TABLE IF NOT EXISTS juego_palabras (
    palabra VARCHAR(30) NOT NULL,
    letras_acertadas TEXT,
    letras_falladas TEXT,
    intentos INTEGER DEFAULT 0,
    tiempo TIMESTAMP
);
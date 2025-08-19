# Basis-Image mit Python
FROM python:3.12-alpine
# Arbeitsverzeichnis im Container festlegen
WORKDIR /app
# Kopiere deine Python-Datei in das Arbeitsverzeichnis
COPY app.py .
# Mache den Port bekannt
EXPOSE 8000
# Der Befehl zum Starten deines Servers
CMD ["python", "-u", "app.py"]
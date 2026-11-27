
# 1. Choisir l'image Python de base
FROM python:3.11-slim

# 2. Définir le dossier de travail
WORKDIR /app

# 3. Copier le fichier des dépendances
COPY requirements.txt .

# 4. Installer les dépendances
RUN pip install --no-cache-dir -r requirements.txt

# 5. Copier le reste de l'application
COPY . .

# 6. Indiquer le port utilisé
EXPOSE 5000

# 7. Démarrer l'application
CMD ["python", "app.py"]

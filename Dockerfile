FROM python:3.12-slim

WORKDIR /app

COPY requirements.txt .
RUN pip install -r requirements.txt

# ⬅️ THIS is the important part: copy everything including /image
COPY . .

EXPOSE 5000

CMD ["streamlit", "run", "home.py", "--server.port=5000", "--server.address=0.0.0.0"]

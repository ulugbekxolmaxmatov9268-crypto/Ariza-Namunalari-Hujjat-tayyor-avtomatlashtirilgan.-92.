[02/01/2027 12:01] ulugbek xolmaxmatov: import os
import requests
from flask import Flask, request, jsonify
from flask_cors import CORS

app = Flask(name)
CORS(app)  # Saytingizdan so'rov yuborishga ruxsat beradi

BOT_TOKEN = os.environ.get("BOT_TOKEN")
ADMIN_ID = os.environ.get("ADMIN_ID")

@app.route("/", methods=["GET"])
def home():
    return "Backend server ishlamoqda!"

@app.route("/send-ariza", methods=["POST"])
def send_ariza():
    data = request.json
    if not data:
        return jsonify({"status": "error", "message": "Ma'lumot topilmadi"}), 400

    # Saytdan kelgan ma'lumotlarni chiroyli matn ko'rinishiga keltirish
    matn = "📩 Yangi ariza keldi!\n\n"
    for kalit, qiymat in data.items():
        matn += f"🔹 {kalit}: {qiymat}\n"

    # Telegram botga yuborish
    url = f"https://telegram.org{BOT_TOKEN}/sendMessage"
    payload = {
        "chat_id": ADMIN_ID,
        "text": matn,
        "parse_mode": "Markdown"
    }
    
    response = requests.post(url, json=payload)
    if response.status_code == 200:
        return jsonify({"status": "success", "message": "Telegramga yuborildi!"})
    else:
        return jsonify({"status": "error", "message": "Telegram xatosi"}), 500

if name == "main":
    app.run(host="0.0.0.0", port=5000)
[02/01/2027 13:10] ulugbek xolmaxmatov: FROM nginx:alpine

COPY index.html styles.css script.js /usr/share/nginx/html/

EXPOSE 80

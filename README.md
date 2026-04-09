# 🛠️ Occupational Hazard & Health Insurance AI System

A domain-driven web application that predicts **occupational risk levels** and calculates **insurance premiums** based on job conditions using a Dart backend and a modern frontend.

---

## 🚀 Features

* 🔍 **Risk Prediction** (High / Medium / Low)
* 💰 **Insurance Premium Calculation**
* 📊 **Analytics Dashboard** (Risk distribution)
* 🧾 **Historical Records Storage (CSV-based)**
* 🧠 **Domain-aware logic** (environment, equipment, safety factors)
* 🌗 **Dark / Light Mode UI**
* 🎨 **Professional UI (Tailwind CSS)**

---

## 🧠 How It Works

The system evaluates multiple job parameters:

* Work Hours
* Risk Level
* Experience
* Work Environment
* Equipment Type
* Safety Measures

A scoring function computes a **hazard score**, which is then classified into:

* High Risk
* Medium Risk
* Low Risk

Insurance premium is dynamically calculated based on this score.

---

## 🧩 Tech Stack

| Layer    | Technology              |
| -------- | ----------------------- |
| Frontend | HTML, Tailwind CSS      |
| Backend  | Dart (Shelf)            |
| Storage  | CSV (Local file system) |
| API      | REST API (localhost)    |

---

## 📁 Project Structure

```
occupational_ai_app/
│
├── frontend/
│   └── index.html
│
├── backend/
│   ├── server.dart
│   ├── data.csv
│
├── pubspec.yaml
└── README.md
```

---

## ⚙️ Installation & Setup

### 1️⃣ Clone the repository

```
git clone https://github.com/your-username/occupational-hazard-ai.git
cd occupational-hazard-ai
```

---

### 2️⃣ Install dependencies

```
cd backend
dart pub get
```

---

### 3️⃣ Run backend server

```
dart run server.dart
```

👉 Server will start at:

```
http://localhost:8080
```

---

### 4️⃣ Open frontend

Open:

```
frontend/index.html
```

in your browser.

---

## 📊 API Endpoints

### 🔹 Predict Risk

```
POST /predict
```

**Input JSON:**

```json
{
  "jobRole": "Worker",
  "hours": 8,
  "risk": 5,
  "experience": 3,
  "environment": "Indoor",
  "equipment": "Light Equipment",
  "safety": "Yes"
}
```

---

### 🔹 Get Records

```
GET /records
```

---

### 🔹 Get Analytics

```
GET /analytics
```

---

## 📸 Screenshots (Optional)

*Add UI screenshots here for better presentation*

---

## 🧠 Key Concepts Used

* Rule-based risk scoring model
* REST API architecture
* Data persistence using CSV
* UI/UX design with Tailwind
* Accessibility & responsive design

---

## 🎯 Future Improvements

* 📊 Graph-based analytics (Chart.js / Flutter charts)
* 🧠 Machine Learning model integration
* 📱 Mobile app using Flutter
* ☁️ Cloud deployment (Render / Firebase)

---

## 🧑‍💻 Author

Aryan Shirke
Computer Engineering Student

---

## 📌 License

This project is for academic and educational purposes.

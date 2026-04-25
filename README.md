# 🌦 Weather App (Flutter)

A Flutter-based weather application that allows users to search for a city and view current weather conditions along with a 5-day forecast. The app also supports theme switching and temperature unit conversion.

---

## 🚀 Setup & Run Instructions

### 1. Clone the repository

```
git clone <your-repository-url>
cd weather_app
```

### 2. Install dependencies

```
flutter pub get
```

### 3. Run the application

```
flutter run
```

---

## 🔑 API Key Setup

This app uses the OpenWeather API to fetch weather data.

### Step 1: Get API Key

* Visit: https://openweathermap.org/api
* Sign up and generate your API key

---

### Step 2: Create `.env` file

In the project root, create a file named:

```
.env
```

Add your API key:

```
API_KEY=your_openweather_api_key_here
```

---

### Step 3: Configure assets

Ensure `.env` is added in `pubspec.yaml`:

```
flutter:
  assets:
    - .env
```

---

## 📌 Assumptions & Development Decisions

* **State Management**: Used GetX for simplicity and reactive UI updates
* **Default Unit**: Celsius is used as the default temperature unit
* **Forecast Scope**: Limited to 5 days for better readability and UI simplicity
* **Architecture**: Controller-based structure for separation of concerns
* **Testing**: Unit tests implemented for controller logic only
* **UI Design**: Focused on clean and minimal user experience
* **Splash & Icon**: Generated using Flutter plugins

---

## 🧪 Running Tests

```
flutter test
```

---

## 🛠 Technologies Used

* Flutter
* GetX
* OpenWeather API
* Mockito
* flutter_native_splash
* flutter_launcher_icons

---

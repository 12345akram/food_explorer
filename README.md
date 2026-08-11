# 🍳 Meal Explorer - Mobile Application

An advanced Flutter mobile application designed for exploring meals, recipes, and categories using **TheMealDB API** and **Firebase**. Built with high scalability and maintainability following **MVVM + Feature-Based Architecture**.

---

## 🚀 Key Features

* **Authentication & User Management:** Secure Register, Login, and Logout functionality powered by **Firebase Authentication**.
* **Daily Recommendation:** Features a dynamic random meal suggestion fetched via `random.php`.
* **Category Exploration:** Browse through diverse meal categories and filter recipes dynamically via `categories.php` & `filter.php`.
* **Detailed Recipe Insights:** Comprehensive meal details including ingredients, step-by-step instructions, and embedded YouTube tutorial links via `lookup.php`.
* **Instant Search:** Dynamic search capability with real-time API queries via `search.php`.
* **Cloud Favorites Sync:** Store and synchronize user favorite meals seamlessly using **Firebase Firestore**.
* **Local Preferences:** Persistence for app initialization and user preferences using **SharedPreferences**.

---

## 🛠️ Architecture & Tech Stack

* **Framework:** Flutter (Dart)
* **Architecture Pattern:** MVVM (Model-View-ViewModel) + Feature-Based Structure
* **State Management:** Flutter BLoC / Cubit
* **Networking & HTTP Client:** Dio with Interceptors & Custom Exceptions
* **Backend Services:** Firebase Authentication & Cloud Firestore
* **Local Storage:** SharedPreferences
* **UI/UX Design:** Material 3, Custom Loading/Error/Empty States, Network Caching with `cached_network_image`

---

## 🏗️ Data Flow Architecture

```text
View (UI) ──► Cubit (State) ──► Repository ──► Remote Data Source ──► Dio / Firebase

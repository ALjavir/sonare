## ✨ Sonare- Premium Audio Gear Store 🎧

**🛒 Sonare is a niche e-commerce platform built exclusively for audiophiles, designed to surface the technical details that truly define audio gear. Instead of generic product descriptions, Sonare emphasizes product-specific audio specifications such as sound signature, driver configuration, impedance, sensitivity, frequency response, sound isolation, weight, and more.**

**⚙️ All specifications are dynamically tailored to each product type, ensuring accuracy, relevance, and clarity across the platform.**

**🎯 By prioritizing technical transparency and audio-focused data, Sonare empowers enthusiasts to make informed, confident purchasing decisions based on performance—not marketing.**


## 📱 App Preview

### 🎥 Live Demo
<p align="center">
  <a href="https://youtu.be/HTaZW5G1Fu4">
    <img src="https://github.com/user-attachments/assets/0cb6f782-18c7-45c8-aee7-3b7f97a21258" width="600">
  </a>
</p>

### 📸 Screenshots

| Splash Screen | Authentication | Home |
|:---:|:---:|:---:|
| <img src="https://github.com/user-attachments/assets/c332fad6-cbd7-4cfe-ad3d-419999791f48" width="300"> | <img src="https://github.com/user-attachments/assets/850610af-1ec1-4ae0-8135-757c02880d86" width="400"> | <img src="https://github.com/user-attachments/assets/5cc8c5ad-c85a-424a-88fa-aaa242eba5f3" width="300"> |

| IEM-catalog | Product Details | Cart & Checkout Experience |
|:---:|:---:|:---:|
| <img src="https://github.com/user-attachments/assets/e76a3d01-6b21-4196-9a8f-f312fb0d1cb1" width="300"> | <img src="https://github.com/user-attachments/assets/2afc0793-7293-43b6-8b06-30cc38b943fa" width="300"> | <img src="https://github.com/user-attachments/assets/b3896e82-85e0-4368-80e9-ad7043696907" width="300"> |

| Order Management |
|:---:|
| <img src="https://github.com/user-attachments/assets/bff0f710-79ba-4263-b220-6c3191b0e556" width="300"> |

## ✨ Key Features

### 🔐 User Management
* **Secure Authentication:** fast and secure Sign-Up/Sign-In using **Firebase Auth**.
* **Profile Management:** Users can manage their account details and session state.

### 🛒 Shopping Experience
* **Dynamic Product Catalog:** Real-time product fetching from **Cloud Firestore**.
* **Smart Sorting & Filtering:** Users can sort products by category, price, or date.
* **Reactive Cart System:** Powered by **GetX**, cart updates (add/remove items) happen instantly without UI lag.

### ⚙️ Backend Integration
* **Real-time Inventory:** Product availability updates instantly across all devices.
* **Order Processing:** Seamless backend logic to handle order placement and history.

## 🛠️ Tech Stack

* **Framework:** Flutter (Dart)
* **State Management:** GetX (for reactive state management, navigation, and dependency injection)
* **Backend:** Firebase (Auth, Firestore Database, Storage)
* **Architecture:** MVC (Model-View-Controller) pattern

## 📦 Main Packages & Dependencies

* **State Management:** `get` (GetX) - Used for reactive state, navigation, and dependency injection.
* **Backend:**
    * `firebase_core`, `firebase_auth` - Authentication & App initialization.
    * `cloud_firestore` - Real-time product database.
    * `get_storage` - save data in local storage.
* **UI & Assets:**
    * `google_fonts` - For custom typography.
    * `cached_network_image` - For efficient image loading and caching.
    * `flutter_svg` - For high-quality vector icons.
* **Utilities:**
    * `url_launcher` - For opening external links (email verification/browser).
    * `intl` - For currency and date formatting.

## 🚀 Getting Started

If you want to run this project locally, follow these steps:

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/ALjavir/sonare.git
    ```

2.  **Install Dependencies:**
    ```bash
    cd sonare
    flutter pub get
    ```

3.  **Firebase Setup:**
    * Create a project on [Firebase Console](https://console.firebase.google.com/).
    * Add your `google-services.json` (Android) to the respective folders.

4.  **Run the App:**
    ```bash
    flutter run
    ```

## 📬 Contact

**Al Javir** - Flutter Developer
* 📧 [flutter.x.tonmoy@gmail.com](mailto:flutter.x.tonmoy@gmail.com)
* 🔗 [GitHub Profile](https://github.com/ALjavir)






## ✨ Sonare- Premium Audio Gear Store 🎧

**🛒 Sonare is a niche e-commerce platform built exclusively for audiophiles, designed to surface the technical details that truly define audio gear. Instead of generic product descriptions, Sonare emphasizes product-specific audio specifications such as sound signature, driver configuration, impedance, sensitivity, frequency response, sound isolation, weight, and more.**

**⚙️ All specifications are dynamically tailored to each product type, ensuring accuracy, relevance, and clarity across the platform.**

**🎯 By prioritizing technical transparency and audio-focused data, Sonare empowers enthusiasts to make informed, confident purchasing decisions based on performance—not marketing.**


## 📱 App Preview

### 🎥 Live Demo
<a href="https://youtu.be/HTaZW5G1Fu4">
  <img src="https://github.com/user-attachments/assets/f87787da-300e-4309-ac2d-7520792cf10f" width="600">
</a>

### 📸 Screenshots

| Splash Screen | Secure Sign Up | Sign In |
|:---:|:---:|:---:|
| <img src="https://github.com/user-attachments/assets/872aa5bf-5f15-410e-89dc-e590ad0ae4f5" width="200"> | <img src="https://github.com/user-attachments/assets/589122ca-5e01-4221-9c59-e7f0930a7084" width="200"> | <img src="https://github.com/user-attachments/assets/29912f7c-8f54-4125-bf45-16e6138e94b8" width="200"> |

| Home Page | discovery | Product Details |
|:---:|:---:|:---:|
| <img src="https://github.com/user-attachments/assets/7fe8e06f-7bb2-43ae-9c21-89ea58299b69" width="200"> | <img src="https://github.com/user-attachments/assets/b5566653-1845-497c-a275-01511ba55790" width="200"> | <img src="https://github.com/user-attachments/assets/773dff1b-8738-4cab-b778-9d99483d3a47" width="200"> |

| Cart & Management | Checkout | Orders history |
|:---:|:---:|:---:|
| <img src="https://github.com/user-attachments/assets/0f394b7c-0603-42ac-91fe-a93acfa54612" width="200"> | <img src="https://github.com/user-attachments/assets/33e139b0-ba4e-47fd-85bc-ec22a527cb57" width="200"> | <img src="https://github.com/user-attachments/assets/456e0195-f079-41a9-b286-c29a5a628755" width="200"> |

## ✨ Key Features

### 🔐 User Management
* **Secure Authentication:** fast and secure Sign-Up/Sign-In using **Firebase Auth**.
* **Profile Management:** Users can manage their account details and session state.

### 🛒 Shopping Experience
* **Dynamic Product Catalog:** Real-time product fetching from **Cloud Firestore**.
* **Smart Sorting & Filtering:** Users can sort products by category, price, or popularity.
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
    git clone [https://github.com/YOUR-USERNAME/sonare.git](https://github.com/YOUR-USERNAME/sonare.git)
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
* 🔗 [GitHub Profile](https://github.com/YOUR_USERNAME)






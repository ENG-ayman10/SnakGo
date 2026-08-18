# 🍔 SnakGo - Fast Food & Snack Delivery App

<p align="center">
  <img src="assets/icon/app_icon.png" alt="SnakGo Logo" width="120" height="120" />
</p>

<p align="center">
  <b>SnakGo</b> is a modern, high-performance Flutter application designed for seamless fast food browsing, cart management, real-time checkout, user authentication, and order tracking.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter" />
  <img src="https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart" />
  <img src="https://img.shields.io/badge/Provider-6.1.2-8B5CF6?style=for-the-badge" alt="Provider" />
  <img src="https://img.shields.io/badge/Bilingual-AR%2FEN-green?style=for-the-badge" alt="Bilingual AR/EN" />
  <img src="https://img.shields.io/badge/License-MIT-blue.svg?style=for-the-badge" alt="License" />
</p>

---

## 📖 Table of Contents

- [Overview](#-overview)
- [Key Features](#-key-features)
- [النظرة العامة باللغة العربية](#-النظرة-العامة-باللغة-العربية)
- [Architecture & Tech Stack](#-architecture--tech-stack)
- [Directory Structure](#-directory-structure)
- [Getting Started & Installation](#-getting-started--installation)
- [License](#-license)

---

## 🌟 Overview

**SnakGo** offers fast food lovers an intuitive and visually striking mobile experience. Built with clean architecture principles and powered by **Provider** state management, the application features an interactive food catalog, real-time cart item calculations, Lottie visual animations, and persistent user sessions.

---

## ✨ Key Features

- 🍔 **Interactive Menu Catalog**: Browse categories (Burgers, Pizzas, Snacks, Beverages, Desserts) with rich food cards and pricing.
- 🛒 **Dynamic Cart & Checkout**: Real-time quantity adjustments, live total price recalculations, item removals, and order placement.
- 📦 **Order Tracking & Confirmation**: Order history logs and interactive order confirmation screens with animated Lottie feedback.
- 👤 **User Authentication & Profile**: Secure login, registration, profile management, and session storage via shared_preferences.
- 🎨 **Dynamic Themes & UI Polish**: Light/Dark theme switching (ThemeProvider), Google Fonts (Inter), custom SVG icons, and polished cards.
- ⚡ **State Management with Provider**: Decoupled architecture using CartProvider, AuthProvider, FoodProvider, and ThemeProvider.

---

## 🌐 النظرة العامة باللغة العربية

تطبيق **SnakGo** هو منصة حديثة وسريعة لطلبات الوجبات السريعة والمشروبات والمقرمشات، مصممة بلغة **Flutter** وبإدارة حالات منظمة عبر **Provider**. يوفر التطبيق تجربة تسوق سلسة من تصفح المأكولات، إضافة العناصر للسلة، حساب التكلفة إلكترونياً، وتأكيد الطلبات.

### المميزات الرئيسية:
- 🍔 **قائمة وجبات متنوعة**: تصفح وجبات البرجر، البيتزا، المقرمشات، والمشروبات مع صور وأسعار واضحة.
- 🛒 **سلة تسوق تفاعلية**: تعديل الكميات، حساب الإجمالي تلقائياً، وحذف المنتجات بسهولة.
- 📦 **متابعة وتأكيد الطلبات**: شاشة تأكيد الطلب المزودة بالرسوم المتحركة وتاريخ الطلبات السابقة.
- 👤 **إدارة الحساب والتسجيل**: تسجيل الدخول، إنشاء حساب جديد، وإدارة البيانات الشخصية.
- 🌙 **نمط ليلي ونهاري جذاب**: دعم التبديل بين الثيم الفاتح والداكن لراحة العين أثناء التصفح.

---

## 🛠️ Architecture & Tech Stack

The application follows a modular, layer-separated structure using the **Provider** reactive state management pattern.

- **Framework**: [Flutter SDK](https://flutter.dev/) (Dart 3.x)
- **State Management**: [Provider](https://pub.dev/packages/provider) (ChangeNotifier / Consumer)
- **Networking**: http API Service integration
- **Storage**: shared_preferences
- **UI & Animations**:
  - Lottie Animations (lottie)
  - Google Fonts (google_fonts)
  - SVG Support (lutter_svg)
  - Cached Network Images (cached_network_image)

---

## 📁 Directory Structure

`	ext
snack_fastfood_app_fixed/
├── lib/
│   ├── main.dart                      # Application Entry Point & Provider Binding
│   ├── models/                        # Data Models (CartItem, FoodItem, User)
│   ├── providers/                     # State Controllers (Cart, Auth, Food, Theme)
│   ├── services/                      # API & Storage Services (ApiService, StorageService)
│   ├── theme/                         # Color Palette & App Theme Settings
│   ├── utils/                         # Image Presenters & Form Validators
│   ├── views/                         # UI Screens (Home, Cart, Details, Auth, Orders)
│   └── widgets/                       # Reusable Components (FoodCard, AppBackground, Loading)
├── assets/                            # Images, Icons, and Lottie Animations
├── pubspec.yaml                       # Dependencies & Assets Configuration
└── README.md                          # Professional Documentation
`

---

## 🚀 Getting Started & Installation

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (3.9.0 or higher)
- Android Studio / VS Code with Flutter extension
- Physical device or Emulator

### Installation Steps

1. **Clone the Repository**
   `ash
   git clone https://github.com/ENG-ayman10/SnakGo.git
   cd SnakGo
   `

2. **Install Dependencies**
   `ash
   flutter pub get
   `

3. **Run the Application**
   `ash
   flutter run
   `

---

## 📄 License

Distributed under the **MIT License**.

<p align="center">
  Developed with ❤️ by <b>ENG-ayman10</b>
</p>
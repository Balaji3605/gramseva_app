# 🌾 Gramseva+ – Smart Rural Healthcare System

Gramseva+ is an intelligent, scalable, and user-friendly **rural healthcare mobile application** built using Flutter and Firebase.
The application aims to **bridge the healthcare accessibility gap in rural and semi-urban regions** by enabling seamless interaction between patients and healthcare providers.

It provides a **digitized ecosystem** for appointment management, doctor consultation, and AI-assisted healthcare support — all in one platform.

---

## 🎯 Problem Statement

Rural areas often face:

* Limited access to qualified doctors
* Long waiting times for appointments
* Lack of awareness about basic health issues
* Poor digital healthcare infrastructure

**Gramseva+ addresses these challenges by providing a centralized digital solution.**

---

## 💡 Solution Overview

Gramseva+ enables:

* 📱 Easy access to doctors via mobile
* 📅 Efficient appointment booking system
* 🤖 AI-powered chatbot for preliminary guidance
* 👨‍⚕️ Doctor-side dashboard for managing patients
* 📊 Digital tracking of healthcare interactions

---

## 🚀 Key Features

### 👤 Patient Module

* 🔐 Secure Authentication using Firebase
* 🔍 Browse and view doctor profiles
* 📅 Book appointments instantly
* 📋 Track appointment status (Pending / Approved / Rejected)
* 🤖 AI Chatbot for basic medical queries
* 👤 Profile management system

---

### 👨‍⚕️ Doctor Module

* 🔑 Dedicated doctor login system
* 📊 Dashboard to manage all appointments
* ✅ Approve or ❌ reject patient requests
* 📅 Organized appointment handling

---

### 🤖 AI Support Module

* Basic symptom-based interaction
* Instant response system for user queries
* Reduces dependency on immediate doctor availability

---

## 🏗️ System Architecture

The application follows a **client-server architecture**:

* **Frontend:** Flutter (cross-platform mobile UI)
* **Backend:** Firebase services

  * Authentication → User management
  * Firestore → Real-time database
* **Data Flow:**
  User → App UI → Firebase → Doctor Dashboard → Response → User

---

## 🛠️ Technology Stack

| Layer     | Technology Used         |
| --------- | ----------------------- |
| Frontend  | Flutter (Dart)          |
| Backend   | Firebase                |
| Database  | Cloud Firestore         |
| Auth      | Firebase Authentication |
| UI Design | Material Design         |

---

## 📂 Project Structure

```
lib/
│── main.dart
│── firebase_options.dart
│
├── screens/
│   ├── login_screen.dart
│   ├── doctor_login_screen.dart
│   ├── home_screen.dart
│   ├── doctor_list_screen.dart
│   ├── appointment_booking_screen.dart
│   ├── my_appointments_screen.dart
│   ├── doctor_dashboard_screen.dart
│   ├── chatbot_screen.dart
│   ├── profile_screen.dart
│
├── widgets/
│   ├── app_header.dart
│   ├── app_logo.dart
```

---

## ⚙️ Installation & Setup Guide

### 🔧 Prerequisites

* Flutter SDK installed
* Android Studio / VS Code
* Firebase project configured

---

### 📥 Steps to Run

1. Clone the repository:

```
git clone https://github.com/sharvanineelam/gramseva_app.git
```

2. Navigate to project directory:

```
cd gramseva_app
```

3. Install dependencies:

```
flutter pub get
```

4. Run the application:

```
flutter run
```

---

## 🔐 Firebase Configuration

1. Create a Firebase project
2. Enable:

   * Authentication (Email/Google)
   * Cloud Firestore
3. Download and place:

```
android/app/google-services.json
```

---

## 📊 Functional Workflow

1. User logs in (Firebase Authentication)
2. Role is identified (Patient / Doctor)
3. Patient books appointment
4. Data stored in Firestore
5. Doctor views request in dashboard
6. Doctor approves/rejects
7. Status updated in real-time

---

## 📸 Screenshots



---

## ⚠️ Limitations

* No real-time video consultation (yet)
* Limited AI chatbot capabilities
* Requires internet connectivity

---

## 🔮 Future Enhancements

* 🎥 Video Call Consultation (WebRTC integration)
* ⏰ Time Slot Based Smart Booking
* 🔔 Push Notifications (Firebase Cloud Messaging)
* 🌍 Multi-language support (Telugu, Hindi, etc.)
* 🧠 Advanced AI health analysis
* 🚑 Emergency services integration
* 📍 Location-based doctor recommendations

---

## 📈 Impact

Gramseva+ has the potential to:

* Improve rural healthcare accessibility
* Reduce unnecessary hospital visits
* Enable faster medical assistance
* Digitize healthcare systems in remote areas

---

## 👩‍💻 Developed By

**Sharvani Neelam, Rachana Gandla, Saithanushka Nallaparedyy and Balaji Reddy Methuku**

---

## 📄 License

This project is developed for academic and educational purposes.

---

## ⭐ Acknowledgement

If you found this project useful, consider giving it a ⭐ on GitHub!

---

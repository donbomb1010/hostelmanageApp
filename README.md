# Hostel Management App 🏨

A comprehensive Flutter application for managing hostel operations. This app includes both a user interface for hostel residents and an admin panel for hostel managers. Integrated with Firebase for real-time data sync, authentication, and backend services.

## Features ✨

### For Users (Residents)
- **Authentication:** Secure login and registration.
- **Room Booking:** Browse available rooms and book them directly from the app.
- **Payment & Receipts:** Pay fines and hostel fees seamlessly and generate receipts.
- **Complaints & Support:** Register complaints, contact support, and track issue resolution.
- **Visitor Management:** Add and manage details for guests and visitors.
- **Notices & Rules:** Stay updated with the latest hostel notices, rules, and mess schedules.

### For Admins
- **Dashboard Overview:** Monitor key hostel metrics.
- **User Management:** Oversee residents, visitors, and complaints.
- **Notice Management:** Broadcast notices and rules to all residents.

## Tech Stack 🛠️

- **Framework:** [Flutter](https://flutter.dev/) (Dart)
- **Backend:** [Firebase](https://firebase.google.com/) (Authentication, Firestore, etc.)
- **Platforms Supported:** Android, iOS, Web, Windows, macOS, Linux

## Getting Started 🚀

### Prerequisites

- Flutter SDK: [Install Flutter](https://docs.flutter.dev/get-started/install)
- Firebase Account (for backend setup)

### Installation

1. **Clone the repository:**
   ```bash
   git clone https://github.com/donbomb1010/hostelmanageApp.git
   ```
2. **Navigate to the project directory:**
   ```bash
   cd hostelmanageApp
   ```
3. **Get Flutter dependencies:**
   ```bash
   flutter pub get
   ```
4. **Set up Firebase:**
   - Configure Firebase for this project using the [FlutterFire CLI](https://firebase.flutter.dev/docs/cli/).
   - Or, ensure you have the correct `google-services.json` (Android) / `GoogleService-Info.plist` (iOS) configured in their respective directories.
   
5. **Run the App:**
   ```bash
   flutter run
   ```

## Folder Structure 📂

- `lib/`: Contains the main Dart code for the application.
  - `splashscreens/`: Initial loading and onboarding screens.
  - `userscreens/`: Screens related to user (resident) flows (booking, payment, notices).
  - `adminpanel/`: Screens for hostel administrators.
- `android/` & `ios/` & `web/`: Platform-specific code.

## App Architecture

The app uses `RootScreen` as the initial launch point, which determines whether to show the User Dashboard, Admin Panel, or Authentication flow based on the current user state. The theme includes clean, modern UI with a focus on usability, leveraging Material 3 guidelines.

## License

This project is open-sourced under the MIT License.

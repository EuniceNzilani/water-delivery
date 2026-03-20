# 💧 Water Delivery App

A Flutter mobile application for water delivery drivers to manage and track delivery requests with SMS notification capabilities.

## 📱 Features

- **Driver Authentication** - Secure login portal for delivery drivers
- **Delivery Management** - View and manage pending and completed deliveries
- **Real-time Status Updates** - Track delivery status (pending/delivered)
- **SMS Notifications** - Automatic SMS confirmation sent to customers upon delivery
- **Dashboard Statistics** - Quick overview of pending and delivered orders
- **Undo Functionality** - Ability to revert delivery status if marked by mistake

## 📸 Screenshots

<img src="screenshots/water1.jpeg" width="300" alt="Login Screen">
<img src="screenshots/water2.jpeg" width="300" alt="Delivery List">
<img src="screenshots/water3.jpeg" width="300" alt="Success Dialog">

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (3.0 or higher)
- Dart SDK (2.17 or higher)
- Android Studio / Xcode (for mobile development)
- A code editor (VS Code, Android Studio, or IntelliJ)

### Installation

1. **Clone the repository**
   ```bash
   git clone (https://github.com/EuniceNzilani/water-delivery)
   cd water-delivery-app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

## 🎯 Usage

### Login
- Use any valid email address and a password with at least 6 characters
- This is a demo app, so authentication is simulated

### Managing Deliveries

1. **View Deliveries** - See all pending and completed deliveries on the main screen
2. **Mark as Delivered** - Click the "Mark as Delivered & Send SMS" button on any pending delivery
3. **Confirm Delivery** - Review the confirmation dialog and click "Confirm"
4. **SMS Notification** - An SMS is automatically sent to the customer
5. **Success Confirmation** - A success popup appears confirming the SMS was sent

### Dashboard Features

- **Pending Count** - Orange card showing number of pending deliveries
- **Delivered Count** - Green card showing number of completed deliveries
- **Undo Option** - Use the "Undo" button in the snackbar to revert status

## 📂 Project Structure

```
lib/
├── main.dart              # Main application entry point
├── SMSService             # SMS notification service
├── LoginScreen            # Driver authentication screen
├── DeliveryListScreen     # Main delivery management screen
└── Models
    └── DeliveryRequest    # Delivery data model
```

## 🔧 Configuration

### SMS Integration

The app currently uses a simulated SMS service. To integrate with a real SMS provider:

1. Replace the `SMSService.sendSMS()` method with your SMS API integration
2. Popular SMS providers for Kenya:
   - Africa's Talking
   - Twilio
   - AWS SNS
   - Firebase Cloud Messaging

### Customization

**Branding**
- Update the app name in `MaterialApp` title
- Change the primary color in `ThemeData`
- Modify the SMS message template in `SMSService.createDeliveryMessage()`

**Sample Data**
- Edit the `_deliveries` list in `DeliveryListScreen` to add/modify sample deliveries
- Update customer names, locations, and phone numbers as needed

## 🛠️ Built With

- **Flutter** - UI framework
- **Material Design 3** - Design system
- **Dart** - Programming language

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
    http: ^1.1.0
    cupertino_icons: ^1.0.8
```

## 🔐 Security Notes

- This is a demo application with simulated authentication
- For production use, implement proper authentication (Firebase Auth, JWT, OAuth)
- Secure API keys and sensitive data using environment variables
- Implement proper error handling and validation



## 📝 License

This project is licensed under the MIT License - see the LICENSE file for details.


## 📧 Contact

For questions or support, please contacteunicenzilani881@gmail.com


**Made with ❤️ for water delivery drivers**


## 🚀 Push to GitHub

Follow these steps to push this repository to GitHub (replace `USERNAME/REPO` with your GitHub repo):

```bash
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/USERNAME/REPO.git
git push -u origin main
```

If you already have a remote, update the `remote` URL and push the current branch:

```bash
git remote set-url origin https://github.com/USERNAME/REPO.git
git push -u origin main
```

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
   git clone <your-repository-url>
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
  # Add any additional dependencies here
```

## 🔐 Security Notes

- This is a demo application with simulated authentication
- For production use, implement proper authentication (Firebase Auth, JWT, OAuth)
- Secure API keys and sensitive data using environment variables
- Implement proper error handling and validation

## 🚀 Future Enhancements

- [ ] Real backend integration
- [ ] GPS tracking for drivers
- [ ] Route optimization
- [ ] Real-time delivery updates
- [ ] Customer rating system
- [ ] Payment integration
- [ ] Push notifications
- [ ] Delivery history and analytics
- [ ] Multi-language support

## 📝 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 👥 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the project
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📧 Contact

For questions or support, please contact your development team.

## 🙏 Acknowledgments

- Flutter team for the amazing framework
- Material Design team for design guidelines
- All contributors and testers

---

**Made with ❤️ for water delivery drivers**
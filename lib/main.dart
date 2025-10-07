import 'package:flutter/material.dart';

void main() {
  runApp(const WaterDeliveryApp());
}

class WaterDeliveryApp extends StatelessWidget {
  const WaterDeliveryApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Water Delivery',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: true),
      home: const LoginScreen(),
    );
  }
}

// SMS Service
class SMSService {
  static Future<Map<String, dynamic>> sendSMS({
    required String phoneNumber,
    required String message,
  }) async {
    // Simulate sending SMS with a delay
    await Future.delayed(const Duration(seconds: 1));

    print('📱 SMS Sent');
    print('To: $phoneNumber');
    print('Message: $message');

    return {'success': true, 'message': 'SMS sent successfully'};
  }

  static String createDeliveryMessage(String orderId, String customerName) {
    return 'Hello $customerName! Your water delivery order #$orderId has been delivered successfully. Thank you! - AquaFlow';
  }
}

// Login Screen
class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleLogin() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);

      await Future.delayed(const Duration(seconds: 1));

      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => const DeliveryListScreen()),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(Icons.water_drop, size: 80, color: Colors.blue[700]),
                  const SizedBox(height: 16),
                  Text(
                    'Water Delivery',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue[700],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Driver Portal',
                    textAlign: TextAlign.center,
                    style: Theme.of(
                      context,
                    ).textTheme.titleMedium?.copyWith(color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 48),
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: 'Email',
                      prefixIcon: const Icon(Icons.email),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email';
                      }
                      if (!value.contains('@')) {
                        return 'Please enter a valid email';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _passwordController,
                    obscureText: _obscurePassword,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      prefixIcon: const Icon(Icons.lock),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility
                              : Icons.visibility_off,
                        ),
                        onPressed: () {
                          setState(() => _obscurePassword = !_obscurePassword);
                        },
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password';
                      }
                      if (value.length < 6) {
                        return 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: _isLoading ? null : _handleLogin,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    child:
                        _isLoading
                            ? const SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                            : const Text(
                              'Login',
                              style: TextStyle(fontSize: 16),
                            ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Demo: Use any email and password (6+ chars)',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey[600], fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Data Model
class DeliveryRequest {
  final String id;
  final String customerName;
  final String location;
  final String phoneNumber;
  final int bottleCount;
  final DateTime orderDate;
  String status;

  DeliveryRequest({
    required this.id,
    required this.customerName,
    required this.location,
    required this.phoneNumber,
    required this.bottleCount,
    required this.orderDate,
    this.status = 'pending',
  });
}

// Delivery List Screen
class DeliveryListScreen extends StatefulWidget {
  const DeliveryListScreen({Key? key}) : super(key: key);

  @override
  State<DeliveryListScreen> createState() => _DeliveryListScreenState();
}

class _DeliveryListScreenState extends State<DeliveryListScreen> {
  final List<DeliveryRequest> _deliveries = [
    DeliveryRequest(
      id: '001',
      customerName: 'John Kamau',
      location: 'Westlands, Nairobi',
      phoneNumber: '+254794846559',
      bottleCount: 3,
      orderDate: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    DeliveryRequest(
      id: '002',
      customerName: 'Mary Wanjiku',
      location: 'Karen, Nairobi',
      phoneNumber: '+254713401034',
      bottleCount: 5,
      orderDate: DateTime.now().subtract(const Duration(hours: 1)),
    ),
    DeliveryRequest(
      id: '003',
      customerName: 'Peter Omondi',
      location: 'Kilimani, Nairobi',
      phoneNumber: '+254110701610',
      bottleCount: 2,
      orderDate: DateTime.now().subtract(const Duration(minutes: 30)),
    ),
    DeliveryRequest(
      id: '004',
      customerName: 'Grace Njeri',
      location: 'Lavington, Nairobi',
      phoneNumber: '+254793002907',
      bottleCount: 4,
      orderDate: DateTime.now().subtract(const Duration(minutes: 15)),
    ),
  ];

  int get _pendingCount =>
      _deliveries.where((d) => d.status == 'pending').length;
  int get _deliveredCount =>
      _deliveries.where((d) => d.status == 'delivered').length;

  Future<void> _markAsDelivered(DeliveryRequest delivery) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder:
          (context) => AlertDialog(
            title: const Text('Confirm Delivery'),
            content: Text(
              'Mark order for ${delivery.customerName} as delivered?\n\nAn SMS notification will be sent to ${delivery.phoneNumber}',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(context, true),
                child: const Text('Confirm'),
              ),
            ],
          ),
    );

    if (confirmed == true) {
      // Show loading
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CircularProgressIndicator()),
      );

      // Send SMS
      final message = SMSService.createDeliveryMessage(
        delivery.id,
        delivery.customerName,
      );

      final result = await SMSService.sendSMS(
        phoneNumber: delivery.phoneNumber,
        message: message,
      );

      // Close loading dialog
      if (mounted) Navigator.pop(context);

      // Update status
      setState(() {
        delivery.status = 'delivered';
      });

      // Show success popup
      if (mounted) {
        showDialog(
          context: context,
          builder:
              (context) => AlertDialog(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                title: Row(
                  children: [
                    Icon(Icons.check_circle, color: Colors.green, size: 32),
                    const SizedBox(width: 12),
                    const Text('Success!'),
                  ],
                ),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Message sent successfully!',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Delivery confirmation SMS has been sent to:',
                      style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      delivery.phoneNumber,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('OK'),
                  ),
                ],
              ),
        );

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Order ${delivery.id} marked as delivered'),
            backgroundColor: Colors.green,
            action: SnackBarAction(
              label: 'Undo',
              textColor: Colors.white,
              onPressed: () {
                setState(() {
                  delivery.status = 'pending';
                });
              },
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final pendingDeliveries =
        _deliveries.where((d) => d.status == 'pending').toList();
    final completedDeliveries =
        _deliveries.where((d) => d.status == 'delivered').toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Delivery Requests'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.blue[50],
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _StatCard(
                  label: 'Pending',
                  value: _pendingCount.toString(),
                  icon: Icons.pending_actions,
                  color: Colors.orange,
                ),
                _StatCard(
                  label: 'Delivered',
                  value: _deliveredCount.toString(),
                  icon: Icons.check_circle,
                  color: Colors.green,
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                if (pendingDeliveries.isNotEmpty) ...[
                  Text(
                    'Pending Deliveries',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...pendingDeliveries.map(
                    (delivery) => _DeliveryCard(
                      delivery: delivery,
                      onMarkDelivered: () => _markAsDelivered(delivery),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
                if (completedDeliveries.isNotEmpty) ...[
                  Text(
                    'Completed Deliveries',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...completedDeliveries.map(
                    (delivery) => _DeliveryCard(
                      delivery: delivery,
                      onMarkDelivered: null,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Stat Card Widget
class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const _StatCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
        ],
      ),
    );
  }
}

// Delivery Card Widget
class _DeliveryCard extends StatelessWidget {
  final DeliveryRequest delivery;
  final VoidCallback? onMarkDelivered;

  const _DeliveryCard({required this.delivery, this.onMarkDelivered});

  @override
  Widget build(BuildContext context) {
    final isDelivered = delivery.status == 'delivered';

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Order #${delivery.id}',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.grey[700],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: isDelivered ? Colors.green[100] : Colors.orange[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    isDelivered ? 'Delivered' : 'Pending',
                    style: TextStyle(
                      color:
                          isDelivered ? Colors.green[700] : Colors.orange[700],
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Icon(Icons.person, size: 20, color: Colors.blue),
                const SizedBox(width: 8),
                Text(
                  delivery.customerName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.location_on, size: 20, color: Colors.red),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    delivery.location,
                    style: TextStyle(color: Colors.grey[700]),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.phone, size: 20, color: Colors.green),
                const SizedBox(width: 8),
                Text(
                  delivery.phoneNumber,
                  style: TextStyle(color: Colors.grey[700]),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.water_drop, size: 20, color: Colors.blue),
                const SizedBox(width: 8),
                Text(
                  '${delivery.bottleCount} bottles',
                  style: TextStyle(color: Colors.grey[700]),
                ),
              ],
            ),
            if (onMarkDelivered != null) ...[
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: onMarkDelivered,
                  icon: const Icon(Icons.check),
                  label: const Text('Mark as Delivered & Send SMS'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

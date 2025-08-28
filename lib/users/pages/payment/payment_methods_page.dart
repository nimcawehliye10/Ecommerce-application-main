import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ecommerce_app/users/controllers/payment_provider.dart';
import 'payment_form_page.dart';

class PaymentMethodsPage extends StatelessWidget {
  const PaymentMethodsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final paymentProvider = Provider.of<PaymentProvider>(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'PAYMENT',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Test mode toggle
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.amber.shade100,
            child: Row(
              children: [
                const Icon(Icons.warning, color: Colors.amber),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'Test Mode: Toggle to simulate payment failures',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Switch(
                  value: paymentProvider.simulateFailure,
                  onChanged: (value) {
                    paymentProvider.toggleSimulateFailure();
                  },
                  activeColor: Colors.red,
                ),
              ],
            ),
          ),
          
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildPaymentTile(
                  context: context,
                  title: "EVC PLUS",
                  subtitle: "HORMUUD TELECOM",
                  color: Colors.green,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const PaymentFormPage(
                        paymentMethod: "EVC PLUS",
                      )),
                    );
                  },
                ),
                const SizedBox(height: 12),
                _buildPaymentTile(
                  context: context,
                  title: "Jeeb",
                  subtitle: "SOMNET TELECOM",
                  color: Colors.blue,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const PaymentFormPage(
                        paymentMethod: "Jeeb",
                      )),
                    );
                  },
                ),
                const SizedBox(height: 12),
                _buildPaymentTile(
                  context: context,
                  title: "eDahab",
                  subtitle: "SOMTEL TELECOM",
                  color: Colors.amber,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const PaymentFormPage(
                        paymentMethod: "eDahab",
                      )),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentTile({
    required BuildContext context,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      elevation: 2,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        tileColor: Colors.white,
        leading: CircleAvatar(
          backgroundColor: color,
          radius: 20,
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        onTap: onTap,
      ),
    );
  }
}

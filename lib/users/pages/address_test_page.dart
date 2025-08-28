import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/address_provider.dart';
import '../../service/StorageService.dart';

class AddressTestPage extends StatefulWidget {
  const AddressTestPage({super.key});

  @override
  State<AddressTestPage> createState() => _AddressTestPageState();
}

class _AddressTestPageState extends State<AddressTestPage> {
  String? userId;
  String? userInfo;

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final data = await StorageService.getUserData();
    setState(() {
      userId = data['id'];
      userInfo = 'User ID: ${data['id']}\nLogin: ${data['isLogin']}\nName: ${data['fullname']}';
    });
  }

  Future<void> _testAddAddress() async {
    if (userId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('User not logged in'), backgroundColor: Colors.red),
      );
      return;
    }

    final addressProvider = Provider.of<AddressProvider>(context, listen: false);
    
    final testAddress = {
      'userId': userId,
      'street': 'Test Street 123',
      'zipCode': '12345',
      'city': 'Mogadishu',
      'state': 'Banaadir',
      'country': 'Somalia',
      'isDefault': true,
    };

    print('Testing address creation with data: $testAddress');
    
    final success = await addressProvider.addAddress(testAddress);
    
    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Test address added successfully!'), backgroundColor: Colors.green),
      );
      await addressProvider.fetchCurrentUserAddresses();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to add test address: ${addressProvider.errorMessage}'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Address Test'),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('User Information:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text(userInfo ?? 'Loading...'),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _testAddAddress,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Test Add Address', style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                final addressProvider = Provider.of<AddressProvider>(context, listen: false);
                await addressProvider.fetchCurrentUserAddresses();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Addresses refreshed'), backgroundColor: Colors.blue),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Refresh Addresses', style: TextStyle(color: Colors.white)),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: Consumer<AddressProvider>(
                builder: (context, addressProvider, _) {
                  if (addressProvider.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  
                  if (addressProvider.errorMessage != null) {
                    return Card(
                      color: Colors.red.shade50,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text('Error:', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                            Text(addressProvider.errorMessage!),
                          ],
                        ),
                      ),
                    );
                  }
                  
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Addresses (${addressProvider.addresses.length}):', 
                           style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 10),
                      Expanded(
                        child: ListView.builder(
                          itemCount: addressProvider.addresses.length,
                          itemBuilder: (context, index) {
                            final address = addressProvider.addresses[index];
                            return Card(
                              child: ListTile(
                                title: Text(address.street),
                                subtitle: Text('${address.city}, ${address.state} ${address.zipCode}'),
                                trailing: address.isDefault 
                                  ? const Icon(Icons.star, color: Colors.amber)
                                  : null,
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
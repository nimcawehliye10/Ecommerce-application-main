import 'package:flutter/material.dart';

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Notifications"),
        centerTitle: true,
        foregroundColor: Colors.white,
        backgroundColor: const Color(0xff531D96),
      ),
      body: ListView(
        padding: const EdgeInsets.all(12),
        children: const [
          NotificationTile(
            title: "Order Confirmed",
            subtitle:
                "Your order #123456 has been confirmed and is now being processed. Thank you for shopping with us.",
            dateTime: "12:30 PM\nJul 14",
          ),
          SizedBox(height: 10),
          NotificationTile(
            title: "Delivery Update",
            subtitle:
                "Your package is out for delivery. It will arrive between 3:00 PM and 6:00 PM today.",
            dateTime: "10:45 AM\nJul 14",
          ),
          SizedBox(height: 10),
          NotificationTile(
            title: "New Promotion",
            subtitle:
                "Check out our new 50% off summer sale! Only valid this weekend. Don’t miss it!",
            dateTime: "Yesterday\nJul 13",
          ),
        ],
      ),
    );
  }
}

class NotificationTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String dateTime;

  const NotificationTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.dateTime,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 5,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(fontSize: 14),
        ),
        trailing: Text(
          dateTime,
          style: const TextStyle(fontSize: 12, color: Colors.grey),
          textAlign: TextAlign.right,
        ),
      ),
    );
  }
}

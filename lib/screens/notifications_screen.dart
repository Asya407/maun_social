import 'package:flutter/material.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bildirimler"),
        centerTitle: true,
      ),
      body: ListView(
        children: const [
          NotificationTile(
            icon: Icons.favorite,
            color: Colors.red,
            text: "Ali gönderini beğendi",
            time: "5 dk önce",
          ),
          NotificationTile(
            icon: Icons.comment,
            color: Colors.blue,
            text: "Ayşe gönderine yorum yaptı",
            time: "20 dk önce",
          ),
          NotificationTile(
            icon: Icons.person_add,
            color: Colors.green,
            text: "Mehmet seni takip etmeye başladı",
            time: "1 saat önce",
          ),
        ],
      ),
    );
  }
}

class NotificationTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String text;
  final String time;

  const NotificationTile({
    super.key,
    required this.icon,
    required this.color,
    required this.text,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: color.withValues(alpha: 0.15),
        child: Icon(icon, color: color),
      ),
      title: Text(text),
      subtitle: Text(
        time,
        style: const TextStyle(fontSize: 12),
      ),
    );
  }
}

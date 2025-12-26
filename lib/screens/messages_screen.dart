import 'package:flutter/material.dart';
import 'chat_screen.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final chats = [
      {"name": "MAUN Haber", "last": "Yeni duyuru paylaşıldı", "time": "14:10"},
      {"name": "Mobil Kulübü", "last": "Toplantı 17:00", "time": "13:42"},
      {"name": "Sınıf Grubu", "last": "Ödev teslim ne zaman?", "time": "12:05"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Mesajlar"),
        centerTitle: true,
      ),
      body: ListView.separated(
        itemCount: chats.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final c = chats[index];
          return ListTile(
            leading: const CircleAvatar(child: Icon(Icons.person)),
            title: Text(c["name"]!),
            subtitle: Text(c["last"]!),
            trailing: Text(
              c["time"]!,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ChatScreen(title: c["name"]!),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

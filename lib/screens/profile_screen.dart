import 'package:flutter/material.dart';
import '../widgets/post_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Profil"),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_vert),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),

            // PROFİL FOTO
            const CircleAvatar(
              radius: 50,
              child: Icon(Icons.person, size: 50),
            ),

            const SizedBox(height: 10),

            // KULLANICI ADI
            const Text(
              "Asya Değer",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 4),

            // BÖLÜM
            const Text(
              "Muş Alparslan Üniversitesi • Bilgisayar Müh.",
              style: TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 20),

            // İSTATİSTİKLER
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                _ProfileStat(title: "Gönderi", value: "12"),
                _ProfileStat(title: "Takipçi", value: "340"),
                _ProfileStat(title: "Takip", value: "180"),
              ],
            ),

            const SizedBox(height: 16),

            // BUTONLAR
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {},
                      child: const Text("Profili Düzenle"),
                    ),
                  ),
                  const SizedBox(width: 10),
                  OutlinedButton(
                    onPressed: () {},
                    child: const Icon(Icons.share_outlined),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            const Divider(height: 1),

            // "HENÜZ GÖNDERİ YOK" yerine örnek postlar
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 3,
              itemBuilder: (context, index) {
                return PostCard(
                  username: "Asya Değer",
                  time: "${index + 1} gün önce",
                  content: "Bu benim profilimden paylaştığım gönderi.",
                  imageUrl: "https://picsum.photos/800/800?${90 + index}",
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileStat extends StatelessWidget {
  final String title;
  final String value;

  const _ProfileStat({
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          title,
          style: const TextStyle(color: Colors.grey),
        ),
      ],
    );
  }
}

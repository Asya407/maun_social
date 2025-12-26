import 'package:flutter/material.dart';
import '../widgets/post_card.dart';
import '../data/models/post_model.dart';
import '../widgets/story_bubble.dart';
import 'messages_screen.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key});

  @override
  FeedScreenState createState() => FeedScreenState();
}

class FeedScreenState extends State<FeedScreen> {
  final List<PostModel> _posts = [
    PostModel(
      username: "Davut Kaya",
      time: "21 gün önce",
      content: "Paylaşıldı",
      imageUrl: "https://picsum.photos/800/800?1",
    ),
    PostModel(
      username: "MAUN Öğrencisi 2",
      time: "3 saat önce",
      content: "Flutter ile MAUN sosyal medya uygulaması geliştiriyoruz.",
      imageUrl: "https://picsum.photos/800/800?2",
    ),
  ];

  // MainScreen + butonundan çağrılır
  void addPost(String content) {
    setState(() {
      _posts.insert(
        0,
        PostModel(
          username: "Asya",
          time: "şimdi",
          content: content,
          imageUrl:
              "https://picsum.photos/800/800?${DateTime.now().millisecondsSinceEpoch}",
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final stories = [
      {"name": "Harun Ekinci", "img": "https://picsum.photos/200/200?11"},
      {"name": "Davut Kaya", "img": "https://picsum.photos/200/200?12"},
      {"name": "Deniz Çelik", "img": "https://picsum.photos/200/200?13"},
      {"name": "MAUN", "img": "https://picsum.photos/200/200?14"},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("MezunInsta"),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.chat_bubble_outline),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const MessagesScreen()),
              );
            },
          ),
        ],
      ),
      body: ListView(
        children: [
          // STORY SATIRI
          SizedBox(
            height: 118,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              scrollDirection: Axis.horizontal,
              itemCount: stories.length,
              separatorBuilder: (context, index) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final s = stories[index];
                return StoryBubble(name: s["name"]!, imageUrl: s["img"]!);
              },
            ),
          ),
          const Divider(height: 1),

          // POSTLAR
          ..._posts.map((p) {
            return PostCard(
              username: p.username,
              time: p.time,
              content: p.content,
              imageUrl: p.imageUrl,
            );
          }),
        ],
      ),
    );
  }
}

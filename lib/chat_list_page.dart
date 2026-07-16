import 'package:flutter/material.dart';

import 'login_page.dart';

class ChatItem {
  const ChatItem({
    required this.name,
    required this.lastMessage,
    required this.time,
    required this.avatarColor,
  });

  final String name;
  final String lastMessage;
  final String time;
  final Color avatarColor;
}

const List<ChatItem> chatItems = [
  ChatItem(
    name: 'Rodrick',
    lastMessage: 'Halo, jangan lupa kumpul tugas UAS ya!',
    time: '09:41',
    avatarColor: Colors.deepPurple,
  ),
  ChatItem(
    name: 'Bu Dosen Pemrograman Mobile',
    lastMessage: 'Revisi listview-nya sudah bagus, lanjutkan.',
    time: '08:15',
    avatarColor: Colors.teal,
  ),
  ChatItem(
    name: 'Kelompok UAS PM',
    lastMessage: 'Oke, aku push ke repo dulu.',
    time: 'Kemarin',
    avatarColor: Colors.orange,
  ),
  ChatItem(
    name: 'Admin Lab Komputer',
    lastMessage: 'Lab dibuka jam 8 pagi besok.',
    time: 'Senin',
    avatarColor: Colors.blue,
  ),
];

class ChatListPage extends StatelessWidget {
  const ChatListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chats'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.separated(
        itemCount: chatItems.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final item = chatItems[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundColor: item.avatarColor,
              foregroundColor: Colors.white,
              child: Text(item.name.characters.first.toUpperCase()),
            ),
            title: Text(item.name),
            subtitle: Text(
              item.lastMessage,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            trailing: Text(
              item.time,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => LoginPage(name: item.name),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

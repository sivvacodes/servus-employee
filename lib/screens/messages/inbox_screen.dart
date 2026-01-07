import 'package:flutter/material.dart';

class MessagesInboxScreen extends StatelessWidget {
  const MessagesInboxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          const ListTile(
            leading: CircleAvatar(
              child: Icon(Icons.groups),
            ),
            title: Text('Team Chat'),
            subtitle: Text('John: Meeting at 3 PM'),
            trailing: Chip(label: Text('3')),
          ),
          ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.blue,
              child: Text('SJ', style: TextStyle(color: Colors.white)),
            ),
            title: const Text('Sarah Jenkins'),
            subtitle: const Text('Thanks for the quick service!'),
            trailing: Text('2d', style: TextStyle(color: Colors.grey[600])),
            onTap: () {
              // Navigate to chat
            },
          ),
          ListTile(
            leading: const CircleAvatar(
              backgroundColor: Colors.green,
              child: Text('MR', style: TextStyle(color: Colors.white)),
            ),
            title: const Text('Mike Ross'),
            subtitle: const Text('When is the next available slot?'),
            trailing: Text('1w', style: TextStyle(color: Colors.grey[600])),
            onTap: () {
              // Navigate to chat
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Start new conversation
        },
        child: const Icon(Icons.message),
      ),
    );
  }
}
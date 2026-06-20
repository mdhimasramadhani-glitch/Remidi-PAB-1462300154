import 'package:flutter/material.dart';
class NotificationPage extends StatelessWidget {
  const NotificationPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: ListView.builder(
        itemCount: 5, // Dummy data
        itemBuilder: (context, index) => ListTile(
          leading: const Icon(Icons.notifications),
          title: Text('Pemberitahuan Berita #$index'),
          subtitle: const Text('Berita terbaru tentang luar angkasa telah rilis.'),
        ),
      ),
    );
  }
}
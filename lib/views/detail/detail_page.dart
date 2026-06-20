import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../models/article_model.dart';

class DetailPage extends StatelessWidget {
  final Article article;
  const DetailPage({Key? key, required this.article}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () async {
              await FirebaseFirestore.instance.collection('favorites').doc(article.id.toString()).set({
                'id': article.id,
                'title': article.title,
              });
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Disimpan ke Favorit!')));
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Perbaikan Gambar Detail
            Image.network(
              article.imageUrl, 
              width: double.infinity, 
              height: 250, 
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 250, 
                width: double.infinity, 
                color: Colors.grey[300],
                child: const Icon(Icons.broken_image, size: 50, color: Colors.grey),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(article.title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text("Publisher: ${article.newsSite}", style: const TextStyle(color: Colors.grey)),
                  const SizedBox(height: 16),
                  Text(article.summary, style: const TextStyle(fontSize: 16)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
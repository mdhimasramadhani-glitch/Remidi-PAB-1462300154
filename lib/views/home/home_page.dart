import 'package:flutter/material.dart';
import '../../models/article_model.dart';
import '../../services/api_service.dart';
import '../detail/detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<Article>> _articles;

  @override
  void initState() {
    super.initState();
    _articles = ApiService().fetchArticles();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SpaceNews Core')),
      body: FutureBuilder<List<Article>>(
        future: _articles,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) return const Center(child: CircularProgressIndicator());
          if (snapshot.hasError) return Center(child: Text('Error: ${snapshot.error}'));
          if (!snapshot.hasData || snapshot.data!.isEmpty) return const Center(child: Text('Kosong'));

          final articles = snapshot.data!;
          final headline = articles[0];

          return ListView(
            children: [
              // 1. Perbaikan Gambar Headline
              GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPage(article: headline))),
                child: Image.network(
                  headline.imageUrl, 
                  height: 200, 
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: 200,
                    color: Colors.grey[300],
                    child: const Icon(Icons.broken_image, size: 50, color: Colors.grey),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(headline.title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              const Divider(),
              // 2. Perbaikan Gambar di ListTile (Biang kerok crash)
              ...articles.skip(1).map((article) => ListTile(
                leading: SizedBox(
                  width: 80,
                  height: 60, // Wajib dikasih height dan width biar ListTile gak kebingungan
                  child: Image.network(
                    article.imageUrl, 
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: Colors.grey[300],
                      child: const Icon(Icons.broken_image, color: Colors.grey),
                    ),
                  ),
                ),
                title: Text(article.title, maxLines: 2),
                subtitle: Text(article.newsSite),
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetailPage(article: article))),
              )).toList(),
            ],
          );
        },
      ),
    );
  }
}
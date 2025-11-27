import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/artikel.dart';
import '../service/services_api.dart';

class DetailPage extends StatefulWidget {
  const DetailPage({super.key});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  late Future<Article> _futureDetail;
  late String _menuType;
  late int _id;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final args = ModalRoute.of(context)!.settings.arguments as Map;
    _menuType = args['menuType']; 
    _id = args['id']; 

    _futureDetail = ApiService.fetchDetail(_menuType, _id);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
      backgroundColor: Colors.blue,
      title: const Text("Detail", 
      style: const TextStyle(
      color: Colors.white, fontWeight: FontWeight.bold,)
      ),
      ),
      body: FutureBuilder<Article>(
        future: _futureDetail,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Gagal memuat detail: ${snapshot.error}"));
          } else if (!snapshot.hasData) {
            return const Center(child: Text("Detail tidak tersedia"));
          }

          final item = snapshot.data!;
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (item.imageUrl.isNotEmpty)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Image.network(
                      item.imageUrl,
                      fit: BoxFit.cover,
                    ),
                  ),
                const SizedBox(height: 20),

                Text(
                  item.title,
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),

                Text(
                  "By: ${item.author}",
                  style: TextStyle(color: Colors.grey[600]),
                ),
                const SizedBox(height: 6),

                Text(
                  "Published: ${item.publishedAt.substring(0, 10)}",
                  style: TextStyle(color: Colors.grey[600]),
                ),
                const SizedBox(height: 6),

                Text(
                  "Updated: ${item.updateAt.substring(0, 10)}",
                  style: TextStyle(color: Colors.grey[600]),
                ),
                const SizedBox(height: 20),

                Text(
                  item.summary,
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 80),
              ],
            ),
          );
        },
      ),

      floatingActionButton: FutureBuilder<Article>(
        future: _futureDetail,
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const SizedBox();
          final item = snapshot.data!;

          return FloatingActionButton.extended(
            onPressed: () async {
              final uri = Uri.parse(item.url);
              if (await canLaunchUrl(uri)) {
                launchUrl(uri, mode: LaunchMode.externalApplication);
              }
            },
            icon: const Icon(Icons.public),
            label: const Text("Buka Website"),
          );
        },
      ),
    );
  }
}

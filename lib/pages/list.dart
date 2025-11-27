import 'package:flutter/material.dart';
import '../models/artikel.dart';
import '../service/services_api.dart';

class ListPage extends StatefulWidget {
  const ListPage({super.key});

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  late Future<List<Article>> _futureItems;
  String? _menuType;
  String _title = 'List Data';

  @override
  void initState() {
    super.initState();
    _futureItems = Future.value([]); 
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final menuTypeArg = ModalRoute.of(context)!.settings.arguments as String;
    _menuType = menuTypeArg;

    if (_menuType == 'articles') {
      _title = 'Berita Terkini';
    } else if (_menuType == 'blogs') {
      _title = 'Blog Terbaru';
    } else if (_menuType == 'reports') {
      _title = 'Laporan Terbaru';
    }

    _futureItems = ApiService.fetchList(_menuType!);

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(_title, 
        style: const TextStyle(
        color: Colors.white, fontWeight: FontWeight.bold,)
      ),
      ),
      body: FutureBuilder<List<Article>>(
        future: _futureItems,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error memuat data: ${snapshot.error}'));
          } else if (snapshot.hasData && snapshot.data!.isNotEmpty) {
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) =>
                  _buildArticleCard(snapshot.data![index]),
            );
          }
          return const Center(child: Text('Tidak ada item yang tersedia.'));
        },
      ),
    );
  }

  Widget _buildArticleCard(Article item) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 4,
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(
            context,
            '/detail',
            arguments: {
              'menuType': _menuType,
              'id': item.id,
            },
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (item.imageUrl.isNotEmpty)
              Image.network(
                item.imageUrl,
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 180,
                    width: double.infinity,
                    color: Colors.grey[300], 
                    child: const Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.broken_image, 
                            color: Colors.grey,
                            size: 50,
                          ),
                      
                        ],
                      ),
                    ),
                  );
                },
              ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.title,
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text(
                    item.publishedAt.isNotEmpty
                        ? item.publishedAt.substring(0, 10)
                        : "No date",
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
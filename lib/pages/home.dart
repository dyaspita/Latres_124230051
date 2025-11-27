import 'package:flutter/material.dart';
import '../service/prefs_service.dart'; 

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String? _username; 

  @override
  void initState() {
    super.initState();
    _loadUsername(); 
  }

  Future<void> _loadUsername() async {
    final username = await PrefsService.getLoggedUser();
    setState(() {
      _username = username; 
    });
  }
  Widget _buildMenuItem({
    required String title,
    required String description,
    required IconData icon,
    required String menuType, 
    required Color iconColor,
  }) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: InkWell( 
        onTap: () {
        Navigator.pushNamed(context, '/list', arguments: menuType);
      },
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            children: [
              Icon(icon, size: 40, color: iconColor),
              const SizedBox(width: 20),
              Flexible( 
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title, 
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      description, 
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 0,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: Text(
          'Selamat Datang, ${_username}',
          style: const TextStyle(
            color: Colors.white, fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white), 
            tooltip: 'Logout', 
            onPressed: () async {
                await PrefsService.logout();
                Navigator.of(context).pushReplacementNamed('/login'); 
              },
          ),
        ]
      ),
      body: ListView(
        padding: const EdgeInsets.only(top: 10),
        children: [
          const SizedBox(height: 10),

          _buildMenuItem(
            title: 'News',
            description: 'Get an overview of the latest SpaceFlight news, from various sources!. Easily link your users to the right websites', 
            icon: Icons.article,
            iconColor: const Color.fromARGB(255, 64, 0, 255),
            menuType: 'articles', 
          ),
          _buildMenuItem(
            title: 'Blog',
            description: 'Get an overview of the latest SpaceFlight news, from various sources!. Easily link your users to the right websites', 
            icon: Icons.article,
            iconColor: const Color.fromARGB(255, 64, 0, 255),
            menuType: 'blogs',
          ),
          _buildMenuItem(
            title: 'Report',
            description: 'Get an overview of the latest SpaceFlight news, from various sources!. Easily link your users to the right websites', 
            icon: Icons.article,
            iconColor: const Color.fromARGB(255, 64, 0, 255),
            menuType: 'reports', 
          ),
        ]
        ),
      );
  }
  }

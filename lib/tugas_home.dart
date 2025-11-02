// tugas_home.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'tugas_screen_arguments.dart';
import 'tugas_tujuan.dart';

class TugasHome extends StatefulWidget {
  const TugasHome({super.key});

  @override
  State<TugasHome> createState() => _TugasHomeState();
}

class _TugasHomeState extends State<TugasHome> {
  late Future<List<GameItem>> _gamesFuture;

  @override
  void initState() {
    super.initState();
    _gamesFuture = fetchGames();
  }

  Future<List<GameItem>> fetchGames() async {
    final uri = Uri.parse('https://www.freetogame.com/api/games');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body) as List;
      return data.map((e) => GameItem.fromJson(e)).toList();
    } else {
      throw Exception('Gagal memuat data game');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 214, 12, 38), // 💙 latar belakang biru
      appBar: AppBar(
        title: const Text('Daftar Game'),
        backgroundColor: const Color.fromARGB(255, 74, 22, 37),
      ),
      body: FutureBuilder<List<GameItem>>(
        future: _gamesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator(color: Colors.white));
          }
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}', style: const TextStyle(color: Colors.white)));
          }

          final games = snapshot.data ?? [];
          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: games.length,
            itemBuilder: (context, index) {
              final g = games[index];
              return GestureDetector(
                onTap: () {
                  final args = ScreenArguments(
                    cover: g.thumbnail,
                    title: g.title,
                    description: g.shortDescription,
                    shortDesc: g.shortDescription,
                  );
                  Navigator.pushNamed(context, TugasTujuan.routeName, arguments: args);
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.white, // kotak putih
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 5,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                        child: Image.network(
                          g.thumbnail,
                          fit: BoxFit.cover,
                          height: 180,
                          width: double.infinity,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(g.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 6),
                            Text(
                              g.shortDescription,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 13, color: Colors.black54),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class GameItem {
  final String id;
  final String title;
  final String thumbnail;
  final String shortDescription;

  GameItem({
    required this.id,
    required this.title,
    required this.thumbnail,
    required this.shortDescription,
  });

  factory GameItem.fromJson(Map<String, dynamic> json) {
    return GameItem(
      id: json['id'].toString(),
      title: json['title'] ?? '',
      thumbnail: json['thumbnail'] ?? '',
      shortDescription: json['short_description'] ?? '',
    );
  }
}
  
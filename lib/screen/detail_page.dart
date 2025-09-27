import 'package:flutter/material.dart';
import 'package:olah_data/models/game_store_model.dart';
import 'package:url_launcher/url_launcher.dart';

class DetailPage extends StatelessWidget {
  final GameStore game;
  const DetailPage({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(game.name, style: TextStyle(color: Colors.white)),
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.network(
              game.imageUrls.isNotEmpty ? game.imageUrls[0] : "",
              fit: BoxFit.cover,
            ),
          ),
          Container(color: Colors.black.withOpacity(0.6)),

          SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(16, kToolbarHeight + 30, 16, 30),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  game.name,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  "Release Date: ${game.releaseDate}",
                  style: TextStyle(color: Colors.white70),
                ),
                Text(
                  "Price: ${game.price}",
                  style: TextStyle(color: Colors.amber, fontSize: 16, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 16),
                SizedBox(
                  height: 180,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: game.imageUrls.length,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.network(game.imageUrls[index]),
                        ),
                      );
                    },
                  ),
                ),

                SizedBox(height: 20),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: game.tags
                      .map((tag) => Chip(
                            label: Text(tag),
                            backgroundColor: Colors.deepPurple,
                            labelStyle: TextStyle(color: Colors.white),
                          ))
                      .toList(),
                ),

                SizedBox(height: 20),
                Text("About", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text(
                  game.about,
                  style: TextStyle(color: Colors.white70, height: 1.4),
                ),

                SizedBox(height: 20),
                Text(
                  "Review: ${game.reviewAverage} (${game.reviewCount} reviews)",
                  style: TextStyle(color: Colors.greenAccent, fontSize: 16, fontWeight: FontWeight.w500),
                ),

                SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.deepPurple,
                      padding: EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () async {
                      final Uri url = Uri.parse(game.linkStore);
                      if (await canLaunchUrl(url)) {
                        await launchUrl(url, mode: LaunchMode.platformDefault, webOnlyWindowName: '_blank');
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Tidak bisa membuka link")),
                        );
                      }
                    },
                    icon: Icon(Icons.open_in_new, color: Colors.white),
                    label: Text("Buka di Steam", style: TextStyle(color: Colors.white, fontSize: 16)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

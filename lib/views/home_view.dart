import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_memer/services/apis.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Memer App"), centerTitle: true, elevation: 0),

      body: FutureBuilder(
        future: Apis.getMeme(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            return GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
              ),

              itemCount: snapshot.data!.memes.length,

              itemBuilder: (context, index) {
                final meme = snapshot.data!.memes[index];
                return InkWell(
                  onTap: () => launchUrl(Uri.parse(meme.url)),
                  child: GridTile(
                    footer: Text(meme.name),
                    header: CachedNetworkImage(
                      fit: BoxFit.cover,
                      imageUrl: meme.url,
                      placeholder: (context, url) =>
                          CircularProgressIndicator(),
                      errorWidget: (context, url, error) => Icon(Icons.error),
                    ),
                    child: Text(meme.url),
                  ),
                );
              },
            );
          } else {
            return Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }
}

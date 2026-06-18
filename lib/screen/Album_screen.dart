import 'package:flutter/material.dart';

import '../http/api_repository.dart';
import '../model/album.dart';
class AlbumPage extends StatefulWidget {
  const AlbumPage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<AlbumPage> createState() => _AlbumPageState();
}

class _AlbumPageState extends State<AlbumPage> {
  late Future<Album> futureAlbum;

  @override
  void initState() {
    futureAlbum = fetchAlbum();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: FutureBuilder(
          future: futureAlbum,
          builder: (context, snapshot) {
            if (snapshot.hasData) {
              return Column(
                children: [
                  Text(snapshot.data!.title),
                  Text("${snapshot.data!.id}"),
                  Text("${snapshot.data!.userId}"),
                  Image.network(""),
                ],
              );
            } else if (snapshot.hasError) {
              return Text('${snapshot.error}');
            }

            // By default, show a loading spinner.
            return const CircularProgressIndicator();
          }
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          Album album = await fetchAlbum();
          print(album.title);
          print(album.userId);
          print(album.id);
        },
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
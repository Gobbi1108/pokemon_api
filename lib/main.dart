import 'package:flutter/material.dart';
import 'package:flutter_pokemon_api/models/poke_model.dart';
import 'package:flutter_pokemon_api/repositories/poke_repository.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      home: const PostsPage(),
    );
  }
}

class PostsPage extends StatefulWidget {
  const PostsPage({super.key});

  @override
  State<PostsPage> createState() {
    return _PostsPageState();
  }
}

class _PostsPageState extends State<PostsPage> {
  final PokeRepository repository = PokeRepository();


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Pokemons')),
      body: FutureBuilder<PokeModel>(
        future: repository.fetchPoke(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Erro: ${snapshot.error}'));
          } else {
            var poke = snapshot.data!;
            var listPoke = poke.results;
            return ListView.builder(
              itemCount: listPoke.length,
              itemBuilder: (context, index) => ListTile(
                title: Text(listPoke[index].name),
                subtitle: Text(listPoke[index].url),
              ),
            );
          }
        },
      ),
    );
  }
}

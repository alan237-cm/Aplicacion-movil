import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'pokemon_detalle.dart';

class PokemonPage extends StatefulWidget {
  const PokemonPage({super.key});

  @override
  State<PokemonPage> createState() => _PokemonPageState();
}

class _PokemonPageState extends State<PokemonPage> {
  List pokemonList = [];
  bool cargando = true;

  @override
  void initState() {
    super.initState();
    obtenerPokemon();
  }

  Future<void> obtenerPokemon() async {
    try {
      final response = await http.get(
        Uri.parse(
          'https://pokeapi.co/api/v2/pokemon?limit=50',
        ),
      );

      final data = jsonDecode(response.body);

      setState(() {
        pokemonList = data['results'];
        cargando = false;
      });
    } catch (e) {
      setState(() {
        cargando = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Error al conectar con la API',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF3E8FF),

      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.deepPurple,

        title: const Text(
          "Pokédex",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 28,
          ),
        ),
      ),

      body: cargando
          ? const Center(
        child: CircularProgressIndicator(),
      )
          : GridView.builder(
        padding: const EdgeInsets.all(12),

        gridDelegate:
        const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.75,
        ),

        itemCount: pokemonList.length,

        itemBuilder: (context, index) {
          final pokemon = pokemonList[index];

          final pokemonId = index + 1;

          final imageUrl =
              "https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/$pokemonId.png";

          return Container(
            margin: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 8,
            ),

            child: InkWell(
              borderRadius:
              BorderRadius.circular(30),

              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        PokemonDetallePage(
                          url: pokemon['url'],
                        ),
                  ),
                );
              },

              child: Container(
                height: 120,

                decoration: BoxDecoration(
                  borderRadius:
                  BorderRadius.circular(30),

                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,

                    colors: [
                      Colors.pink.shade300,
                      Colors.purple.shade400,
                    ],
                  ),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.purple
                          .withOpacity(.30),

                      blurRadius: 20,

                      offset: const Offset(
                        0,
                        10,
                      ),
                    ),
                  ],
                ),

                child: Stack(
                  children: [

                    Positioned(
                      right: -15,
                      top: -15,

                      child: Icon(
                        Icons.catching_pokemon,

                        size: 110,

                        color: Colors.white
                            .withOpacity(.15),
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [

                          Container(
                            width: 85,
                            height: 85,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(.25),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Hero(
                              tag: pokemon['name'],
                              child: Image.network(
                                imageUrl,
                                width: 70,
                                height: 70,
                              ),
                            ),
                          ),

                          const SizedBox(height: 10),

                          Text(
                            pokemon['name']
                                .toString()
                                .toUpperCase(),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 4),

                          Text(
                            "#${pokemonId.toString().padLeft(3, '0')}",
                            style: const TextStyle(
                              color: Colors.white70,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
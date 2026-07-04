import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class PokemonDetallePage extends StatefulWidget {
  final String url;

  const PokemonDetallePage({
    super.key,
    required this.url,
  });

  @override
  State<PokemonDetallePage> createState() =>
      _PokemonDetallePageState();
}

class _PokemonDetallePageState
    extends State<PokemonDetallePage> {
  Map<String, dynamic>? pokemon;

  @override
  void initState() {
    super.initState();
    cargarPokemon();
  }

  Future<void> cargarPokemon() async {
    try {
      final response = await http.get(
        Uri.parse(widget.url),
      );

      setState(() {
        pokemon =
            jsonDecode(response.body);
      });
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            "Error al cargar Pokémon",
          ),
        ),
      );
    }
  }

  Widget infoCard(
      String titulo,
      String valor,
      IconData icono,
      ) {
    return Expanded(
      child: Container(
        margin:
        const EdgeInsets.all(5),

        padding:
        const EdgeInsets.all(15),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius:
          BorderRadius.circular(
            20,
          ),

          boxShadow: [
            BoxShadow(
              color: Colors.black
                  .withOpacity(0.08),

              blurRadius: 10,
            ),
          ],
        ),

        child: Column(
          children: [
            Icon(
              icono,
              color:
              Colors.deepPurple,
            ),

            const SizedBox(
              height: 8,
            ),

            Text(
              valor,

              style:
              const TextStyle(
                fontWeight:
                FontWeight.bold,

                fontSize: 22,
              ),
            ),

            Text(
              titulo,

              style:
              const TextStyle(
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (pokemon == null) {
      return const Scaffold(
        body: Center(
          child:
          CircularProgressIndicator(),
        ),
      );
    }

    final artwork =
    pokemon!['sprites']['other']
    ['official-artwork']
    ['front_default'];

    return Scaffold(
      backgroundColor:
      const Color(0xFFF3E8FF),

      body: SingleChildScrollView(
        child: Column(
          children: [

            // CABECERA
            Container(
              width: double.infinity,

              decoration:
              const BoxDecoration(
                gradient:
                LinearGradient(
                  colors: [
                    Color(
                        0xFFE879F9),
                    Color(
                        0xFF8B5CF6),
                  ],

                  begin:
                  Alignment.topLeft,

                  end: Alignment
                      .bottomRight,
                ),

                borderRadius:
                BorderRadius.only(
                  bottomLeft:
                  Radius.circular(
                      40),

                  bottomRight:
                  Radius.circular(
                      40),
                ),
              ),

              child: SafeArea(
                child: Column(
                  children: [

                    Row(
                      children: [

                        IconButton(
                          icon:
                          const Icon(
                            Icons
                                .arrow_back,
                            color: Colors
                                .white,
                          ),

                          onPressed:
                              () {
                            Navigator.pop(
                                context);
                          },
                        ),

                        Expanded(
                          child: Text(
                            pokemon![
                            'name']
                                .toString()
                                .toUpperCase(),

                            textAlign:
                            TextAlign
                                .center,

                            style:
                            const TextStyle(
                              color:
                              Colors
                                  .white,

                              fontSize:
                              30,

                              fontWeight:
                              FontWeight
                                  .bold,
                            ),
                          ),
                        ),

                        const SizedBox(
                          width: 50,
                        ),
                      ],
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    Hero(
                      tag:
                      pokemon![
                      'name'],

                      child:
                      Image.network(
                        artwork ??
                            pokemon![
                            'sprites']
                            [
                            'front_default'],

                        height: 320,
                        fit: BoxFit
                            .contain,
                      ),
                    ),

                    const SizedBox(
                      height: 25,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            // ALTURA Y PESO
            Padding(
              padding:
              const EdgeInsets
                  .symmetric(
                horizontal: 15,
              ),

              child: Row(
                children: [

                  infoCard(
                    "Altura",
                    pokemon![
                    'height']
                        .toString(),
                    Icons.height,
                  ),

                  infoCard(
                    "Peso",
                    pokemon![
                    'weight']
                        .toString(),
                    Icons
                        .monitor_weight,
                  ),
                ],
              ),
            ),

            const SizedBox(
              height: 25,
            ),

            // TIPOS
            const Text(
              "Tipos",

              style: TextStyle(
                fontSize: 24,

                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 10,
            ),

            Wrap(
              spacing: 10,

              children:
              pokemon!['types']
                  .map<Widget>(
                    (tipo) {

                  return Chip(
                    backgroundColor:
                    Colors
                        .deepPurple,

                    label: Text(
                      tipo['type']
                      ['name']
                          .toString()
                          .toUpperCase(),

                      style:
                      const TextStyle(
                        color: Colors
                            .white,
                      ),
                    ),
                  );
                },
              ).toList(),
            ),

            const SizedBox(
              height: 25,
            ),

            // HABILIDADES
            const Text(
              "Habilidades",

              style: TextStyle(
                fontSize: 24,

                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 10,
            ),

            Padding(
              padding:
              const EdgeInsets
                  .symmetric(
                horizontal: 20,
              ),

              child: Wrap(
                spacing: 10,
                runSpacing: 10,

                children:
                pokemon![
                'abilities']
                    .map<Widget>(
                      (hab) {

                    return Container(
                      padding:
                      const EdgeInsets
                          .symmetric(
                        horizontal:
                        16,
                        vertical:
                        10,
                      ),

                      decoration:
                      BoxDecoration(
                        color: Colors
                            .white,

                        borderRadius:
                        BorderRadius
                            .circular(
                            20),

                        boxShadow: [
                          BoxShadow(
                            color: Colors
                                .black
                                .withOpacity(
                                .05),

                            blurRadius:
                            8,
                          ),
                        ],
                      ),

                      child: Text(
                        hab['ability']
                        ['name'],

                        style:
                        const TextStyle(
                          fontWeight:
                          FontWeight
                              .bold,
                        ),
                      ),
                    );
                  },
                ).toList(),
              ),
            ),

            const SizedBox(
              height: 30,
            ),

            // ESTADISTICAS
            const Text(
              "Estadísticas",

              style: TextStyle(
                fontSize: 24,

                fontWeight:
                FontWeight.bold,
              ),
            ),

            Padding(
              padding:
              const EdgeInsets
                  .all(20),

              child: Column(
                children:
                pokemon!['stats']
                    .map<Widget>(
                      (stat) {

                    return Card(
                      elevation: 3,

                      margin:
                      const EdgeInsets
                          .only(
                        bottom: 10,
                      ),

                      shape:
                      RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius
                            .circular(
                            15),
                      ),

                      child: ListTile(
                        title: Text(
                          stat['stat']
                          ['name']
                              .toString()
                              .toUpperCase(),
                        ),

                        trailing:
                        CircleAvatar(
                          backgroundColor:
                          Colors
                              .deepPurple,

                          child: Text(
                            stat[
                            'base_stat']
                                .toString(),

                            style:
                            const TextStyle(
                              color: Colors
                                  .white,
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
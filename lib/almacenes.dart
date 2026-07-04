import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AlmacenesPage extends StatefulWidget {
  const AlmacenesPage({super.key});

  @override
  State<AlmacenesPage> createState() => _AlmacenesPageState();
}

class _AlmacenesPageState extends State<AlmacenesPage> {
  final FirebaseFirestore db = FirebaseFirestore.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Almacenes'),
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: db.collection('almacenes').snapshots(),

        builder: (context, snapshot) {

          // CARGANDO
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // ERROR
          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error: ${snapshot.error}',
              ),
            );
          }

          // SIN DATOS
          if (!snapshot.hasData ||
              snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text('No hay almacenes'),
            );
          }

          final almacenes = snapshot.data!.docs;

          return ListView.builder(
            itemCount: almacenes.length,

            itemBuilder: (context, index) {

              final almacen = almacenes[index];

              final data =
              almacen.data() as Map<String, dynamic>;

              return Card(
                margin: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),

                child: ListTile(
                  title: Text(
                    data["codigo"] ?? "",
                  ),

                  subtitle: Text(
                    data["descripcion"] ?? "",
                  ),

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [

                      // EDITAR
                      IconButton(
                        icon: const Icon(Icons.edit),

                        onPressed: () {

                          TextEditingController
                          codigoController =
                          TextEditingController(
                            text: data["codigo"],
                          );

                          TextEditingController
                          descripcionController =
                          TextEditingController(
                            text: data["descripcion"],
                          );

                          showDialog(
                            context: context,

                            builder: (context) {

                              return AlertDialog(
                                title: const Text(
                                  'Editar almacén',
                                ),

                                content: Column(
                                  mainAxisSize:
                                  MainAxisSize.min,

                                  children: [

                                    TextField(
                                      controller:
                                      codigoController,

                                      decoration:
                                      const InputDecoration(
                                        labelText:
                                        'Código',
                                      ),
                                    ),

                                    TextField(
                                      controller:
                                      descripcionController,

                                      decoration:
                                      const InputDecoration(
                                        labelText:
                                        'Descripción',
                                      ),
                                    ),
                                  ],
                                ),

                                actions: [

                                  ElevatedButton(
                                    onPressed:
                                        () async {

                                      await db
                                          .collection(
                                          'almacenes')
                                          .doc(
                                          almacen.id)
                                          .update({

                                        "codigo":
                                        codigoController
                                            .text,

                                        "descripcion":
                                        descripcionController
                                            .text,
                                      });

                                      Navigator.pop(
                                          context);
                                    },

                                    child: const Text(
                                      'Actualizar',
                                    ),
                                  ),
                                ],
                              );
                            },
                          );
                        },
                      ),

                      // ELIMINAR
                      IconButton(
                        icon: const Icon(
                          Icons.delete,
                        ),

                        onPressed: () async {

                          await db
                              .collection(
                              'almacenes')
                              .doc(almacen.id)
                              .delete();
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),

      // AGREGAR
      floatingActionButton:
      FloatingActionButton(
        child: const Icon(Icons.add),

        onPressed: () {

          TextEditingController
          codigoController =
          TextEditingController();

          TextEditingController
          descripcionController =
          TextEditingController();

          showDialog(
            context: context,

            builder: (context) {

              return AlertDialog(
                title: const Text(
                  'Agregar almacén',
                ),

                content: Column(
                  mainAxisSize:
                  MainAxisSize.min,

                  children: [

                    TextField(
                      controller:
                      codigoController,

                      decoration:
                      const InputDecoration(
                        labelText: 'Código',
                      ),
                    ),

                    TextField(
                      controller:
                      descripcionController,

                      decoration:
                      const InputDecoration(
                        labelText:
                        'Descripción',
                      ),
                    ),
                  ],
                ),

                actions: [

                  ElevatedButton(
                    onPressed: () async {

                      await db
                          .collection(
                          'almacenes')
                          .add({

                        "codigo":
                        codigoController
                            .text,

                        "descripcion":
                        descripcionController
                            .text,
                      });

                      Navigator.pop(
                          context);
                    },

                    child: const Text(
                      'Guardar',
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}
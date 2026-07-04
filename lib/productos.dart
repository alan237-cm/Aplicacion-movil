import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ProductosPage extends StatefulWidget {
  const ProductosPage({super.key});

  @override
  State<ProductosPage> createState() => _ProductosPageState();
}

class _ProductosPageState extends State<ProductosPage> {

  final FirebaseFirestore db = FirebaseFirestore.instance;

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text('Productos'),
      ),

      body: StreamBuilder<QuerySnapshot>(

        stream: db.collection('productos').snapshots(),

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
              child: Text('No hay productos'),
            );
          }

          // DATOS
          final productos = snapshot.data!.docs;

          return ListView.builder(

            itemCount: productos.length,

            itemBuilder: (context, index) {

              final producto = productos[index];

              final data =
              producto.data() as Map<String, dynamic>;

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
                                  'Editar producto',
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

                                    onPressed: () async {

                                      await db
                                          .collection(
                                          'productos')
                                          .doc(producto.id)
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

                        icon:
                        const Icon(Icons.delete),

                        onPressed: () async {

                          await db
                              .collection('productos')
                              .doc(producto.id)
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
                  'Agregar producto',
                ),

                content: Column(
                  mainAxisSize: MainAxisSize.min,

                  children: [

                    TextField(

                      controller: codigoController,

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
                        labelText: 'Descripción',
                      ),
                    ),
                  ],
                ),

                actions: [

                  ElevatedButton(

                    onPressed: () async {

                      await db
                          .collection('productos')
                          .add({

                        "codigo":
                        codigoController.text,

                        "descripcion":
                        descripcionController.text,
                      });

                      Navigator.pop(context);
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
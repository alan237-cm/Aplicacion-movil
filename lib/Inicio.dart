import 'package:flutter/material.dart';
import 'package:proyecto10ids1/pokemon_page.dart';
import 'ContactosPage.dart';
import 'ScannerPage.dart';
import 'productos.dart';
import 'almacenes.dart';
class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("PRISMA"),
        centerTitle: true,
        backgroundColor: const Color(0xFF0F2A4D),
      ),

      // DRAWER
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                color: Color(0xFF0F2A4D),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: const [
                  Icon(
                    Icons.person,
                    size: 60,
                    color: Colors.white,
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Menú PRISMA",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            // OPCIÓN PRODUCTOS
            ListTile(
              leading: const Icon(Icons.shopping_bag),
              title: const Text("Productos"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ProductosPage(),
                  ),
                );
              },
            ),
// OPCIÓN ALMACENES
            ListTile(
              leading: const Icon(Icons.warehouse),
              title: const Text("Almacenes"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AlmacenesPage(),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.warehouse),
              title: const Text("pokemon"),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PokemonPage(),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.qr_code_scanner,
              ),
              title: const Text(
                'Escáner QR',
              ),
              onTap: () {

                Navigator.push(

                  context,

                  MaterialPageRoute(

                    builder: (_) =>
                    const ScannerPage(),
                  ),
                );
              },
            ),
            ListTile(
              leading: const Icon(
                Icons.contacts,
              ),
              title: const Text(
                'Contactos',
              ),
              onTap: () {

                Navigator.push(

                  context,

                  MaterialPageRoute(

                    builder: (_) =>
                    const ContactosPage(),
                  ),
                );
              },
            ),
          ],
        ),

      ),

      body: const Center(
        child: Text(
          "Bienvenido",
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
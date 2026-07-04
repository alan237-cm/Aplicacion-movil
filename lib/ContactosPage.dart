import 'package:flutter/material.dart';
import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:url_launcher/url_launcher.dart';

class ContactosPage extends StatefulWidget {
  const ContactosPage({super.key});

  @override
  State<ContactosPage> createState() =>
      _ContactosPageState();
}

class _ContactosPageState
    extends State<ContactosPage> {

  List<Contact> contactos = [];

  bool cargando = true;
  String mensaje = '';

  @override
  void initState() {
    super.initState();
    cargarContactos();
  }

  Future<void> cargarContactos() async {

    try {

      final permiso =
      await FlutterContacts.requestPermission(
        readonly: true,
      );

      print('Permiso contactos: $permiso');

      if (permiso) {

        final lista =
        await FlutterContacts.getContacts(
          withProperties: true,
          withPhoto: false,
        );

        print(
          'Total contactos: ${lista.length}',
        );

        setState(() {

          contactos = lista;

          cargando = false;

          if (lista.isEmpty) {

            mensaje =
            'No se encontraron contactos';
          }
        });

      } else {

        setState(() {

          cargando = false;

          mensaje =
          'Permiso de contactos denegado';
        });
      }

    } catch (e) {

      print(e);

      setState(() {

        cargando = false;

        mensaje =
        'Error al cargar contactos';
      });
    }
  }
  Future<void> abrirWhatsapp(
      String numero) async {

    numero =
        numero.replaceAll(' ', '')
            .replaceAll('-', '')
            .replaceAll('(', '')
            .replaceAll(')', '');

    const mensaje =
        'Bienvenido a la UTTEC, en los próximos días recibirás más información acerca de la carrera.';

    final uri = Uri.parse(
      'https://wa.me/$numero?text=${Uri.encodeComponent(mensaje)}',
    );

    await launchUrl(
      uri,
      mode:
      LaunchMode.externalApplication,
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          'Contactos',
        ),
      ),

      body: cargando

          ? const Center(
        child:
        CircularProgressIndicator(),
      )

          : contactos.isEmpty

          ? Center(
        child: Text(
          mensaje,
          style:
          const TextStyle(
            fontSize: 18,
          ),
        ),
      )

          : ListView.builder(

        itemCount:
        contactos.length,

        itemBuilder:
            (context, index) {

          final contacto =
          contactos[index];

          String numero = '';

          if (contacto
              .phones
              .isNotEmpty) {

            numero = contacto
                .phones
                .first
                .number;
          }

          return Card(

            margin:
            const EdgeInsets.all(
              6,
            ),

            child: ListTile(

              leading:
              const CircleAvatar(
                child: Icon(
                  Icons.person,
                ),
              ),

              title: Text(
                contacto.displayName,
              ),

              subtitle: Text(
                numero.isEmpty
                    ? 'Sin número'
                    : numero,
              ),

              trailing:
              numero.isNotEmpty

                  ? IconButton(
                icon:
                const Icon(
                  Icons
                      .message,
                  color: Colors
                      .green,
                ),

                onPressed:
                    () {
                  abrirWhatsapp(
                    numero,
                  );
                },
              )

                  : null,
            ),
          );
        },
      ),
    );
  }
}
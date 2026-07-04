import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ScannerPage extends StatefulWidget {
  const ScannerPage({super.key});

  @override
  State<ScannerPage> createState() =>
      _ScannerPageState();
}

class _ScannerPageState
    extends State<ScannerPage> {

  String resultado = '';
  List<String> historial = [];
  double? latitud;
  double? longitud;

  bool escaneado = false;

  @override
  void initState() {
    super.initState();

    cargarUbicacion();
    cargarHistorial();
  }
  Future<void> guardarHistorial(
      String qr,
      double lat,
      double lon,
      ) async {

    SharedPreferences prefs =
    await SharedPreferences.getInstance();

    historial.insert(
      0,
      "$qr|$lat|$lon",
    );

    await prefs.setStringList(
      'historialQR',
      historial,
    );

    setState(() {});
  }

  Future<void> cargarHistorial() async {

    SharedPreferences prefs =
    await SharedPreferences.getInstance();

    setState(() {

      historial =
          prefs.getStringList(
            'historialQR',
          ) ??
              [];
    });
  }
  Future<void> abrirUrl(String url) async {

    try {

      String urlFinal = url;

      if (!url.startsWith('http://') &&
          !url.startsWith('https://')) {

        urlFinal = 'https://$url';
      }

      final Uri uri = Uri.parse(urlFinal);

      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

    } catch (e) {

      debugPrint(
        'Error al abrir URL: $e',
      );
    }
  }
  Future<void> guardarUbicacion() async {

    bool servicioHabilitado =
    await Geolocator
        .isLocationServiceEnabled();

    if (!servicioHabilitado) {
      return;
    }

    LocationPermission permiso =
    await Geolocator.checkPermission();

    if (permiso ==
        LocationPermission.denied) {

      permiso =
      await Geolocator
          .requestPermission();

      if (permiso ==
          LocationPermission.denied) {
        return;
      }
    }

    Position posicion =
    await Geolocator
        .getCurrentPosition();

    SharedPreferences prefs =
    await SharedPreferences
        .getInstance();

    await prefs.setDouble(
      'latitud',
      posicion.latitude,
    );

    await prefs.setDouble(
      'longitud',
      posicion.longitude,
    );

    setState(() {

      latitud =
          posicion.latitude;

      longitud =
          posicion.longitude;
    });
  }

  Future<void> cargarUbicacion() async {

    SharedPreferences prefs =
    await SharedPreferences
        .getInstance();

    setState(() {

      latitud =
          prefs.getDouble(
              'latitud');

      longitud =
          prefs.getDouble(
              'longitud');
    });
  }

  Future<void> abrirMapa() async {

    if (latitud == null ||
        longitud == null) {
      return;
    }

    final Uri uri = Uri.parse(
      'https://www.google.com/maps?q=$latitud,$longitud',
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
          'Escáner QR',
        ),
      ),

      body: Column(

        children: [

          Expanded(

            flex: 4,

            child: MobileScanner(

              onDetect: (
                  BarcodeCapture capture,
                  ) async {

                if (escaneado) return;

                final barcode =
                    capture.barcodes.first;

                final String codigo =
                    barcode.rawValue ?? '';

                if (codigo.isEmpty) return;

                escaneado = true;

                setState(() {

                  resultado = codigo;
                });
                await guardarUbicacion();

                await guardarHistorial(
                  codigo,
                  latitud ?? 0,
                  longitud ?? 0,
                );

                await abrirUrl(codigo);

                await Future.delayed(
                  const Duration(
                    seconds: 2,
                  ),
                );

                escaneado = false;
              },
            ),
          ),

      Expanded(

        flex: 3,

        child: Padding(

          padding: const EdgeInsets.all(16),

          child: Column(

            children: [

              Text(

                resultado.isEmpty
                    ? 'Escanea un código QR'
                    : resultado,

                textAlign: TextAlign.center,

                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(
                height: 10,
              ),

              Text(
                'Latitud: ${latitud ?? "Sin datos"}',
              ),

              Text(
                'Longitud: ${longitud ?? "Sin datos"}',
              ),

              const SizedBox(
                height: 10,
              ),

              ElevatedButton.icon(

                onPressed: abrirMapa,

                icon: const Icon(
                  Icons.map,
                ),

                label: const Text(
                  'Ver en Google Maps',
                ),
              ),

              const SizedBox(
                height: 20,
              ),

              const Text(

                'Historial QR',

                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(
                height: 10,
              ),

              Expanded(

                child: ListView.builder(

                  itemCount: historial.length,

                  itemBuilder: (context, index) {

                    final datos =
                    historial[index].split('|');

                    final url =
                    datos.isNotEmpty
                        ? datos[0]
                        : '';

                    final lat =
                    datos.length > 1
                        ? datos[1]
                        : 'Sin datos';

                    final lon =
                    datos.length > 2
                        ? datos[2]
                        : 'Sin datos';

                    return Card(

                      child: ListTile(

                        leading: const Icon(
                          Icons.qr_code,
                        ),

                        title: Text(url),

                        subtitle: Text(
                          'Latitud: $lat\nLongitud: $lon',
                        ),

                        onTap: () async {

                          await abrirUrl(url);
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),

        ],
      ),
    );
  }
}
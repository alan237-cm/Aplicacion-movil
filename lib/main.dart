import 'package:flutter/material.dart';
import 'dart:ui';

import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

import 'register.dart';
import 'login.dart';

void main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        fontFamily: 'Roboto',
      ),

      home: const InicioPag(),
    );
  }
}

class InicioPag extends StatelessWidget {
  const InicioPag({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: Container(
        width: double.infinity,

        decoration: const BoxDecoration(

          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,

            colors: [

              Color(0xFF0B0613),
              Color(0xFF1A0826),
              Color(0xFF2B0A3D),
              Color(0xFF3A0D4F),
            ],
          ),
        ),

        child: Stack(
          children: [

            // ✨ GLOW SUPERIOR
            Positioned(
              top: -100,
              left: -80,

              child: _glowCircle(
                const Color(0xFFFF4FD8),
              ),
            ),

            // ✨ GLOW INFERIOR
            Positioned(
              bottom: -120,
              right: -90,

              child: _glowCircle(
                const Color(0xFFD633FF),
              ),
            ),

            // ✨ GLOW EXTRA
            Positioned(
              top: 250,
              right: -60,
              child: _smallGlow(),
            ),

            SafeArea(

              child: Column(
                children: [

                  Expanded(

                    child: Column(
                      mainAxisAlignment:
                      MainAxisAlignment.center,

                      children: [

                        // 👤 ICONO PERSONA
                        Container(

                          width: 170,
                          height: 170,

                          decoration: BoxDecoration(

                            shape: BoxShape.circle,

                            gradient:
                            const LinearGradient(
                              colors: [

                                Color(0xFFFF4FD8),
                                Color(0xFFD633FF),
                              ],
                            ),

                            boxShadow: [

                              BoxShadow(
                                color: const Color(
                                  0xFFFF4FD8,
                                ).withOpacity(0.5),

                                blurRadius: 60,
                                spreadRadius: 5,
                              ),
                            ],
                          ),

                          child: const Icon(
                            Icons.person_rounded,
                            color: Colors.white,
                            size: 100,
                          ),
                        ),

                        const SizedBox(height: 35),

                        // ✨ TITULO
                        ShaderMask(

                          shaderCallback: (bounds) {

                            return const LinearGradient(
                              colors: [

                                Color(0xFFFF8BE6),
                                Color(0xFFFF4FD8),
                                Color(0xFFD633FF),
                              ],
                            ).createShader(bounds);
                          },

                          child: const Text(
                            "Alan Yael Ortega Mendoza V1",

                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 38,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1,
                            ),
                          ),
                        ),

                        const SizedBox(height: 18),

                        // 🌸 SUBTITULO
                        const Text(
                          "Accede a tu cuenta",

                          style: TextStyle(
                            color: Color(0xFFFF8BE6),
                            fontSize: 16,
                            letterSpacing: 1.2,
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        const SizedBox(height: 25),

                        // ✍️ DESCRIPCIÓN
                        Padding(

                          padding:
                          const EdgeInsets.symmetric(
                            horizontal: 35,
                          ),

                          child: Text(

                            "Inicia sesión o crea una cuenta para continuar disfrutando de una experiencia moderna, elegante y segura.",

                            textAlign: TextAlign.center,

                            style: TextStyle(
                              color: Colors.grey[300],
                              fontSize: 15,
                              height: 1.7,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // 🌸 CARD BOTONES
                  Padding(

                    padding:
                    const EdgeInsets.symmetric(
                      horizontal: 25,
                    ),

                    child: ClipRRect(

                      borderRadius:
                      BorderRadius.circular(30),

                      child: BackdropFilter(

                        filter: ImageFilter.blur(
                          sigmaX: 25,
                          sigmaY: 25,
                        ),

                        child: Container(

                          padding:
                          const EdgeInsets.all(28),

                          decoration: BoxDecoration(

                            color:
                            Colors.white.withOpacity(
                              0.06,
                            ),

                            borderRadius:
                            BorderRadius.circular(30),

                            border: Border.all(
                              color:
                              Colors.white.withOpacity(
                                0.08,
                              ),
                            ),

                            boxShadow: [

                              BoxShadow(
                                color: const Color(
                                  0xFFFF4FD8,
                                ).withOpacity(0.15),

                                blurRadius: 40,
                                spreadRadius: 1,
                              ),
                            ],
                          ),

                          child: Column(
                            children: [

                              // 🔘 LOGIN
                              GestureDetector(

                                onTap: () =>
                                    Navigator.pushReplacement(

                                      context,

                                      MaterialPageRoute(
                                        builder: (context) =>
                                        const HomePage(),
                                      ),
                                    ),

                                child: Container(

                                  width: double.infinity,

                                  padding:
                                  const EdgeInsets.symmetric(
                                    vertical: 18,
                                  ),

                                  decoration: BoxDecoration(

                                    gradient:
                                    const LinearGradient(

                                      begin:
                                      Alignment.topLeft,

                                      end:
                                      Alignment.bottomRight,

                                      colors: [

                                        Color(
                                          0xFFFF4FD8,
                                        ),

                                        Color(
                                          0xFFD633FF,
                                        ),
                                      ],
                                    ),

                                    borderRadius:
                                    BorderRadius.circular(
                                      20,
                                    ),

                                    boxShadow: [

                                      BoxShadow(
                                        color: const Color(
                                          0xFFFF4FD8,
                                        ).withOpacity(
                                          0.5,
                                        ),

                                        blurRadius: 25,

                                        offset:
                                        const Offset(
                                          0,
                                          10,
                                        ),
                                      ),
                                    ],
                                  ),

                                  child: const Center(
                                    child: Text(
                                      "Iniciar Sesión",

                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 17,
                                        fontWeight:
                                        FontWeight.bold,

                                        letterSpacing: 0.5,
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              const SizedBox(height: 25),

                              Text(
                                "¿No tienes cuenta?",

                                style: TextStyle(
                                  color: Colors.grey[400],
                                  fontSize: 14,
                                ),
                              ),

                              const SizedBox(height: 18),

                              // 🔘 REGISTER
                              GestureDetector(

                                onTap: () =>
                                    Navigator.pushReplacement(

                                      context,

                                      MaterialPageRoute(
                                        builder: (context) =>
                                        const RegisterPage(),
                                      ),
                                    ),

                                child: Container(

                                  width: double.infinity,

                                  padding:
                                  const EdgeInsets.symmetric(
                                    vertical: 18,
                                  ),

                                  decoration: BoxDecoration(

                                    borderRadius:
                                    BorderRadius.circular(
                                      20,
                                    ),

                                    border: Border.all(
                                      color: const Color(
                                        0xFFFF4FD8,
                                      ),

                                      width: 1.5,
                                    ),

                                    color: const Color(
                                      0xFFFF4FD8,
                                    ).withOpacity(0.08),
                                  ),

                                  child: const Center(
                                    child: Text(
                                      "Crear cuenta",

                                      style: TextStyle(
                                        color:
                                        Color(0xFFFF8BE6),

                                        fontWeight:
                                        FontWeight.bold,

                                        fontSize: 16,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 45),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ✨ GLOW GRANDE
  Widget _glowCircle(Color color) {

    return Container(
      width: 260,
      height: 260,

      decoration: BoxDecoration(
        shape: BoxShape.circle,

        gradient: RadialGradient(
          colors: [

            color.withOpacity(0.45),

            Colors.transparent,
          ],
        ),
      ),
    );
  }

  // ✨ GLOW PEQUEÑO
  Widget _smallGlow() {

    return Container(
      width: 140,
      height: 140,

      decoration: BoxDecoration(
        shape: BoxShape.circle,

        gradient: RadialGradient(
          colors: [

            const Color(0xFFFF8BE6)
                .withOpacity(0.25),

            Colors.transparent,
          ],
        ),
      ),
    );
  }
}
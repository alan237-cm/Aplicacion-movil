import 'package:flutter/material.dart';
import 'dart:ui';

import 'package:firebase_auth/firebase_auth.dart';

import 'package:proyecto10ids1/register.dart';

import 'package:quickalert/models/quickalert_type.dart';
import 'package:quickalert/widgets/quickalert_dialog.dart';

import 'Inicio.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePage();
}

class _HomePage extends State<HomePage> {

  TextEditingController txtEmail = TextEditingController();
  TextEditingController txtContrasena = TextEditingController();

  bool _obscurePassword = true;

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

              Color(0xFF0A0612),
              Color(0xFF18091F),
              Color(0xFF2A0A3A),
              Color(0xFF3D0B52),
            ],
          ),
        ),

        child: Stack(
          children: [

            // ✨ GLOW SUPERIOR
            Positioned(
              top: -120,
              left: -90,
              child: _glow(
                const Color(0xFFFF4FD8),
              ),
            ),

            // ✨ GLOW INFERIOR
            Positioned(
              bottom: -130,
              right: -100,
              child: _glow(
                const Color(0xFFD633FF),
              ),
            ),

            // ✨ GLOW EXTRA
            Positioned(
              top: 240,
              right: -40,
              child: _smallGlow(),
            ),

            SafeArea(
              child: SingleChildScrollView(

                child: Column(
                  children: [

                    // 🔙 BOTÓN VOLVER
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),

                      child: Row(
                        children: [

                          GestureDetector(
                            onTap: () => Navigator.pop(context),

                            child: Container(
                              padding: const EdgeInsets.all(12),

                              decoration: BoxDecoration(

                                color:
                                Colors.white.withOpacity(0.05),

                                shape: BoxShape.circle,

                                border: Border.all(
                                  color:
                                  Colors.white.withOpacity(0.08),
                                ),

                                boxShadow: [

                                  BoxShadow(
                                    color:
                                    const Color(0xFFFF4FD8)
                                        .withOpacity(0.2),

                                    blurRadius: 15,
                                  ),
                                ],
                              ),

                              child: const Icon(
                                Icons.arrow_back_ios_new,
                                color: Colors.white,
                                size: 18,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 15),

                    // 👤 ICONO
                    Container(

                      width: 140,
                      height: 140,

                      decoration: BoxDecoration(

                        shape: BoxShape.circle,

                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,

                          colors: [
                            Color(0xFFFF4FD8),
                            Color(0xFFD633FF),
                          ],
                        ),

                        boxShadow: [

                          BoxShadow(
                            color:
                            const Color(0xFFFF4FD8)
                                .withOpacity(0.55),

                            blurRadius: 45,
                            spreadRadius: 5,
                          ),
                        ],
                      ),

                      child: const Icon(
                        Icons.person_rounded,
                        color: Colors.white,
                        size: 80,
                      ),
                    ),

                    const SizedBox(height: 35),

                    // 🌸 TITULO
                    ShaderMask(

                      shaderCallback: (bounds) {

                        return const LinearGradient(
                          colors: [

                            Color(0xFFFFA8F3),
                            Color(0xFFFF4FD8),
                            Color(0xFFD633FF),
                          ],
                        ).createShader(bounds);
                      },

                      child: const Text(
                        "Bienvenido",

                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      "Inicia sesión para continuar",

                      style: TextStyle(
                        color: Color(0xFFFF8BE6),
                        fontSize: 15,
                        letterSpacing: 0.5,
                      ),
                    ),

                    const SizedBox(height: 40),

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
                              Colors.white.withOpacity(0.06),

                              borderRadius:
                              BorderRadius.circular(30),

                              border: Border.all(
                                color:
                                Colors.white.withOpacity(0.08),
                              ),

                              boxShadow: [

                                BoxShadow(
                                  color:
                                  const Color(0xFFFF4FD8)
                                      .withOpacity(0.15),

                                  blurRadius: 40,
                                  spreadRadius: 1,
                                ),
                              ],
                            ),

                            child: Column(
                              children: [

                                // 📧 EMAIL
                                _input(
                                  controller: txtEmail,
                                  hint: "Correo electrónico",
                                  icon: Icons.email_rounded,
                                ),

                                const SizedBox(height: 22),

                                // 🔒 PASSWORD
                                TextField(
                                  controller: txtContrasena,
                                  obscureText:
                                  _obscurePassword,

                                  style: const TextStyle(
                                    color: Colors.white,
                                  ),

                                  decoration: InputDecoration(

                                    prefixIcon: const Icon(
                                      Icons.lock_rounded,
                                      color:
                                      Color(0xFFFF4FD8),
                                    ),

                                    hintText: "Contraseña",

                                    hintStyle: TextStyle(
                                      color:
                                      Colors.grey[400],
                                    ),

                                    filled: true,

                                    fillColor:
                                    Colors.white
                                        .withOpacity(0.05),

                                    border:
                                    OutlineInputBorder(
                                      borderRadius:
                                      BorderRadius.circular(
                                        18,
                                      ),

                                      borderSide:
                                      BorderSide.none,
                                    ),

                                    suffixIcon: IconButton(

                                      icon: Icon(
                                        _obscurePassword
                                            ? Icons.visibility_off_rounded
                                            : Icons.visibility_rounded,

                                        color:
                                        const Color(
                                          0xFFFF4FD8,
                                        ),
                                      ),

                                      onPressed: () {

                                        setState(() {

                                          _obscurePassword =
                                          !_obscurePassword;
                                        });
                                      },
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 38),

                                // 🔘 BOTÓN LOGIN
                                GestureDetector(

                                  onTap: () async {

                                    String email =
                                    txtEmail.text.trim();

                                    String password =
                                    txtContrasena.text.trim();

                                    if (email.isEmpty ||
                                        password.isEmpty) {

                                      await QuickAlert.show(
                                        context: context,

                                        type:
                                        QuickAlertType.warning,

                                        text:
                                        'Llena todos los campos',
                                      );

                                      return;
                                    }

                                    try {

                                      await FirebaseAuth.instance
                                          .signInWithEmailAndPassword(

                                        email: email,
                                        password: password,
                                      );

                                      await QuickAlert.show(
                                        context: context,

                                        type:
                                        QuickAlertType.success,

                                        text:
                                        'Acceso permitido',
                                      );

                                      if (!mounted) return;

                                      Navigator.pushReplacement(

                                        context,

                                        MaterialPageRoute(
                                          builder: (context) =>
                                          const InicioScreen(),
                                        ),
                                      );

                                    } on FirebaseAuthException catch (e) {

                                      String mensaje =
                                          "Error al iniciar sesión";

                                      if (e.code ==
                                          'user-not-found') {

                                        mensaje =
                                        "Usuario no encontrado";

                                      } else if (e.code ==
                                          'wrong-password') {

                                        mensaje =
                                        "Contraseña incorrecta";

                                      } else if (e.code ==
                                          'invalid-email') {

                                        mensaje =
                                        "Correo inválido";

                                      } else if (e.code ==
                                          'invalid-credential') {

                                        mensaje =
                                        "Correo o contraseña incorrectos";
                                      }

                                      await QuickAlert.show(
                                        context: context,

                                        type:
                                        QuickAlertType.error,

                                        text: mensaje,
                                      );
                                    }
                                  },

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

                                          Color(0xFFFF4FD8),
                                          Color(0xFFD633FF),
                                        ],
                                      ),

                                      borderRadius:
                                      BorderRadius.circular(
                                        20,
                                      ),

                                      boxShadow: [

                                        BoxShadow(
                                          color:
                                          const Color(
                                            0xFFFF4FD8,
                                          ).withOpacity(0.45),

                                          blurRadius: 25,

                                          offset:
                                          const Offset(0, 10),
                                        ),
                                      ],
                                    ),

                                    child: const Center(
                                      child: Text(
                                        "Entrar",

                                        style: TextStyle(
                                          color: Colors.white,

                                          fontWeight:
                                          FontWeight.bold,

                                          fontSize: 17,

                                          letterSpacing: 0.5,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 22),

                                // 🌸 REGISTER
                                GestureDetector(

                                  onTap: () {

                                    Navigator.push(
                                      context,

                                      MaterialPageRoute(
                                        builder: (context) =>
                                        const RegisterPage(),
                                      ),
                                    );
                                  },

                                  child: const Text(
                                    "¿No tienes cuenta? Regístrate",

                                    style: TextStyle(

                                      color:
                                      Color(0xFFFF8BE6),

                                      fontWeight:
                                      FontWeight.w500,

                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🔥 INPUT
  Widget _input({

    required TextEditingController controller,
    required String hint,
    required IconData icon,
  }) {

    return TextField(
      controller: controller,

      style: const TextStyle(
        color: Colors.white,
      ),

      decoration: InputDecoration(

        prefixIcon: Icon(
          icon,
          color: const Color(0xFFFF4FD8),
        ),

        hintText: hint,

        hintStyle: TextStyle(
          color: Colors.grey[400],
        ),

        filled: true,

        fillColor:
        Colors.white.withOpacity(0.05),

        border: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(18),

          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  // ✨ GLOW GRANDE
  Widget _glow(Color color) {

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
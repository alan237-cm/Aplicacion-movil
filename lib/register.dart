import 'package:flutter/material.dart';
import 'dart:ui';

import 'package:quickalert/quickalert.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'login.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {

  TextEditingController txtEmail = TextEditingController();
  TextEditingController txtContrasena = TextEditingController();

  bool _obscurePassword = true;

  bool _isEmailValid = true;
  bool _hasMinLength = false;
  bool _hasUppercase = false;
  bool _hasNumber = false;
  bool _hasSymbol = false;

  //  VALIDAR EMAIL
  void _validateEmail(String email) {

    final emailRegex =
    RegExp(r'^[\w\.-]+@[\w\.-]+\.\w+$');

    setState(() {
      _isEmailValid = emailRegex.hasMatch(email);
    });
  }

  //  VALIDAR PASSWORD
  void _validatePassword(String password) {

    setState(() {

      _hasMinLength = password.length >= 8;

      _hasUppercase =
          password.contains(RegExp(r'[A-Z]'));

      _hasNumber =
          password.contains(RegExp(r'[0-9]'));

      _hasSymbol = password.contains(
        RegExp(r'[!@#$%^&*(),.?":{}|<>]'),
      );
    });
  }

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
              Color(0xFF18091F),
              Color(0xFF2A0A3A),
              Color(0xFF3B0B52),
            ],
          ),
        ),

        child: Stack(
          children: [

            // GLOW SUPERIOR
            Positioned(
              top: -100,
              left: -80,
              child: _glow(
                const Color(0xFFFF4FD8),
              ),
            ),

            // GLOW INFERIOR
            Positioned(
              bottom: -120,
              right: -90,
              child: _glow(
                const Color(0xFFD633FF),
              ),
            ),

            // GLOW EXTRA
            Positioned(
              top: 250,
              right: -50,
              child: _smallGlow(),
            ),

            SafeArea(

              child: SingleChildScrollView(

                child: Column(
                  children: [

                    // ATRÁS
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),

                      child: Row(
                        children: [

                          GestureDetector(

                            onTap: () =>
                                Navigator.pop(context),

                            child: Container(
                              padding:
                              const EdgeInsets.all(12),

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

                    const SizedBox(height: 10),

                    // ICONO USUARIO
                    Container(

                      width: 130,
                      height: 130,

                      decoration: BoxDecoration(
                        shape: BoxShape.circle,

                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,

                          colors: [
                            Color(0xFFFF4FD8),
                            Color(0xFFB620E0),
                          ],
                        ),

                        boxShadow: [

                          BoxShadow(
                            color:
                            const Color(0xFFFF4FD8)
                                .withOpacity(0.5),

                            blurRadius: 40,
                            spreadRadius: 5,
                          ),
                        ],
                      ),

                      child: const Icon(
                        Icons.person_rounded,
                        color: Colors.white,
                        size: 75,
                      ),
                    ),

                    const SizedBox(height: 30),

                    // TITULO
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
                        "Crear Cuenta",

                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 34,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      "Únete y comienza ahora",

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

                                //  EMAIL
                                _input(
                                  controller: txtEmail,
                                  hint:
                                  "Correo electrónico",
                                  icon: Icons.email,
                                  onChanged:
                                  _validateEmail,
                                ),

                                const SizedBox(height: 10),

                                if (!_isEmailValid)

                                  const Text(
                                    "Correo inválido",

                                    style: TextStyle(
                                      color:
                                      Colors.redAccent,
                                      fontSize: 12,
                                    ),
                                  ),

                                const SizedBox(height: 22),

                                //  PASSWORD
                                TextField(

                                  controller:
                                  txtContrasena,

                                  obscureText:
                                  _obscurePassword,

                                  onChanged:
                                  _validatePassword,

                                  style: const TextStyle(
                                    color: Colors.white,
                                  ),

                                  decoration:
                                  InputDecoration(

                                    prefixIcon:
                                    const Icon(
                                      Icons.lock,
                                      color:
                                      Color(0xFFFF4FD8),
                                    ),

                                    hintText:
                                    "Contraseña",

                                    hintStyle:
                                    TextStyle(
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

                                    suffixIcon:
                                    IconButton(

                                      icon: Icon(
                                        _obscurePassword
                                            ? Icons.visibility_off
                                            : Icons.visibility,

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

                                const SizedBox(height: 18),

                                // 🔥 REGLAS
                                Column(

                                  crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,

                                  children: [

                                    _rule(
                                      "Mínimo 8 caracteres",
                                      _hasMinLength,
                                    ),

                                    _rule(
                                      "Una mayúscula",
                                      _hasUppercase,
                                    ),

                                    _rule(
                                      "Un número",
                                      _hasNumber,
                                    ),

                                    _rule(
                                      "Un símbolo",
                                      _hasSymbol,
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 35),

                                // 🔘 BOTÓN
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

                                    if (!_isEmailValid ||
                                        !_hasMinLength ||
                                        !_hasUppercase ||
                                        !_hasNumber ||
                                        !_hasSymbol) {

                                      await QuickAlert.show(
                                        context: context,
                                        type:
                                        QuickAlertType.error,
                                        text:
                                        'Verifica los datos correctamente',
                                      );

                                      return;
                                    }

                                    try {

                                      await FirebaseAuth
                                          .instance
                                          .createUserWithEmailAndPassword(
                                        email: email,
                                        password:
                                        password,
                                      );

                                      await QuickAlert.show(
                                        context: context,
                                        type:
                                        QuickAlertType.success,
                                        text:
                                        'Registro exitoso',
                                      );

                                      if (mounted) {

                                        Navigator.pushAndRemoveUntil(
                                          context,

                                          MaterialPageRoute(
                                            builder:
                                                (context) =>
                                            const HomePage(),
                                          ),

                                              (route) =>
                                          false,
                                        );
                                      }

                                    } on FirebaseAuthException catch (e) {

                                      String mensaje =
                                          "Error al registrar";

                                      if (e.code ==
                                          'email-already-in-use') {

                                        mensaje =
                                        "Ese correo ya existe";

                                      } else if (e.code ==
                                          'weak-password') {

                                        mensaje =
                                        "Contraseña muy débil";

                                      } else if (e.code ==
                                          'invalid-email') {

                                        mensaje =
                                        "Correo inválido";
                                      }

                                      QuickAlert.show(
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

                                    decoration:
                                    BoxDecoration(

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
                                        "Registrar",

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

                                GestureDetector(

                                  onTap: () =>
                                      Navigator.pop(context),

                                  child: const Text(
                                    "¿Ya tienes cuenta? Inicia sesión",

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
    bool obscure = false,
    Function(String)? onChanged,
  }) {

    return TextField(
      controller: controller,
      obscureText: obscure,
      onChanged: onChanged,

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

        enabledBorder: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(18),

          borderSide: BorderSide(
            color: const Color(
              0xFFFF4FD8,
            ).withOpacity(0.15),
          ),
        ),

        focusedBorder: const OutlineInputBorder(
          borderRadius:
          BorderRadius.all(Radius.circular(18)),

          borderSide: BorderSide(
            color: Color(0xFFFF4FD8),
            width: 1.5,
          ),
        ),
      ),
    );
  }

  // 🔥 REGLAS PASSWORD
  Widget _rule(String text, bool valid) {

    return Padding(
      padding: const EdgeInsets.only(top: 6),

      child: Row(
        children: [

          Icon(

            valid
                ? Icons.check_circle
                : Icons.cancel,

            color: valid
                ? Colors.greenAccent
                : Colors.redAccent,

            size: 17,
          ),

          const SizedBox(width: 8),

          Text(
            text,

            style: TextStyle(

              color: valid
                  ? Colors.greenAccent
                  : Colors.redAccent,

              fontSize: 12,
            ),
          ),
        ],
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
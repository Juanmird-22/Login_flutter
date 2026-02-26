import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:async';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<LoginData>(
      create: (BuildContext context) => LoginData(),
      builder: (BuildContext context, Widget? child) => const MaterialApp(
        debugShowCheckedModeBanner: false,
        home: LoginFormScreen(),
      ),
    );
  }
}

class LoginData extends ChangeNotifier {
  String _name = '';
  String _email = '';
  String _password = '';
  bool _isLoading = false;

  String get name => _name;
  String get email => _email;
  String get password => _password;
  bool get isLoading => _isLoading;

  void setName(String value) {
    _name = value;
    notifyListeners();
  }

  void setEmail(String value) {
    _email = value;
    notifyListeners();
  }

  void setPassword(String value) {
    _password = value;
    notifyListeners();
  }

  String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'El nombre es obligatorio';
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'El correo es obligatorio';
    }

    final RegExp emailRegex = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
    if (!emailRegex.hasMatch(value)) {
      return 'Ingresa un correo válido';
    }

    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'La contraseña es obligatoria';
    }

    if (value.length < 6) {
      return 'Debe tener al menos 6 caracteres';
    }

    return null;
  }

  Future<void> submitLogin(BuildContext context) async {
    _isLoading = true;
    notifyListeners();

    await Future<void>.delayed(const Duration(seconds: 2));

    _isLoading = false;
    notifyListeners();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('¡Inicio de sesión exitoso para $_name!')),
    );
  }
}

class LoginFormScreen extends StatefulWidget {
  const LoginFormScreen({super.key});

  @override
  State<LoginFormScreen> createState() => _LoginFormScreenState();
}

class _LoginFormScreenState extends State<LoginFormScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final LoginData loginData = context.read<LoginData>();

    return Scaffold(
      backgroundColor: const Color.fromARGB(
        255,
        46,
        45,
        45,
      ), // Light background
      body: Center(
        child: SizedBox(
          width: 350, // Fixed width
          // Height removed to allow the box to size itself based on content
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color.fromARGB(
                255,
                255,
                255,
                255,
              ), // Light box color
              borderRadius: BorderRadius.circular(5),
              border: Border.all(
                color: Colors.black87,
                width: 2,
              ), // High contrast border
              boxShadow: const <BoxShadow>[
                BoxShadow(
                  color: Colors.black87, // High contrast shadow
                  offset: Offset(4, 4),
                ),
              ],
            ),
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize:
                    MainAxisSize.min, // Make column take minimum vertical space
                crossAxisAlignment:
                    CrossAxisAlignment.center, // Center all elements
                children: <Widget>[
                  // Top text
                  const Text(
                    "Inicio de sesión",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(221, 0, 0, 0), // High contrast text
                    ),
                  ),
                  const Text(
                    "Ingresa tu cuenta para continuar",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: Color.fromARGB(221, 0, 0, 0), // High contrast text
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Google Button
                  _OAuthButton(
                    text: "Continue with Google",
                    icon: Icons.g_mobiledata,
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Google login...")),
                      );
                    },
                  ),

                  const SizedBox(height: 20),

                  // Github Button
                  _OAuthButton(
                    text: "Continue with Facebook",
                    icon: Icons.code,
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Facebook login...")),
                      );
                    },
                  ),

                  const SizedBox(height: 20),

                  // Separator
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Container(
                          height: 3,
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(
                              137,
                              209,
                              209,
                              209,
                            ), // High contrast separator
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8),
                        child: Text(
                          "OR",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Color.fromARGB(
                              221,
                              0,
                              0,
                              0,
                            ), // High contrast text
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          height: 3,
                          decoration: BoxDecoration(
                            color: const Color.fromARGB(
                              137,
                              209,
                              209,
                              209,
                            ), // High contrast separator
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // name Field
                  TextFormField(
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      hintText: "Name",
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 10,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: const BorderSide(
                          color: Color.fromARGB(221, 216, 216, 216),
                          width: 2,
                        ), // High contrast border
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: const BorderSide(
                          color: Color.fromARGB(221, 216, 216, 216),
                          width: 2,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: const BorderSide(
                          color: Color.fromARGB(221, 216, 216, 216),
                          width: 2,
                        ),
                      ),
                    ),
                    onChanged: loginData.setName,
                    validator: loginData.validateName,
                  ),

                  const SizedBox(height: 20),

                  // Email Field
                  TextFormField(
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      hintText: "Email",
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 10,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: const BorderSide(
                          color: Color.fromARGB(221, 216, 216, 216),
                          width: 2,
                        ), // High contrast border
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: const BorderSide(
                          color: Color.fromARGB(221, 216, 216, 216),
                          width: 2,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: const BorderSide(
                          color: Color.fromARGB(221, 216, 216, 216),
                          width: 2,
                        ),
                      ),
                    ),
                    onChanged: loginData.setEmail,
                    validator: loginData.validateEmail,
                  ),

                  const SizedBox(height: 20),

                  // Password Field
                  TextFormField(
                    obscureText: true, // Hide password
                    decoration: InputDecoration(
                      hintText: "Password",
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 10,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: const BorderSide(
                          color: Color.fromARGB(221, 216, 216, 216),
                          width: 2,
                        ), // High contrast border
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: const BorderSide(
                          color: Color.fromARGB(221, 216, 216, 216),
                          width: 2,
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5),
                        borderSide: const BorderSide(
                          color: Color.fromARGB(221, 216, 216, 216),
                          width: 2,
                        ),
                      ),
                    ),
                    onChanged: loginData.setPassword,
                    validator: loginData.validatePassword,
                  ),

                  const SizedBox(height: 20),

                  // Continue Button
                  Consumer<LoginData>(
                    builder:
                        (BuildContext context, LoginData model, Widget? child) {
                          return _OAuthButton(
                            text: "Continue",
                            icon: Icons.double_arrow,
                            onPressed: model.isLoading
                                ? null
                                : () {
                                    if (_formKey.currentState!.validate()) {
                                      model.submitLogin(context);
                                    }
                                  },
                            isLoading: model.isLoading,
                          );
                        },
                  ),
                  const SizedBox(height: 16),
                  // Prompt to register if user doesn't have an account
                  const Text(
                    "Aun no tienes cuenta. Regístrate",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black54,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OAuthButton extends StatelessWidget {
  const _OAuthButton({
    required this.text,
    required this.icon,
    required this.onPressed,
    this.isLoading = false,
  });

  final String text;
  final IconData icon;
  final VoidCallback? onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: isLoading
          ? const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                color: Colors.black87,
                strokeWidth: 2,
              ), // High contrast spinner
            )
          : Icon(icon, color: Colors.black87), // High contrast icon
      label: Text(
        text,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: Colors.black87, // High contrast text
        ),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white, // Light button background
        minimumSize: const Size(250, 40),
        side: const BorderSide(
          color: Colors.black87,
          width: 2,
        ), // High contrast border
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        shadowColor: Colors.black87, // High contrast shadow
        elevation: 4,
      ),
    );
  }
}

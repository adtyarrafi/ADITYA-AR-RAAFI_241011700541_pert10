import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fluttertoast/fluttertoast.dart';
import '../pages/home_page.dart';

class LoginPage extends StatefulWidget {
  final VoidCallback onClickedRegister;

  const LoginPage({
    super.key,
    required this.onClickedRegister,
  });

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  final _formKey = GlobalKey<FormState>();

  final TextEditingController _emailController =
      TextEditingController();

  final TextEditingController _passwordController =
      TextEditingController();

  bool _isLoading = false;

  Future<void> _login() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      try {
        UserCredential userCredential =
            await _auth.signInWithEmailAndPassword(
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
        );

        if (userCredential.user != null) {
          Fluttertoast.showToast(
            msg: "Login Successful",
          );

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => const HomePage(),
            ),
          );
        }
      } on FirebaseAuthException catch (e) {
        Fluttertoast.showToast(
          msg: e.message ?? "Login Failed",
        );
      }

      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade50,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Card(
                elevation: 10,
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize:
                          MainAxisSize.min,
                      children: [

                        const Icon(
                          Icons.lock_outline,
                          size: 90,
                          color: Colors.blue,
                        ),

                        const SizedBox(height: 15),

                        const Text(
                          "Welcome Back",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 8),

                        const Text(
                          "Login untuk melanjutkan",
                          style: TextStyle(
                            color: Colors.grey,
                          ),
                        ),

                        const SizedBox(height: 30),

                        TextFormField(
                          controller:
                              _emailController,
                          validator: (value) {
                            if (value == null ||
                                value.isEmpty) {
                              return "Email wajib diisi";
                            }
                            return null;
                          },
                          decoration:
                              InputDecoration(
                            labelText: "Email",
                            prefixIcon:
                                const Icon(
                              Icons.email,
                            ),
                            border:
                                OutlineInputBorder(
                              borderRadius:
                                  BorderRadius
                                      .circular(
                                          12),
                            ),
                          ),
                        ),

                        const SizedBox(
                            height: 15),

                        TextFormField(
                          controller:
                              _passwordController,
                          obscureText: true,
                          validator: (value) {
                            if (value == null ||
                                value.isEmpty) {
                              return "Password wajib diisi";
                            }
                            return null;
                          },
                          decoration:
                              InputDecoration(
                            labelText:
                                "Password",
                            prefixIcon:
                                const Icon(
                              Icons.lock,
                            ),
                            border:
                                OutlineInputBorder(
                              borderRadius:
                                  BorderRadius
                                      .circular(
                                          12),
                            ),
                          ),
                        ),

                        const SizedBox(
                            height: 25),

                        SizedBox(
                          width:
                              double.infinity,
                          height: 50,
                          child:
                              ElevatedButton(
                            onPressed:
                                _isLoading
                                    ? null
                                    : _login,
                            style:
                                ElevatedButton
                                    .styleFrom(
                              shape:
                                  RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(
                                        12),
                              ),
                            ),
                            child: _isLoading
                                ? const CircularProgressIndicator(
                                    color: Colors
                                        .white,
                                  )
                                : const Text(
                                    "LOGIN",
                                    style:
                                        TextStyle(
                                      fontSize:
                                          16,
                                    ),
                                  ),
                          ),
                        ),

                        const SizedBox(
                            height: 15),

                        Row(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .center,
                          children: [
                            const Text(
                              "Belum punya akun?",
                            ),
                            TextButton(
                              onPressed: widget
                                  .onClickedRegister,
                              child:
                                  const Text(
                                "Register",
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

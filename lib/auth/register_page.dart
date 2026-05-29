import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fluttertoast/fluttertoast.dart';

class RegisterPage extends StatefulWidget {
  final VoidCallback onClickedLogin;

  const RegisterPage({
    super.key,
    required this.onClickedLogin,
  });

  @override
  State<RegisterPage> createState() =>
      _RegisterPageState();
}

class _RegisterPageState
    extends State<RegisterPage> {
  final FirebaseAuth _auth =
      FirebaseAuth.instance;

  final _formKey = GlobalKey<FormState>();

  final TextEditingController
      _emailController =
      TextEditingController();

  final TextEditingController
      _passwordController =
      TextEditingController();

  bool _isLoading = false;

  Future<void> _register() async {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _isLoading = true;
      });

      try {
        await _auth.createUserWithEmailAndPassword(
          email: _emailController.text.trim(),
          password:
              _passwordController.text.trim(),
        );

        Fluttertoast.showToast(
          msg: "Registration Successful",
        );

        widget.onClickedLogin();
      } on FirebaseAuthException catch (e) {
        Fluttertoast.showToast(
          msg: e.message ?? "Register Failed",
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
              padding:
                  const EdgeInsets.all(24),
              child: Card(
                elevation: 10,
                shape:
                    RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(
                          20),
                ),
                child: Padding(
                  padding:
                      const EdgeInsets.all(
                          24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize:
                          MainAxisSize.min,
                      children: [

                        const Icon(
                          Icons.person_add_alt_1,
                          size: 90,
                          color: Colors.blue,
                        ),

                        const SizedBox(
                            height: 15),

                        const Text(
                          "Create Account",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(
                            height: 8),

                        const Text(
                          "Daftar akun baru",
                          style: TextStyle(
                            color:
                                Colors.grey,
                          ),
                        ),

                        const SizedBox(
                            height: 30),

                        TextFormField(
                          controller:
                              _emailController,
                          validator:
                              (value) {
                            if (value ==
                                    null ||
                                value
                                    .isEmpty) {
                              return "Email wajib diisi";
                            }
                            return null;
                          },
                          decoration:
                              InputDecoration(
                            labelText:
                                "Email",
                            prefixIcon:
                                const Icon(
                              Icons.email,
                            ),
                            border:
                                OutlineInputBorder(
                              borderRadius:
                                  BorderRadius.circular(
                                      12),
                            ),
                          ),
                        ),

                        const SizedBox(
                            height: 15),

                        TextFormField(
                          controller:
                              _passwordController,
                          obscureText:
                              true,
                          validator:
                              (value) {
                            if (value ==
                                    null ||
                                value
                                    .length <
                                    6) {
                              return "Password minimal 6 karakter";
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
                                  BorderRadius.circular(
                                      12),
                            ),
                          ),
                        ),

                        const SizedBox(
                            height: 25),

                        SizedBox(
                          width: double
                              .infinity,
                          height: 50,
                          child:
                              ElevatedButton(
                            onPressed:
                                _isLoading
                                    ? null
                                    : _register,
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
                                    "REGISTER",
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
                              "Sudah punya akun?",
                            ),
                            TextButton(
                              onPressed: widget
                                  .onClickedLogin,
                              child:
                                  const Text(
                                "Login",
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
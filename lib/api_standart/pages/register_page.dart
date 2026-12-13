import 'package:belajar_flutter_mi2c/api_standart/models/register_model.dart';
import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final username = TextEditingController();
  final email = TextEditingController();
  final password = TextEditingController();
  final fullname = TextEditingController();

  bool showPassword = false;
  bool isLoading = false;

  final formKey = GlobalKey<FormState>();

  Future<RegisterModel> register(
    String username,
    String email,
    String password,
    String fullname,
  ) async {
    final response = await http.post(
      Uri.parse("http://localhost:8080/api-berita-trpl3d/register.php"),
      body: {
        "username": username,
        "email": email,
        "password": password,
        "fullname": fullname,
      },
    );

    return registerModelFromJson(response.body);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: const Color(0xFF242424),

      appBar: AppBar(
        backgroundColor: const Color(0xFF242424),
        title: const Text("Register"),
        elevation: 0,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: formKey,

          child: ListView(
            children: [
              const SizedBox(height: 20),

              inputField("Username", username, Icons.person),

              inputField(
                "Email",
                email,
                Icons.email,
                type: TextInputType.emailAddress,
              ),

              TextFormField(
                controller: password,
                obscureText: !showPassword,
                validator: (value) =>
                    value!.isEmpty ? "Password wajib diisi" : null,
                decoration: InputDecoration(
                  labelText: "Password",
                  prefixIcon: const Icon(Icons.lock),
                  suffixIcon: IconButton(
                    icon: Icon(
                      showPassword ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        showPassword = !showPassword;
                      });
                    },
                  ),
                  border: const OutlineInputBorder(),
                ),
              ),

              const SizedBox(height: 20),

              inputField("Fullname", fullname, Icons.badge),

              const SizedBox(height: 30),

              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(16),
                ),

                onPressed: isLoading
                    ? null
                    : () async {
                        setState(() => isLoading = true);
                        try {
                          final hasilRegister = await register(
                            username.text,
                            email.text,
                            password.text,
                            fullname.text,
                          );

                          if (hasilRegister.success) {
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(hasilRegister.message),
                                backgroundColor: Colors.red,
                              ),
                            );
                          }
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Terjadi kesalahan: $e"),
                              backgroundColor: Colors.red,
                            ),
                          );
                        } finally {
                          setState(() => isLoading = false);
                        }
                      },

                child: isLoading
                    ? const SizedBox(
                        height: 22,
                        width: 22,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text(
                        "REGISTER",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget inputField(
    String label,
    TextEditingController controller,
    IconData icon, {
    TextInputType type = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),

      child: TextFormField(
        controller: controller,
        keyboardType: type,

        validator: (value) => value!.isEmpty ? "$label wajib diisi" : null,

        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}

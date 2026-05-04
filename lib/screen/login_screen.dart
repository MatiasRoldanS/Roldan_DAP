import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class login_screen extends StatelessWidget {
  const login_screen({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController gmail = TextEditingController();
    TextEditingController password = TextEditingController();

    return Theme(
      data: ThemeData(
        primaryColor: Colors.lightBlue,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.lightBlue,
          primary: Colors.lightBlue,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.lightBlue,
          foregroundColor: Colors.white,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.lightBlue,
            foregroundColor: Colors.white,
          ),
        ),
        inputDecorationTheme: const InputDecorationTheme(
          labelStyle: TextStyle(color: Colors.lightBlue),
          enabledBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.lightBlue),
          ),
          focusedBorder: UnderlineInputBorder(
            borderSide: BorderSide(color: Colors.lightBlue, width: 2),
          ),
        ),
      ),
      child: Scaffold(
        appBar: AppBar(title: const Text("Login")),
        body: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              TextField(
                controller: gmail,
                decoration: const InputDecoration(labelText: 'Usuario'),
              ),
              TextField(
                controller: password,
                decoration: const InputDecoration(labelText: 'Contraseña'),
                obscureText: true,
              ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: () {
                  if (gmail.text == "mati@gmail.com" &&
                      password.text == "123456") {
                    context.go('/home');
                  } else {
                    if (gmail.text.contains(" ")) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("El mail no debe contener espacios"),
                        ),
                      );
                    } else if (password.text.contains(" ")) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            "La contraseña no debe contener espacios",
                          ),
                        ),
                      );
                    } else if (gmail.text.contains(".")) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("El gmail debe contener un ."),
                        ),
                      );
                    } else if (gmail.text.contains("@")) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("El gmail debe contener @"),
                        ),
                      );
                    } else if (password.text.length <= 5) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            "La contraseña debe contener al menos 6 caracteres",
                          ),
                        ),
                      );
                    } else if (password.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("La contraseña está vacía"),
                        ),
                      );
                    } else if (gmail.text.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("El mail está vacío")),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            "La contraseña y/o el gmail son incorrectos",
                          ),
                        ),
                      );
                    }
                  }
                },
                child: const Text("Entrar"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/auth_provider.dart';
import 'register_view.dart';
import '../providers/notification_provider.dart';
import '../providers/user_provider.dart';

class LoginView extends ConsumerStatefulWidget {
  const LoginView({super.key});

  @override
  ConsumerState<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends ConsumerState<LoginView> {

  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();

  bool cargando = false;

  @override
  Widget build(BuildContext context) {

    final auth = ref.read(authProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Iniciar sesión"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [

            TextField(
              controller: emailCtrl,
              decoration: const InputDecoration(
                labelText: "Correo",
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: passwordCtrl,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Contraseña",
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton(

              onPressed: cargando ? null : () async {
                setState(() {
                  cargando = true;
                });

                final error = await auth.login(
                  email: emailCtrl.text.trim(),
                  password: passwordCtrl.text.trim(),
                );

                setState(() {
                  cargando = false;
                });

                if(error != null){

                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(error)),
                  );
                }else {
                  final firebaseUser = FirebaseAuth.instance.currentUser!;

                  final token = await ref.read(notificationProvider).obtenerToken();

                  if(token != null){
                    await ref.read(userServiceProvider).actualizarToken(
                      firebaseUser.uid, 
                      token
                    );
                  }
                }
              },

              child: const Text("Iniciar sesión"),

            ),

            TextButton(

              onPressed: (){

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const RegisterView(),
                  ),
                );
              },

              child: const Text("Crear cuenta"),

            )
          ],
        ),
      ),
    );
  }
}
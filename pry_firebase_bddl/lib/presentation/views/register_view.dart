import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pry_firebase_bddl/presentation/providers/notification_provider.dart';
import '../providers/auth_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../domain/models/usuario.dart';
import '../providers/user_provider.dart';
import '../providers/notification_provider.dart';

class RegisterView extends ConsumerStatefulWidget {
  const RegisterView({super.key});

  @override
  ConsumerState<RegisterView> createState() => _RegisterViewState();
}

class _RegisterViewState extends ConsumerState<RegisterView> {

  final emailCtrl = TextEditingController();
  final passwordCtrl = TextEditingController();

  bool cargando = false;

  @override
  Widget build(BuildContext context) {

    final auth = ref.read(authProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Registrarse"),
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

              onPressed: cargando
                  ? null
                  : () async {

                setState(() {
                  cargando = true;
                });

                final error = await auth.registrar(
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

                }else{
                  final firebaseUser = FirebaseAuth.instance.currentUser!;

                  await ref.read(userServiceProvider).guardarUsuario(
                    Usuario(
                      uid: firebaseUser.uid, 
                      email: firebaseUser.email!, 
                      nombre: firebaseUser.email!.split('@')[0],
                      token: ""
                    )
                  );

                  final token = await ref.read(notificationProvider).obtenerToken();
                  if(token != null){
                    await ref.read(userServiceProvider).actualizarToken(
                      firebaseUser.uid, 
                      token
                    );
                  }
                }

              },

              child: const Text("Registrarse"),

            )

          ],
        ),
      ),
    );
  }
}
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/user_provider.dart';
import 'chat_view.dart';

class UsersView extends ConsumerWidget {

  const UsersView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final usuariosAsync = ref.watch(usuariosProvider);

    final uidActual = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(

      appBar: AppBar(

        title: const Text("Usuarios"),

      ),

      body: usuariosAsync.when(

        data: (usuarios){

          final lista = usuarios
              .where((u)=>u.uid!=uidActual)
              .toList();

          if(lista.isEmpty){

            return const Center(
              child: Text("No hay usuarios"),
            );

          }

          return ListView.builder(

            itemCount: lista.length,

            itemBuilder: (_,i){

              final usuario = lista[i];

              return ListTile(

                leading: const CircleAvatar(
                  child: Icon(Icons.person),
                ),

                title: Text(usuario.nombre),

                subtitle: Text(usuario.email),

                onTap: (){

                  Navigator.push(

                    context,

                    MaterialPageRoute(

                      builder: (_)=>ChatView(
                        usuarioDestino: usuario,
                      ),

                    ),

                  );

                },

              );

            },

          );

        },

        loading: ()=>const Center(
          child:CircularProgressIndicator(),
        ),

        error:(e,s)=>Center(
          child:Text(e.toString()),
        ),

      ),

    );

  }

}
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/chat_provider.dart';
import '../../domain/models/mensaje.dart';
import '../providers/auth_provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../domain/models/usuario.dart';

class ChatView extends ConsumerWidget {
  final Usuario usuarioDestino;

  ChatView({
    super.key,
    required this.usuarioDestino
  });

  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final service = ref.read(firebaseServiceProvider);
    final uidActual = FirebaseAuth.instance.currentUser!.uid;
    final chatId = service.obtenerChatId(
      uidActual,
      usuarioDestino.uid,
    );
    final mensajesAsync = ref.watch(
      mensajesProvider(chatId)
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(usuarioDestino.nombre),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () async{
              await ref.read(authProvider).logout();
            }, 
            icon: const Icon(Icons.logout)
          )
        ],
      ),
      body: Column(
        children: [
          //  MENSAJES
          Expanded(
            child: mensajesAsync.when(
              data: (mensajes) => ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: mensajes.length,
                itemBuilder: (_, i) {
                  final lista = mensajes.reversed.toList();
                  final m = lista[i];
                  final esMio = m.emisor == uidActual;

                  return Align(
                    alignment:
                    esMio ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      padding: const EdgeInsets.all(12),
                      constraints: const BoxConstraints(maxWidth: 280),
                      decoration: BoxDecoration(
                        color: esMio
                            ? Colors.blueAccent
                            : Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        crossAxisAlignment: esMio
                            ? CrossAxisAlignment.end
                            : CrossAxisAlignment.start,
                        children: [
                          Text(
                            m.texto,
                            style: TextStyle(
                              color: esMio ? Colors.white : Colors.black,
                              fontSize: 16,
                            ),
                          ),

                          const SizedBox(height: 4),

                          Text(
                            esMio ? "Tu" : usuarioDestino.nombre,
                            style: TextStyle(
                              fontSize: 11,
                              color: esMio ? Colors.white70 : Colors.black54,
                            ),
                          ),

                          Text(
                            TimeOfDay.fromDateTime(
                              DateTime.fromMillisecondsSinceEpoch(m.timestamp),
                            ).format(context),
                            style: TextStyle(
                              fontSize: 10,
                              color: esMio ? Colors.white70 : Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              loading: () =>
              const Center(child: CircularProgressIndicator()),
              error: (e, _) =>
                  Center(child: Text('Error: $e')),
            ),
          ),

          // INPUT DE MENSAJE
          SafeArea(
            child: Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: controller,
                      decoration: InputDecoration(
                        hintText: 'Escribe un mensaje...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                        contentPadding:
                        const EdgeInsets.symmetric(horizontal: 12),
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  IconButton(
                    icon: const Icon(Icons.send, color: Colors.blue),
                    onPressed: () async {

                      if(controller.text.trim().isEmpty){
                        return;
                      }

                      await service.enviarMensaje(
                        chatId, 
                        Mensaje(
                          emisor: uidActual,
                          receptor: usuarioDestino.uid,
                          nombreEmisor: FirebaseAuth.instance.currentUser!.email!,
                          nombreReceptor: usuarioDestino.nombre,
                          texto: controller.text.trim(),
                          timestamp: DateTime.now().millisecondsSinceEpoch,
                        ),
                      );
                      controller.clear();
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
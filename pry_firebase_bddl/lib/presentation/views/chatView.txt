import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/chat_provider.dart';
import '../../domain/models/mensaje.dart';

class ChatView extends ConsumerWidget {
  ChatView({super.key});

  final TextEditingController controller = TextEditingController();
  final String usuario = 'UsuarioDemo';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mensajesAsync = ref.watch(mensajesProvider);
    final service = ref.read(firebaseServiceProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chat en Tiempo Real'),
      ),
      body: Column(
        children: [
          Expanded(
            child: mensajesAsync.when(
              data: (mensajes) => ListView.builder(
                itemCount: mensajes.length,
                itemBuilder: (_, i) {
                  final mensaje = mensajes[i];

                  return ListTile(
                    title: Text(mensaje.texto),
                    subtitle: Text(mensaje.autor),
                  );
                },
              ),
              loading: () => const Center(
                child: CircularProgressIndicator(),
              ),
              error: (error, stackTrace) => Center(
                child: Text('Error: $error'),
              ),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  decoration: const InputDecoration(
                    hintText: 'Escribe un mensaje...',
                    border: OutlineInputBorder(),
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.send),
                onPressed: () {
                  final texto = controller.text.trim();

                  if (texto.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Ingrese un mensaje'),
                      ),
                    );
                    return;
                  }

                  service.enviarMensaje(
                    Mensaje(
                      texto: texto,
                      autor: usuario,
                      timestamp: DateTime.now().millisecondsSinceEpoch,
                    ),
                  );

                  controller.clear();
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}
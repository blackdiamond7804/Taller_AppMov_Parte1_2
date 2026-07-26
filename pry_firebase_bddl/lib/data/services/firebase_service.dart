import 'package:firebase_database/firebase_database.dart';
import '../../domain/models/mensaje.dart';

class FirebaseService {

  String obtenerChatId(String uid1, String uid2){

    final lista = [uid1, uid2]..sort();
    return "${lista[0]}_${lista[1]}";

  }

  Future<void> enviarMensaje(
      String chatId,
      Mensaje mensaje,
    ) async {

    final ref = FirebaseDatabase.instance.ref("chats/$chatId");
    await ref.push().set(mensaje.toJson());

  }

  Stream<List<Mensaje>> recibirMensajes(String chatId){

    final ref = FirebaseDatabase.instance.ref("chats/$chatId");

    return ref.onValue.map((event){

      final data = event.snapshot.value as Map<dynamic,dynamic>?;
      if(data==null) return [];
      final mensajes = data.values.map((e)=>Mensaje.fromJson(e)).toList();

      mensajes.sort((a,b)=>a.timestamp.compareTo(b.timestamp));

      return mensajes;
    });
  }
}
import 'package:firebase_database/firebase_database.dart';
import '../../domain/models/mensaje.dart';

class FirebaseService {
  final DatabaseReference _ref = FirebaseDatabase.instance.ref('chats/general');

  //metodo para enviar el mensaje
  void enviarMensaje(Mensaje mensaje){
    _ref.push().set(mensaje.toJson());
  }

  DatabaseReference get mensajeRef => _ref;
}
import 'package:firebase_database/firebase_database.dart';
import '../../domain/models/usuario.dart';

class UserService {

  final DatabaseReference _ref = FirebaseDatabase.instance.ref("usuarios");

  Future<void> guardarUsuario(Usuario usuario) async {
    await _ref.child(usuario.uid).set(usuario.toJson());
  }

  Stream<List<Usuario>> obtenerUsuarios(){
    return _ref.onValue.map((event){
      final data = event.snapshot.value as Map<dynamic, dynamic>?;
      if(data == null) return [];

      return data.values.map((e) => Usuario.fromJson(e)).toList();
    });
  }

  Future<void> actualizarToken(
    String uid,
    String token,
  ) async {

    await _ref.child(uid).update({
      "token": token,
    });

  }
}
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/services/user_service.dart';
import '../../domain/models/usuario.dart';

final userServiceProvider = Provider<UserService>((ref) => UserService());

final usuariosProvider = StreamProvider<List<Usuario>>((ref){
  return ref.read(userServiceProvider).obtenerUsuarios();
});
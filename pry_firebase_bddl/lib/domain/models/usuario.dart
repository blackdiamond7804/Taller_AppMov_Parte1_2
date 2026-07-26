class Usuario {

  final String uid;
  final String email;
  final String nombre;
  final String? token;

  Usuario({
    required this.uid,
    required this.email,
    required this.nombre,
    this.token,
  });

  factory Usuario.fromJson(Map<dynamic, dynamic> json) {
    return Usuario(
      uid: json['uid'],
      email: json['email'],
      nombre: json['nombre'],
      token: json['token'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'email': email,
      'nombre': nombre,
      'token': token,
    };
  }
}
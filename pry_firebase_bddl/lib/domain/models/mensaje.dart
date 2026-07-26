class Mensaje {

  final String emisor;
  final String receptor;
  final String nombreEmisor;
  final String nombreReceptor;
  final String texto;
  final int timestamp;

  Mensaje({
    required this.emisor,
    required this.receptor,
    required this.texto,
    required this.timestamp, 
    required this.nombreEmisor, 
    required this.nombreReceptor,
  });

  factory Mensaje.fromJson(Map<dynamic, dynamic> json) {
    return Mensaje(
      emisor: json["emisor"],
      receptor: json["receptor"],
      texto: json["texto"],
      timestamp: json["timestamp"],
      nombreEmisor: json["nombreEmisor"],
      nombreReceptor: json["nombreReceptor"]
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "emisor": emisor,
      "receptor": receptor,
      "texto": texto,
      "timestamp": timestamp,
      "nombreEmisor": nombreEmisor,
      "nombreReceptor": nombreReceptor
    };
  }
}
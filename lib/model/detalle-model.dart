import 'dart:convert';

List<DetalleModel> detalleFromJson(String str) => List<DetalleModel>.from(json.decode(str).map((x) => DetalleModel.fromJson(x)));
String detallesModelToJson(List<DetalleModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class DetalleModel {
  DetalleModel({
    required this.id_detalle,
    required this.id_programa,
    required this.id_song,
  });

  int id_detalle;
  int id_programa;
  int id_song;

  factory DetalleModel.fromJson(Map<String, dynamic> json) => DetalleModel(
    id_detalle: int.parse(json["id_detalle"]),
    id_programa: int.parse(json["id_programa"]),
    id_song: int.parse(json["id_song"]),
  );

  factory DetalleModel.fromMap(Map<String, dynamic> json) => DetalleModel(
      id_detalle: json["id_detalle"],
      id_programa: json["id_programa"],
      id_song: json["id_song"]

  );

  Map<String, dynamic> toJson() => {
    "id_detalle": id_detalle,
    "id_programa": id_programa,
    "id_programa": id_song,
  };
  Map<String,dynamic> toMap(){
    return {
      'id_detalle': id_detalle,
      'id_programa': id_programa,
      'id_song': id_song,
    };
  }
}


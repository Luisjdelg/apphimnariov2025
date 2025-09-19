import 'dart:convert';

List<ProgramaModel> programaFromJson(String str) => List<ProgramaModel>.from(json.decode(str).map((x) => ProgramaModel.fromJson(x)));
String programasModelToJson(List<ProgramaModel> data) => json.encode(List<dynamic>.from(data.map((x) => x.toJson())));

class ProgramaModel {
  ProgramaModel({
    required this.id_programa,
    required this.name_programa,
  });


  int id_programa;
  String name_programa;
  factory ProgramaModel.fromJson(Map<String, dynamic> json) => ProgramaModel(
    id_programa: int.parse(json["id_programa"]),
    name_programa: json["name_programa"],
  );

  factory ProgramaModel.fromMap(Map<String, dynamic> json) => ProgramaModel(
      id_programa: json["id_programa"],
      name_programa: json["name_programa"]
  );



  Map<String, dynamic> toJson() => {
    "id_programa": name_programa,
    "name_programa": name_programa,
  };
  Map<String,dynamic> toMap(){
    return {
      'id_programa': name_programa,
      'name_programa': name_programa,
    };
  }
}


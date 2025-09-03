// To parse this JSON data, do
//
//     final treatment = treatmentFromJson(jsonString);
//
// class Treatment {
//   final int id;
//   final String name;
//   final String description;
//    int? duration;
//    String? icon;
//   final String type;
//   final dynamic lasting;
//
//   Treatment({
//     required this.id,
//     required this.name,
//     required this.description,
//      this.duration,
//      this.icon,
//     this.lasting,
//     required this.type,
//   });
//
//   factory Treatment.fromJson(Map<String, dynamic> json) => Treatment(
//     id: json["id"],
//     name: json["name"],
//     description: json["description"],
//     duration: json["duration"],
//     icon: json["icon"],
//     type: json["type"],
//     lasting: json["lasting"],
//   );
// }

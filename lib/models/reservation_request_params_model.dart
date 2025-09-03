class ReservationRequestParamsModel {
  ReservationRequestParamsModel({
    required this.from,
    required this.to,
    required this.date,
     this.note,
     this.patientId,
    required this.treatmentId,
  });

  final String? from;
  final String? to;
  final DateTime? date;
  final String? note;
  final String? patientId;
  final String? treatmentId;

  factory ReservationRequestParamsModel.fromJson(Map<String, dynamic> json){
    return ReservationRequestParamsModel(
      from: json["from"],
      to: json["to"],
      date: DateTime.tryParse(json["date"] ?? ""),
      note: json["note"],
      patientId: json["patient-id"],
      treatmentId: json["treatment_id"],
    );
  }

  Map<String, dynamic> toJson() => {
    "from": from,
    "to": to,
    "date": "${date?.year.toString().padLeft(4,'0')}-${date?.month.toString().padLeft(2,'0')}-${date?.day.toString().padLeft(2,'0')}",
    "note": note,
    "patient-id": patientId,
    "treatment_id": treatmentId,
  };

  @override
  String toString(){
    return "$from, $to, $date, $note, $patientId, $treatmentId, ";
  }
}

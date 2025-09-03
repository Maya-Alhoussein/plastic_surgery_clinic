

class ReservationAvailableTimesModel {
  final String from;
   String? to;

  ReservationAvailableTimesModel({
    required this.from,
     this.to,
  });

  factory ReservationAvailableTimesModel.fromJson(Map<String, dynamic> json) {
    return ReservationAvailableTimesModel(
      from: json['from'],
      to: json['to'],
    );
  }
}

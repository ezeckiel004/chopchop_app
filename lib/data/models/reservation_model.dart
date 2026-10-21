enum ReservationStatus {
  pending,
  confirmed,
  cancelled,
  completed,
}

class ReservationModel {
  final String id;
  final String restaurantId;
  final String restaurantName;
  final String customerName;
  final String customerPhone;
  final DateTime date;
  final String time;
  final int partySize;
  final String? specialRequests;
  final ReservationStatus status;

  const ReservationModel({
    required this.id,
    required this.restaurantId,
    required this.restaurantName,
    required this.customerName,
    required this.customerPhone,
    required this.date,
    String? time,
    String? timeSlot,
    int? partySize,
    int? numberOfGuests,
    this.specialRequests,
    this.status = ReservationStatus.confirmed,
  })  : time = time ?? timeSlot ?? '20:00',
        partySize = partySize ?? numberOfGuests ?? 2;

  String get timeSlot => time;
  int get numberOfGuests => partySize;

  ReservationModel copyWith({
    String? id,
    String? restaurantId,
    String? restaurantName,
    String? customerName,
    String? customerPhone,
    DateTime? date,
    String? time,
    int? partySize,
    String? specialRequests,
    ReservationStatus? status,
  }) {
    return ReservationModel(
      id: id ?? this.id,
      restaurantId: restaurantId ?? this.restaurantId,
      restaurantName: restaurantName ?? this.restaurantName,
      customerName: customerName ?? this.customerName,
      customerPhone: customerPhone ?? this.customerPhone,
      date: date ?? this.date,
      time: time ?? this.time,
      partySize: partySize ?? this.partySize,
      specialRequests: specialRequests ?? this.specialRequests,
      status: status ?? this.status,
    );
  }
}

class Room {
  String tenantName;
  int months;
  int price;
  String roomNumber;

  Room({
    required this.tenantName,
    required this.months,
    required this.price,
    required this.roomNumber,
  });

  Map<String, dynamic> toJson() => {
        'tenantName': tenantName,
        'months': months,
        'price': price,
        'roomNumber': roomNumber,
      };

  factory Room.fromJson(Map<String, dynamic> json) => Room(
        tenantName: json['tenantName'],
        months: json['months'],
        price: json['price'],
        roomNumber: json['roomNumber'],
      );
}

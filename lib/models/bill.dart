class Bill {
  String room;
  int roomFee;
  int electric;
  int water;
  int wifi;
  int trash;
  bool isPaid;

  Bill({
    required this.room,
    required this.roomFee,
    required this.electric,
    required this.water,
    required this.wifi,
    required this.trash,
    this.isPaid = false,
  });

  int get total => roomFee + electric + water + wifi + trash;

  Map<String, dynamic> toJson() => {
        'room': room,
        'roomFee': roomFee,
        'electric': electric,
        'water': water,
        'wifi': wifi,
        'trash': trash,
        'isPaid': isPaid,
      };

  factory Bill.fromJson(Map<String, dynamic> json) => Bill(
        room: json['room'],
        roomFee: json['roomFee'],
        electric: json['electric'],
        water: json['water'],
        wifi: json['wifi'],
        trash: json['trash'],
        isPaid: json['isPaid'],
      );
}

class Tenant {
  String name;
  String phone;
  String cccd;
  String room;

  Tenant({
    required this.name,
    required this.phone,
    required this.cccd,
    required this.room,
  });

  Map<String, dynamic> toJson() => {
        'name': name,
        'phone': phone,
        'cccd': cccd,
        'room': room,
      };

  factory Tenant.fromJson(Map<String, dynamic> json) => Tenant(
        name: json['name'],
        phone: json['phone'],
        cccd: json['cccd'],
        room: json['room'],
      );
}

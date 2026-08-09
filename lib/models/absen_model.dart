class AbsenModel {
  final String id;
  final String userId;
  final String userName;
  final String type;
  final String date;
  final String time;
  final String photo;
  final double latitude;
  final double longitude;
  final String locationName;
  final String status;

  AbsenModel({
    required this.id,
    required this.userId,
    required this.userName,
    required this.type,
    required this.date,
    required this.time,
    required this.photo,
    required this.latitude,
    required this.longitude,
    required this.locationName,
    required this.status,
  });

  factory AbsenModel.fromJson(Map<String, dynamic> json) {
    return AbsenModel(
      id: json['id'] ?? '',
      userId: json['userId'] ?? '',
      userName: json['userName'] ?? '',
      type: json['type'] ?? '',
      date: json['date'] ?? '',
      time: json['time'] ?? '',
      photo: json['photo'] ?? '',
      latitude: json['latitude'] ?? 0.0,
      longitude: json['longitude'] ?? 0.0,
      locationName: json['locationName'] ?? '',
      status: json['status'] ?? 'pending',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'userName': userName,
      'type': type,
      'date': date,
      'time': time,
      'photo': photo,
      'latitude': latitude,
      'longitude': longitude,
      'locationName': locationName,
      'status': status,
    };
  }
}

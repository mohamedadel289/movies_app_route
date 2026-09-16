class UserModel {
  final String id;
  final String name;
  final String email;
  final String phone;
  final int avatarId;
  final List<String> history;
  final List<String> watchlist;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.avatarId = 1,
    this.history = const [],
    this.watchlist = const [],
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phone: json['phone'] ?? '',
      avatarId: json['avatarId'] ?? 1,
      history: List<String>.from(json['history'] ?? []),
      watchlist: List<String>.from(json['watchlist'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'avatarId': avatarId,
      'history': history,
      'watchlist': watchlist,
    };
  }
}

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
    final history = json['history'];
    final watchlist = json['watchlist'];

    return UserModel(
      id: json['id']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      phone: json['phone']?.toString() ?? '',
      avatarId: json['avatarId'] is int ? json['avatarId'] as int : 1,
      history: history is List
          ? history.whereType<String>().toList()
          : const [],
      watchlist: watchlist is List
          ? watchlist.whereType<String>().toList()
          : const [],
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

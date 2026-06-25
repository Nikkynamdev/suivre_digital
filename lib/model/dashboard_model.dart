class DashboardModel {
  bool status;
  String message;
  DashboardData data;

  DashboardModel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory DashboardModel.fromJson(Map<String, dynamic> json) {
    return DashboardModel(
      status: json["status"] ?? false,
      message: json["message"] ?? "",
      data: DashboardData.fromJson(json["data"]),
    );
  }
}

class DashboardData {
  int id;
  String name;
  String email;
  String mobile;
  String role;
  String username;
  String createdAt;
  Wallet wallet;

  DashboardData({
    required this.id,
    required this.name,
    required this.email,
    required this.mobile,
    required this.role,
    required this.username,
    required this.createdAt,
    required this.wallet,
  });

  factory DashboardData.fromJson(Map<String, dynamic> json) {
    return DashboardData(
      id: json["id"] ?? 0,
      name: json["name"] ?? "",
      email: json["email"] ?? "",
      mobile: json["mobile"] ?? "",
      role: json["role"] ?? "",
      username: json["username"] ?? "",
      createdAt: json["created_at"] ?? "",
      wallet: Wallet.fromJson(json["wallet"] ?? {}),
    );
  }
}

class Wallet {
  int id;
  String userId;
  String role;
  String balance;
  String creditCardWallet;
  String collection;
  String hold;

  Wallet({
    required this.id,
    required this.userId,
    required this.role,
    required this.balance,
    required this.creditCardWallet,
    required this.collection,
    required this.hold,
  });

  factory Wallet.fromJson(Map<String, dynamic> json) {
    return Wallet(
      id: json["id"] ?? 0,
      userId: json["user_id"] ?? "",
      role: json["role"] ?? "",
      balance: json["balance"] ?? "0.00",
      creditCardWallet: json["credit_card_wallet"] ?? "0.00",
      collection: json["collection"] ?? "0.00",
      hold: json["hold"] ?? "0.00",
    );
  }
}
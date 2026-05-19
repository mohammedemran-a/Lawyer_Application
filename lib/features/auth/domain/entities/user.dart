class User {
  final int id;
  final String name;
  final String email;
  final String userType; // client | lawyer | admin
  final int? profileId;
  final bool isActive;
  final List<String> roles;
  final Map<String, dynamic> profile; // بيانات المحامي أو العميل التفصيلية

  const User({
    required this.id,
    required this.name,
    required this.email,
    required this.userType,
    this.profileId,
    required this.isActive,
    required this.roles,
    this.profile = const {},
  });

  bool get isLawyer => userType == 'lawyer';
  bool get isClient => userType == 'client';
  bool get isAdmin => userType == 'admin';
}

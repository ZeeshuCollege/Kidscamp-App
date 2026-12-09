class UserAccount {
  const UserAccount({
    required this.name,
    this.mobile = '',
    this.email = '',
    this.gender = '',
    required this.provider,
  });

  final String name;
  final String mobile;
  final String email;
  final String gender;
  final String provider; // 'mobile' | 'google'

  String get displayIdentifier =>
      email.isNotEmpty ? email : (mobile.isNotEmpty ? '+91 $mobile' : name);

  Map<String, dynamic> toJson() => <String, dynamic>{
        'name': name,
        'mobile': mobile,
        'email': email,
        'gender': gender,
        'provider': provider,
      };

  factory UserAccount.fromJson(Map<String, dynamic> json) {
    return UserAccount(
      name: (json['name'] ?? 'KidsCamp Shopper').toString(),
      mobile: (json['mobile'] ?? '').toString(),
      email: (json['email'] ?? '').toString(),
      gender: (json['gender'] ?? '').toString(),
      provider: (json['provider'] ?? 'mobile').toString(),
    );
  }
}

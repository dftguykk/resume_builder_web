class Profile {
  final String id;
  final String fullName;
  final String email;
  final String phone;
  final String about;
  final List<String> skills;
  final String githubUsername;

  const Profile({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.about,
    required this.skills,
    required this.githubUsername,
  });

  Profile copyWith({
    String? id,
    String? fullName,
    String? email,
    String? phone,
    String? about,
    List<String>? skills,
    String? githubUsername,
  }) => Profile(
        id: id ?? this.id,
        fullName: fullName ?? this.fullName,
        email: email ?? this.email,
        phone: phone ?? this.phone,
        about: about ?? this.about,
        skills: skills ?? this.skills,
        githubUsername: githubUsername ?? this.githubUsername,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'fullName': fullName,
        'email': email,
        'phone': phone,
        'about': about,
        'skills': skills,
        'githubUsername': githubUsername,
      };

  factory Profile.fromJson(Map<String, dynamic> json) => Profile(
        id: json['id'] as String,
        fullName: json['fullName'] as String? ?? '',
        email: json['email'] as String? ?? '',
        phone: json['phone'] as String? ?? '',
        about: json['about'] as String? ?? '',
        skills: (json['skills'] as List? ?? const []).map((e) => e.toString()).toList(),
        githubUsername: json['githubUsername'] as String? ?? '',
      );
}


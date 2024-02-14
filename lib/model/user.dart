class User {
  final String id;
  final String name;
  final String email;
  final String password;
  final String userType;
  final String status;
  final List<dynamic> contacts;
  final List<dynamic> emails;
  final String entityId;
  final String createdAt;
  final String updatedAt;
  final int v;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.userType,
    required this.status,
    required this.contacts,
    required this.emails,
    required this.entityId,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['_id'],
      name: json['name'],
      email: json['email'],
      password: json['password'],
      userType: json['usertype'],
      status: json['status'],
      contacts: json['contacts'],
      emails: json['emails'],
      entityId: json['entityId'],
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
      v: json['__v'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() => {
        "_id": id,
        'name': name,
        'email': email,
        "status": status,
        "password": password,
        "userType": userType,
        "contacts": contacts,
        "emails": emails,
        "entityId": entityId,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "__v":v,
      };
}

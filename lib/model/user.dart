class User {
  final String id;
  final String name;
  final String email;
  final String status;

  User(
      {
      required this.id,
      required this.name,
      required this.email,
      required this.status});

  User.fromJson(Map<String, dynamic> json)
      : id = json['_id'],
        name = json['name'],
        email = json['email'],
        status = json['status'];

  Map<String, dynamic> toJson() => {
        "_id":id,
        'name': name,
        'email': email,
        "status":status,
      };     
}

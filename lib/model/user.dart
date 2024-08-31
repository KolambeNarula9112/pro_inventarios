class User {
  final String? id;
  final String? name;
  final String? email;
  final String? password;
  final String? userType;
  final String? status;
  final List<dynamic>? contacts;
  final List<dynamic>? emails;
  final String? entityId;
  final String? createdAt;
  final String? updatedAt;
  final String? profilepic;
  final String? fname;
  final String? lname;
  final String? username;
  final String? city;
  final String? state;
  final String? neighborhood;
  final String? complement;
  final String? zipcode;
  final String? street;

  User(
      {this.id,
      this.name,
      this.email,
      this.password,
      this.userType,
      this.status,
      this.contacts,
      this.emails,
      this.entityId,
      this.createdAt,
      this.updatedAt,
      this.fname,
      this.lname,
      this.profilepic,
      this.username,
      this.city,
      this.state,
      this.neighborhood,
      this.complement,
      this.zipcode,
      this.street});

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['_id'],
      name: json['name'] ?? '',
      email: json['email'],
      password: json['password'],
      userType: json['usertype'],
      status: json['status'],
      contacts: json['contacts'],
      emails: json['emails'],
      entityId: json['entityId'],
      createdAt: json['createdAt'] ?? '',
      updatedAt: json['updatedAt'] ?? '',
      fname: json['fname'] ?? '',
      lname: json['lname'] ?? '',
      profilepic: json['profilepic'] ?? '',
      username: json['username'],
      city: json['city'],
      state: json['state'],
      neighborhood: json['neighborhood'],
      complement: json['complement'],
      zipcode: json['zipcode'],
      street: json['street'],
    );
  }

  Map<String, dynamic> toEmptyJson() => {};

  Map<String, dynamic> toJson() => {
        "_id": id,
        'name': name,
        'fname': lname,
        'lname': lname,
        'email': email,
        "status": status,
        "password": password,
        "userType": userType,
        "contacts": contacts,
        "emails": emails,
        "entityId": entityId,
        "createdAt": createdAt,
        "updatedAt": updatedAt,
        "profilepic": profilepic,
        "username": username,
        "city": city,
        "state": state,
        "neighborhood": neighborhood,
        "complement": complement,
        "zipcode": zipcode,
        "street": street
      };
}

import 'dart:convert';

class MultiData {
    List<User> users;
    int total;
    int skip;
    int limit;

    MultiData({
        required this.users,
        required this.total,
        required this.skip,
        required this.limit,
    });

    factory MultiData.fromRawJson(String str) => MultiData.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory MultiData.fromJson(Map<String, dynamic> json) => MultiData(
        users: List<User>.from(json["users"].map((x) => User.fromJson(x))),
        total: json["total"],
        skip: json["skip"],
        limit: json["limit"],
    );

    Map<String, dynamic> toJson() => {
        "users": List<dynamic>.from(users.map((x) => x.toJson())),
        "total": total,
        "skip": skip,
        "limit": limit,
    };
}

class User {
    int id;
    String firstName;
    String lastName;
    String maidenName;
    int age;
    Gender gender;
    String email;
    String phone;
    String username;
    String password;
    String birthDate;
    String image;
    String bloodGroup;
    double height;
    double weight;
    String eyeColor;
    Hair hair;
    String ip;
    Address address;
    String macAddress;
    String university;
    Bank bank;
    Company company;
    String ein;
    String ssn;
    String userAgent;
    Crypto crypto;
    Role role;

    User({
        required this.id,
        required this.firstName,
        required this.lastName,
        required this.maidenName,
        required this.age,
        required this.gender,
        required this.email,
        required this.phone,
        required this.username,
        required this.password,
        required this.birthDate,
        required this.image,
        required this.bloodGroup,
        required this.height,
        required this.weight,
        required this.eyeColor,
        required this.hair,
        required this.ip,
        required this.address,
        required this.macAddress,
        required this.university,
        required this.bank,
        required this.company,
        required this.ein,
        required this.ssn,
        required this.userAgent,
        required this.crypto,
        required this.role,
    });

    factory User.fromRawJson(String str) => User.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory User.fromJson(Map<String, dynamic> json) => User(
        id: json["id"],
        firstName: json["firstName"],
        lastName: json["lastName"],
        maidenName: json["maidenName"],
        age: json["age"],
        gender: genderValues.map[json["gender"]]!,
        email: json["email"],
        phone: json["phone"],
        username: json["username"],
        password: json["password"],
        birthDate: json["birthDate"],
        image: json["image"],
        bloodGroup: json["bloodGroup"],
        height: json["height"]?.toDouble(),
        weight: json["weight"]?.toDouble(),
        eyeColor: json["eyeColor"],
        hair: Hair.fromJson(json["hair"]),
        ip: json["ip"],
        address: Address.fromJson(json["address"]),
        macAddress: json["macAddress"],
        university: json["university"],
        bank: Bank.fromJson(json["bank"]),
        company: Company.fromJson(json["company"]),
        ein: json["ein"],
        ssn: json["ssn"],
        userAgent: json["userAgent"],
        crypto: Crypto.fromJson(json["crypto"]),
        role: roleValues.map[json["role"]]!,
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "firstName": firstName,
        "lastName": lastName,
        "maidenName": maidenName,
        "age": age,
        "gender": genderValues.reverse[gender],
        "email": email,
        "phone": phone,
        "username": username,
        "password": password,
        "birthDate": birthDate,
        "image": image,
        "bloodGroup": bloodGroup,
        "height": height,
        "weight": weight,
        "eyeColor": eyeColor,
        "hair": hair.toJson(),
        "ip": ip,
        "address": address.toJson(),
        "macAddress": macAddress,
        "university": university,
        "bank": bank.toJson(),
        "company": company.toJson(),
        "ein": ein,
        "ssn": ssn,
        "userAgent": userAgent,
        "crypto": crypto.toJson(),
        "role": roleValues.reverse[role],
    };
}

class Address {
    String address;
    String city;
    String state;
    String stateCode;
    String postalCode;
    Coordinates coordinates;
    Country country;

    Address({
        required this.address,
        required this.city,
        required this.state,
        required this.stateCode,
        required this.postalCode,
        required this.coordinates,
        required this.country,
    });

    factory Address.fromRawJson(String str) => Address.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Address.fromJson(Map<String, dynamic> json) => Address(
        address: json["address"],
        city: json["city"],
        state: json["state"],
        stateCode: json["stateCode"],
        postalCode: json["postalCode"],
        coordinates: Coordinates.fromJson(json["coordinates"]),
        country: countryValues.map[json["country"]]!,
    );

    Map<String, dynamic> toJson() => {
        "address": address,
        "city": city,
        "state": state,
        "stateCode": stateCode,
        "postalCode": postalCode,
        "coordinates": coordinates.toJson(),
        "country": countryValues.reverse[country],
    };
}

class Coordinates {
    double lat;
    double lng;

    Coordinates({
        required this.lat,
        required this.lng,
    });

    factory Coordinates.fromRawJson(String str) => Coordinates.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Coordinates.fromJson(Map<String, dynamic> json) => Coordinates(
        lat: json["lat"]?.toDouble(),
        lng: json["lng"]?.toDouble(),
    );

    Map<String, dynamic> toJson() => {
        "lat": lat,
        "lng": lng,
    };
}

enum Country {
    UNITED_STATES
}

final countryValues = EnumValues({
    "United States": Country.UNITED_STATES
});

class Bank {
    String cardExpire;
    String cardNumber;
    String cardType;
    String currency;
    String iban;

    Bank({
        required this.cardExpire,
        required this.cardNumber,
        required this.cardType,
        required this.currency,
        required this.iban,
    });

    factory Bank.fromRawJson(String str) => Bank.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Bank.fromJson(Map<String, dynamic> json) => Bank(
        cardExpire: json["cardExpire"],
        cardNumber: json["cardNumber"],
        cardType: json["cardType"],
        currency: json["currency"],
        iban: json["iban"],
    );

    Map<String, dynamic> toJson() => {
        "cardExpire": cardExpire,
        "cardNumber": cardNumber,
        "cardType": cardType,
        "currency": currency,
        "iban": iban,
    };
}

class Company {
    String department;
    String name;
    String title;
    Address address;

    Company({
        required this.department,
        required this.name,
        required this.title,
        required this.address,
    });

    factory Company.fromRawJson(String str) => Company.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Company.fromJson(Map<String, dynamic> json) => Company(
        department: json["department"],
        name: json["name"],
        title: json["title"],
        address: Address.fromJson(json["address"]),
    );

    Map<String, dynamic> toJson() => {
        "department": department,
        "name": name,
        "title": title,
        "address": address.toJson(),
    };
}

class Crypto {
    Coin coin;
    Wallet wallet;
    Network network;

    Crypto({
        required this.coin,
        required this.wallet,
        required this.network,
    });

    factory Crypto.fromRawJson(String str) => Crypto.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Crypto.fromJson(Map<String, dynamic> json) => Crypto(
        coin: coinValues.map[json["coin"]]!,
        wallet: walletValues.map[json["wallet"]]!,
        network: networkValues.map[json["network"]]!,
    );

    Map<String, dynamic> toJson() => {
        "coin": coinValues.reverse[coin],
        "wallet": walletValues.reverse[wallet],
        "network": networkValues.reverse[network],
    };
}

enum Coin {
    BITCOIN
}

final coinValues = EnumValues({
    "Bitcoin": Coin.BITCOIN
});

enum Network {
    ETHEREUM_ERC20
}

final networkValues = EnumValues({
    "Ethereum (ERC20)": Network.ETHEREUM_ERC20
});

enum Wallet {
    THE_0_XB9_FC2_FE63_B2_A6_C003_F1_C324_C3_BFA53259162181_A
}

final walletValues = EnumValues({
    "0xb9fc2fe63b2a6c003f1c324c3bfa53259162181a": Wallet.THE_0_XB9_FC2_FE63_B2_A6_C003_F1_C324_C3_BFA53259162181_A
});

enum Gender {
    FEMALE,
    MALE
}

final genderValues = EnumValues({
    "female": Gender.FEMALE,
    "male": Gender.MALE
});

class Hair {
    String color;
    Type type;

    Hair({
        required this.color,
        required this.type,
    });

    factory Hair.fromRawJson(String str) => Hair.fromJson(json.decode(str));

    String toRawJson() => json.encode(toJson());

    factory Hair.fromJson(Map<String, dynamic> json) => Hair(
        color: json["color"],
        type: typeValues.map[json["type"]]!,
    );

    Map<String, dynamic> toJson() => {
        "color": color,
        "type": typeValues.reverse[type],
    };
}

enum Type {
    CURLY,
    KINKY,
    STRAIGHT,
    WAVY
}

final typeValues = EnumValues({
    "Curly": Type.CURLY,
    "Kinky": Type.KINKY,
    "Straight": Type.STRAIGHT,
    "Wavy": Type.WAVY
});

enum Role {
    ADMIN,
    MODERATOR,
    USER
}

final roleValues = EnumValues({
    "admin": Role.ADMIN,
    "moderator": Role.MODERATOR,
    "user": Role.USER
});

class EnumValues<T> {
    Map<String, T> map;
    late Map<T, String> reverseMap;

    EnumValues(this.map);

    Map<T, String> get reverse {
            reverseMap = map.map((k, v) => MapEntry(v, k));
            return reverseMap;
    }
}




// class MultiData {
//   List<Users>? users;
//   int? total;
//   int? skip;
//   int? limit;

//   MultiData({this.users, this.total, this.skip, this.limit});

//   MultiData.fromJson(Map<String, dynamic> json) {
//     if (json['users'] != null) {
//       users = <Users>[];
//       json['users'].forEach((v) {
//         users!.add(new Users.fromJson(v));
//       });
//     }
//     total = json['total'];
//     skip = json['skip'];
//     limit = json['limit'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     if (this.users != null) {
//       data['users'] = this.users!.map((v) => v.toJson()).toList();
//     }
//     data['total'] = this.total;
//     data['skip'] = this.skip;
//     data['limit'] = this.limit;
//     return data;
//   }
// }

// class Users {
//   int? id;
//   String? firstName;
//   String? lastName;
//   String? maidenName;
//   int? age;
//   String? gender;
//   String? email;
//   String? phone;
//   String? username;
//   String? password;
//   String? birthDate;
//   String? image;
//   String? bloodGroup;
//   double? height;
//   double? weight;
//   String? eyeColor;
//   Hair? hair;
//   String? ip;
//   Address? address;
//   String? macAddress;
//   String? university;
//   Bank? bank;
//   Company? company;
//   String? ein;
//   String? ssn;
//   String? userAgent;
//   Crypto? crypto;
//   String? role;

//   Users(
//       {this.id,
//       this.firstName,
//       this.lastName,
//       this.maidenName,
//       this.age,
//       this.gender,
//       this.email,
//       this.phone,
//       this.username,
//       this.password,
//       this.birthDate,
//       this.image,
//       this.bloodGroup,
//       this.height,
//       this.weight,
//       this.eyeColor,
//       this.hair,
//       this.ip,
//       this.address,
//       this.macAddress,
//       this.university,
//       this.bank,
//       this.company,
//       this.ein,
//       this.ssn,
//       this.userAgent,
//       this.crypto,
//       this.role});

//   Users.fromJson(Map<String, dynamic> json) {
//     id = json['id'];
//     firstName = json['firstName'];
//     lastName = json['lastName'];
//     maidenName = json['maidenName'];
//     age = json['age'];
//     gender = json['gender'];
//     email = json['email'];
//     phone = json['phone'];
//     username = json['username'];
//     password = json['password'];
//     birthDate = json['birthDate'];
//     image = json['image'];
//     bloodGroup = json['bloodGroup'];
//     height = json['height'];
//     weight = json['weight'];
//     eyeColor = json['eyeColor'];
//     hair = json['hair'] != null ? new Hair.fromJson(json['hair']) : null;
//     ip = json['ip'];
//     address =
//         json['address'] != null ? new Address.fromJson(json['address']) : null;
//     macAddress = json['macAddress'];
//     university = json['university'];
//     bank = json['bank'] != null ? new Bank.fromJson(json['bank']) : null;
//     company =
//         json['company'] != null ? new Company.fromJson(json['company']) : null;
//     ein = json['ein'];
//     ssn = json['ssn'];
//     userAgent = json['userAgent'];
//     crypto =
//         json['crypto'] != null ? new Crypto.fromJson(json['crypto']) : null;
//     role = json['role'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['id'] = this.id;
//     data['firstName'] = this.firstName;
//     data['lastName'] = this.lastName;
//     data['maidenName'] = this.maidenName;
//     data['age'] = this.age;
//     data['gender'] = this.gender;
//     data['email'] = this.email;
//     data['phone'] = this.phone;
//     data['username'] = this.username;
//     data['password'] = this.password;
//     data['birthDate'] = this.birthDate;
//     data['image'] = this.image;
//     data['bloodGroup'] = this.bloodGroup;
//     data['height'] = this.height;
//     data['weight'] = this.weight;
//     data['eyeColor'] = this.eyeColor;
//     if (this.hair != null) {
//       data['hair'] = this.hair!.toJson();
//     }
//     data['ip'] = this.ip;
//     if (this.address != null) {
//       data['address'] = this.address!.toJson();
//     }
//     data['macAddress'] = this.macAddress;
//     data['university'] = this.university;
//     if (this.bank != null) {
//       data['bank'] = this.bank!.toJson();
//     }
//     if (this.company != null) {
//       data['company'] = this.company!.toJson();
//     }
//     data['ein'] = this.ein;
//     data['ssn'] = this.ssn;
//     data['userAgent'] = this.userAgent;
//     if (this.crypto != null) {
//       data['crypto'] = this.crypto!.toJson();
//     }
//     data['role'] = this.role;
//     return data;
//   }
// }

// class Hair {
//   String? color;
//   String? type;

//   Hair({this.color, this.type});

//   Hair.fromJson(Map<String, dynamic> json) {
//     color = json['color'];
//     type = json['type'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['color'] = this.color;
//     data['type'] = this.type;
//     return data;
//   }
// }

// class Address {
//   String? address;
//   String? city;
//   String? state;
//   String? stateCode;
//   String? postalCode;
//   Coordinates? coordinates;
//   String? country;

//   Address(
//       {this.address,
//       this.city,
//       this.state,
//       this.stateCode,
//       this.postalCode,
//       this.coordinates,
//       this.country});

//   Address.fromJson(Map<String, dynamic> json) {
//     address = json['address'];
//     city = json['city'];
//     state = json['state'];
//     stateCode = json['stateCode'];
//     postalCode = json['postalCode'];
//     coordinates = json['coordinates'] != null
//         ? new Coordinates.fromJson(json['coordinates'])
//         : null;
//     country = json['country'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['address'] = this.address;
//     data['city'] = this.city;
//     data['state'] = this.state;
//     data['stateCode'] = this.stateCode;
//     data['postalCode'] = this.postalCode;
//     if (this.coordinates != null) {
//       data['coordinates'] = this.coordinates!.toJson();
//     }
//     data['country'] = this.country;
//     return data;
//   }
// }

// class Coordinates {
//   double? lat;
//   double? lng;

//   Coordinates({this.lat, this.lng});

//   Coordinates.fromJson(Map<String, dynamic> json) {
//     lat = json['lat'];
//     lng = json['lng'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['lat'] = this.lat;
//     data['lng'] = this.lng;
//     return data;
//   }
// }

// class Bank {
//   String? cardExpire;
//   String? cardNumber;
//   String? cardType;
//   String? currency;
//   String? iban;

//   Bank(
//       {this.cardExpire,
//       this.cardNumber,
//       this.cardType,
//       this.currency,
//       this.iban});

//   Bank.fromJson(Map<String, dynamic> json) {
//     cardExpire = json['cardExpire'];
//     cardNumber = json['cardNumber'];
//     cardType = json['cardType'];
//     currency = json['currency'];
//     iban = json['iban'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['cardExpire'] = this.cardExpire;
//     data['cardNumber'] = this.cardNumber;
//     data['cardType'] = this.cardType;
//     data['currency'] = this.currency;
//     data['iban'] = this.iban;
//     return data;
//   }
// }

// class Company {
//   String? department;
//   String? name;
//   String? title;
//   Address? address;

//   Company({this.department, this.name, this.title, this.address});

//   Company.fromJson(Map<String, dynamic> json) {
//     department = json['department'];
//     name = json['name'];
//     title = json['title'];
//     address =
//         json['address'] != null ? new Address.fromJson(json['address']) : null;
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['department'] = this.department;
//     data['name'] = this.name;
//     data['title'] = this.title;
//     if (this.address != null) {
//       data['address'] = this.address!.toJson();
//     }
//     return data;
//   }
// }

// class Crypto {
//   String? coin;
//   String? wallet;
//   String? network;

//   Crypto({this.coin, this.wallet, this.network});

//   Crypto.fromJson(Map<String, dynamic> json) {
//     coin = json['coin'];
//     wallet = json['wallet'];
//     network = json['network'];
//   }

//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['coin'] = this.coin;
//     data['wallet'] = this.wallet;
//     data['network'] = this.network;
//     return data;
//   }
// }

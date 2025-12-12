class LoginRequest {
  final String email;
  final String password;

  LoginRequest({
    required this.email,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
    };
  }
}

class LoginResponse {
  final String message;
  final String? data;

  LoginResponse({
    required this.message,
    this.data,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    String? tokenData;
    final dataField = json['data'];
    if (dataField != null) {
      if (dataField is String) {
        tokenData = dataField;
      } else if (dataField is Map) {
        tokenData = dataField['token']?.toString() ?? dataField['accessToken']?.toString();
      }
    }
    
    return LoginResponse(
      message: json['message'] ?? '',
      data: tokenData,
    );
  }
}

class RegisterRequest {
  final String name;
  final String email;
  final String password;
  final String confirmPassword;
  final String phone;
  final int avaterId;

  RegisterRequest({
    required this.name,
    required this.email,
    required this.password,
    required this.confirmPassword,
    required this.phone,
    required this.avaterId,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'password': password,
      'confirmPassword': confirmPassword,
      'phone': phone,
      'avaterId': avaterId,
    };
  }
}

class UserData {
  final String email;
  final String password;
  final String name;
  final String phone;
  final int avaterId;
  final String id;
  final String createdAt;
  final String updatedAt;
  final int v;

  UserData({
    required this.email,
    required this.password,
    required this.name,
    required this.phone,
    required this.avaterId,
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      email: json['email']?.toString() ?? '',
      password: json['password']?.toString() ?? '',
      name: json['name']?.toString() ?? '',
      phone: json['phone']?.toString() ?? '',
      avaterId: json['avaterId'] is int 
          ? json['avaterId'] 
          : (json['avaterId'] is String 
              ? int.tryParse(json['avaterId']) ?? 0 
              : 0),
      id: json['_id']?.toString() ?? '',
      createdAt: json['createdAt']?.toString() ?? '',
      updatedAt: json['updatedAt']?.toString() ?? '',
      v: json['__v'] is int 
          ? json['__v'] 
          : (json['__v'] is String 
              ? int.tryParse(json['__v']) ?? 0 
              : 0),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
      'name': name,
      'phone': phone,
      'avaterId': avaterId,
      '_id': id,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      '__v': v,
    };
  }
}

class RegisterResponse {
  final String message;
  final UserData? data;

  RegisterResponse({
    required this.message,
    this.data,
  });

  factory RegisterResponse.fromJson(Map<String, dynamic> json) {
    UserData? userData;
    if (json['data'] != null) {
      try {
        if (json['data'] is Map<String, dynamic>) {
          userData = UserData.fromJson(json['data'] as Map<String, dynamic>);
        }
      } catch (e) {
        userData = null;
      }
    }
    
    return RegisterResponse(
      message: json['message']?.toString() ?? '',
      data: userData,
    );
  }
}

class ResetPasswordRequest {
  final String oldPassword;
  final String newPassword;

  ResetPasswordRequest({
    required this.oldPassword,
    required this.newPassword,
  });

  Map<String, dynamic> toJson() {
    return {
      'oldPassword': oldPassword,
      'newPassword': newPassword,
    };
  }
}

class ResetPasswordResponse {
  final String message;

  ResetPasswordResponse({
    required this.message,
  });

  factory ResetPasswordResponse.fromJson(Map<String, dynamic> json) {
    return ResetPasswordResponse(
      message: json['message']?.toString() ?? '',
    );
  }
}


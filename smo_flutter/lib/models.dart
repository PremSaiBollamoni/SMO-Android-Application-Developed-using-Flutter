// lib/models.dart

class LoginRequest {
  final String loginid;
  final String password;

  LoginRequest({required this.loginid, required this.password});

  // Converts the object to a JSON map for the API request body
  Map<String, dynamic> toJson() {
    return {
      'loginid': loginid,
      'password': password,
    };
  }
}

class RoleResponse {
  final String role;
  final String employeeName;

  RoleResponse({required this.role, required this.employeeName});

  // Creates an object from a JSON map from the API response
  factory RoleResponse.fromJson(Map<String, dynamic> json) {
    return RoleResponse(
      role: json['role'],
      employeeName: json['employeeName'],
    );
  }
}

class CuttingRequest {
  final String qrid;
  final String type;
  final String size;
  final int quantity;

  CuttingRequest({
    required this.qrid,
    required this.type,
    required this.size,
    required this.quantity,
  });

  Map<String, dynamic> toJson() {
    return {
      'qrid': qrid,
      'type': type,
      'size': size,
      'quantity': quantity,
    };
  }
}

class WorkerRequest {
  final String employeename;
  final String machineqr;
  final String jobqr;

  WorkerRequest({
    required this.employeename,
    required this.machineqr,
    required this.jobqr,
  });

  Map<String, dynamic> toJson() {
    return {
      'employeename': employeename,
      'machineqr': machineqr,
      'jobqr': jobqr,
    };
  }
}

// lib/models.dart

// ... your other data classes

class GetOrder {
  final int orderid;
  final String? customername;
  final int quantity;
  final String? style;
  final int? progress;
  final String? deadline;
  final String? status;

  GetOrder({
    required this.orderid,
    this.customername,
    required this.quantity,
    this.style,
    this.progress,
    this.deadline,
    this.status,
  });

  factory GetOrder.fromJson(Map<String, dynamic> json) {
    return GetOrder(
      orderid: json['orderid'],
      customername: json['customername'],
      quantity: json['quantity'],
      style: json['style'],
      progress: json['progress'],
      deadline: json['deadline'],
      status: json['status'],
    );
  }
}

// lib/models.dart

// ... your other data classes

class SetOrder {
  final String style;
  final int quantity;
  final String customername;

  SetOrder({
    required this.style,
    required this.quantity,
    required this.customername,
  });

  Map<String, dynamic> toJson() {
    return {
      'style': style,
      'quantity': quantity,
      'customername': customername,
    };
  }
}
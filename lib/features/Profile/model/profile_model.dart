class UserProfileModel {
  final String id;
  final String? title;
  final String? gender;
  final String clientId;
  final String? email;
  final String? phone;
  final String? firstName;
  final String? middleName;
  final String? lastName;
  final String? roleId;
  final String? employeeId;
  final String? status;
  final int? loginAttempts;
  final String? designation;
  final String? joiningDate; // ISO string
  final bool? isGeofencing;
  final bool? isRemote;
  final String? locationId;
  final String? officialEmail;
  final String? role;
  final String? manager;
  final String? shift;

  UserProfileModel({
    required this.id,
    required this.clientId,
    this.title,
    this.gender,
    this.email,
    this.phone,
    this.firstName,
    this.middleName,
    this.lastName,
    this.roleId,
    this.employeeId,
    this.status,
    this.loginAttempts,
    this.designation,
    this.joiningDate,
    this.isGeofencing,
    this.isRemote,
    this.locationId,
    this.officialEmail,
    this.role,
    this.manager,
    this.shift,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      id: (json['id'] ?? json['user_id'] ?? '').toString(),
      clientId: (json['client_id'] ?? '').toString(),
      title: json['title']?.toString(),
      gender: json['gender']?.toString(),
      email: json['email']?.toString(),
      phone: json['phone']?.toString(),
      firstName: json['first_name']?.toString(),
      middleName: json['middle_name']?.toString(),
      lastName: json['last_name']?.toString(),
      roleId: json['role_id']?.toString(),
      employeeId: json['employee_id']?.toString(),
      status: json['status']?.toString(),
      loginAttempts: json['login_attempts'] is int
          ? json['login_attempts'] as int
          : int.tryParse('${json['login_attempts']}'),
      designation: json['designation']?.toString(),
      joiningDate: json['joining_date']?.toString(),
      isGeofencing: json['is_geofencing'] as bool?,
      isRemote: json['is_remote'] as bool?,
      locationId: json['location_id']?.toString(),
      officialEmail: json['official_email']?.toString(),
      role: json['role']?.toString(),
      manager: json['manager']?.toString(),
      shift: json['shift']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'gender': gender,
      'client_id': clientId,
      'email': email,
      'phone': phone,
      'first_name': firstName,
      'middle_name': middleName,
      'last_name': lastName,
      'role_id': roleId,
      'employee_id': employeeId,
      'status': status,
      'login_attempts': loginAttempts,
      'designation': designation,
      'joining_date': joiningDate,
      'is_geofencing': isGeofencing,
      'is_remote': isRemote,
      'location_id': locationId,
      'official_email': officialEmail,
      'role': role,
      'manager': manager,
      'shift': shift,
      'security_settings': [],
      'custom_fields': {},
      'locations': [],
    }..removeWhere((key, value) => value == null);
  }
}



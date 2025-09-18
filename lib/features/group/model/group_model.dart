// To parse this JSON data, do
//
//     final groupModel = groupModelFromJson(jsonString);

import 'dart:convert';

GroupModel groupModelFromJson(String str) => GroupModel.fromJson(json.decode(str));

String groupModelToJson(GroupModel data) => json.encode(data.toJson());

class GroupModel {
    String message;
    List<Client> clients;

    GroupModel({
        required this.message,
        required this.clients,
    });

    factory GroupModel.fromJson(Map<String, dynamic> json) => GroupModel(
        message: json["message"],
        clients: List<Client>.from(json["clients"].map((x) => Client.fromJson(x))),
    );

    Map<String, dynamic> toJson() => {
        "message": message,
        "clients": List<dynamic>.from(clients.map((x) => x.toJson())),
    };
}

class Client {
    String id;
    List<OrgnDetail> orgnDetails;
    List<PrimaryInfo> primaryInfo;
    List<PrimaryContact> primaryContact;
    List<LegalInfo> legalInfo;
    List<AdminDetail> adminDetails;
    List<CustomField>? customFields;
    Status status;
    String createdBy;
    dynamic updatedBy;
    DateTime createdAt;
    DateTime updatedAt;
    List<String> modules;

    Client({
        required this.id,
        required this.orgnDetails,
        required this.primaryInfo,
        required this.primaryContact,
        required this.legalInfo,
        required this.adminDetails,
        required this.customFields,
        required this.status,
        required this.createdBy,
        required this.updatedBy,
        required this.createdAt,
        required this.updatedAt,
        required this.modules,
    });

    factory Client.fromJson(Map<String, dynamic> json) => Client(
        id: json["id"],
        orgnDetails: List<OrgnDetail>.from(json["orgn_details"].map((x) => OrgnDetail.fromJson(x))),
        primaryInfo: List<PrimaryInfo>.from(json["primary_info"].map((x) => PrimaryInfo.fromJson(x))),
        primaryContact: List<PrimaryContact>.from(json["primary_contact"].map((x) => PrimaryContact.fromJson(x))),
        legalInfo: List<LegalInfo>.from(json["legal_info"].map((x) => LegalInfo.fromJson(x))),
        adminDetails: List<AdminDetail>.from(json["admin_details"].map((x) => AdminDetail.fromJson(x))),
        customFields: json["custom_fields"] == null ? [] : List<CustomField>.from(json["custom_fields"]!.map((x) => CustomField.fromJson(x))),
        status: statusValues.map[json["status"]]!,
        createdBy: json["created_by"],
        updatedBy: json["updated_by"],
        createdAt: DateTime.parse(json["created_at"]),
        updatedAt: DateTime.parse(json["updated_at"]),
        modules: List<String>.from(json["modules"].map((x) => x)),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "orgn_details": List<dynamic>.from(orgnDetails.map((x) => x.toJson())),
        "primary_info": List<dynamic>.from(primaryInfo.map((x) => x.toJson())),
        "primary_contact": List<dynamic>.from(primaryContact.map((x) => x.toJson())),
        "legal_info": List<dynamic>.from(legalInfo.map((x) => x.toJson())),
        "admin_details": List<dynamic>.from(adminDetails.map((x) => x.toJson())),
        "custom_fields": customFields == null ? [] : List<dynamic>.from(customFields!.map((x) => x.toJson())),
        "status": statusValues.reverse[status],
        "created_by": createdBy,
        "updated_by": updatedBy,
        "created_at": createdAt.toIso8601String(),
        "updated_at": updatedAt.toIso8601String(),
        "modules": List<dynamic>.from(modules.map((x) => x)),
    };
}

class AdminDetail {
    String? name;
    Role role;
    String? inviteName;
    String? profileImg;
    String? adminName;
    String? adminPhone;
    String? adminEmail;

    AdminDetail({
        this.name,
        required this.role,
        this.inviteName,
        this.profileImg,
        this.adminName,
        this.adminPhone,
        this.adminEmail,
    });

    factory AdminDetail.fromJson(Map<String, dynamic> json) => AdminDetail(
        name: json["name"],
        role: roleValues.map[json["role"]]!,
        inviteName: json["invite_name"],
        profileImg: json["profile_img"],
        adminName: json["admin_name"],
        adminPhone: json["admin_phone"],
        adminEmail: json["admin_email"],
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "role": roleValues.reverse[role],
        "invite_name": inviteName,
        "profile_img": profileImg,
        "admin_name": adminName,
        "admin_phone": adminPhone,
        "admin_email": adminEmail,
    };
}

enum Role {
    ADMIN,
    GLOBAL_ADMIN
}

final roleValues = EnumValues({
    "Admin": Role.ADMIN,
    "Global Admin": Role.GLOBAL_ADMIN
});

class CustomField {
    String? industry;
    int employeeCount;
    String? businessSector;

    CustomField({
        this.industry,
        required this.employeeCount,
        this.businessSector,
    });

    factory CustomField.fromJson(Map<String, dynamic> json) => CustomField(
        industry: json["industry"],
        employeeCount: json["employee_count"],
        businessSector: json["business_sector"],
    );

    Map<String, dynamic> toJson() => {
        "industry": industry,
        "employee_count": employeeCount,
        "business_sector": businessSector,
    };
}

class LegalInfo {
    String legalOrgnName;
    String? gstNo;
    String? panNo;
    String? legalInfoGstNo;
    String? legalInfoPanNo;

    LegalInfo({
        required this.legalOrgnName,
        this.gstNo,
        this.panNo,
        this.legalInfoGstNo,
        this.legalInfoPanNo,
    });

    factory LegalInfo.fromJson(Map<String, dynamic> json) => LegalInfo(
        legalOrgnName: json["legal_orgn_name"],
        gstNo: json["gstNo"],
        panNo: json["panNo"],
        legalInfoGstNo: json["gst_no"],
        legalInfoPanNo: json["pan_no"],
    );

    Map<String, dynamic> toJson() => {
        "legal_orgn_name": legalOrgnName,
        "gstNo": gstNo,
        "panNo": panNo,
        "gst_no": legalInfoGstNo,
        "pan_no": legalInfoPanNo,
    };
}

class OrgnDetail {
    String orgnName;
    OrgnType orgnType;
    String logo;
    String address;

    OrgnDetail({
        required this.orgnName,
        required this.orgnType,
        required this.logo,
        required this.address,
    });

    factory OrgnDetail.fromJson(Map<String, dynamic> json) => OrgnDetail(
        orgnName: json["orgn_name"],
        orgnType: orgnTypeValues.map[json["orgn_type"]]!,
        logo: json["logo"],
        address: json["address"],
    );

    Map<String, dynamic> toJson() => {
        "orgn_name": orgnName,
        "orgn_type": orgnTypeValues.reverse[orgnType],
        "logo": logo,
        "address": address,
    };
}

enum OrgnType {
    AGRICULTURE,
    BANKING,
    CORPORATE,
    HEALTHCARE,
    INSTITUTE,
    MARKETING,
    ORGN_TYPE_MARKETING
}

final orgnTypeValues = EnumValues({
    "Agriculture": OrgnType.AGRICULTURE,
    "Banking": OrgnType.BANKING,
    "Corporate": OrgnType.CORPORATE,
    "Healthcare": OrgnType.HEALTHCARE,
    "Institute": OrgnType.INSTITUTE,
    "Marketing": OrgnType.MARKETING,
    "marketing": OrgnType.ORGN_TYPE_MARKETING
});

class PrimaryContact {
    String name;
    String phoneNumber;
    String email;
    String? website;
    String? officialEmail;
    String? officialPhone;
    String? city;

    PrimaryContact({
        required this.name,
        required this.phoneNumber,
        required this.email,
        this.website,
        this.officialEmail,
        this.officialPhone,
        this.city,
    });

    factory PrimaryContact.fromJson(Map<String, dynamic> json) => PrimaryContact(
        name: json["name"],
        phoneNumber: json["phone_number"],
        email: json["email"],
        website: json["website"],
        officialEmail: json["official_email"],
        officialPhone: json["official_phone"],
        city: json["city"],
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "phone_number": phoneNumber,
        "email": email,
        "website": website,
        "official_email": officialEmail,
        "official_phone": officialPhone,
        "city": city,
    };
}

class PrimaryInfo {
    String orgnEmail;
    OrgnPhone orgnPhone;
    String? orgnWebsite;
    String shortName;
    ParentOrgn? parentOrgn;
    List<Location> locations;
    String? domain;
    String? latitude;
    String? longitude;

    PrimaryInfo({
        required this.orgnEmail,
        required this.orgnPhone,
        this.orgnWebsite,
        required this.shortName,
        required this.parentOrgn,
        required this.locations,
        this.domain,
        this.latitude,
        this.longitude,
    });

    factory PrimaryInfo.fromJson(Map<String, dynamic> json) => PrimaryInfo(
        orgnEmail: json["orgn_email"],
        orgnPhone: orgnPhoneValues.map[json["orgn_phone"]]!,
        orgnWebsite: json["orgn_website"],
        shortName: json["short_name"],
        parentOrgn: parentOrgnValues.map[json["parent_orgn"]]!,
        locations: List<Location>.from(json["locations"].map((x) => Location.fromJson(x))),
        domain: json["domain"],
        latitude: json["latitude"],
        longitude: json["longitude"],
    );

    Map<String, dynamic> toJson() => {
        "orgn_email": orgnEmail,
        "orgn_phone": orgnPhoneValues.reverse[orgnPhone],
        "orgn_website": orgnWebsite,
        "short_name": shortName,
        "parent_orgn": parentOrgnValues.reverse[parentOrgn],
        "locations": List<dynamic>.from(locations.map((x) => x.toJson())),
        "domain": domain,
        "latitude": latitude,
        "longitude": longitude,
    };
}

class Location {
    dynamic latitude;
    dynamic longitude;

    Location({
        required this.latitude,
        required this.longitude,
    });

    factory Location.fromJson(Map<String, dynamic> json) => Location(
        latitude: json["latitude"],
        longitude: json["longitude"],
    );

    Map<String, dynamic> toJson() => {
        "latitude": latitude,
        "longitude": longitude,
    };
}

enum OrgnPhone {
    EMPTY,
    THE_3353535454,
    THE_3434343434,
    THE_442079460958,
    THE_5489595893,
    THE_8689988876,
    THE_8978789798
}

final orgnPhoneValues = EnumValues({
    "": OrgnPhone.EMPTY,
    "3353535454": OrgnPhone.THE_3353535454,
    "3434343434": OrgnPhone.THE_3434343434,
    "+44-20-7946-0958": OrgnPhone.THE_442079460958,
    "5489595893": OrgnPhone.THE_5489595893,
    "8689988876": OrgnPhone.THE_8689988876,
    "8978789798": OrgnPhone.THE_8978789798
});

enum ParentOrgn {
    EMPTY,
    ROHIT_INDUSTRIES_GROUP_PVT_LTD
}

final parentOrgnValues = EnumValues({
    "": ParentOrgn.EMPTY,
    "Rohit Industries Group PVT ltd": ParentOrgn.ROHIT_INDUSTRIES_GROUP_PVT_LTD
});

enum Status {
    ACTIVE
}

final statusValues = EnumValues({
    "active": Status.ACTIVE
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

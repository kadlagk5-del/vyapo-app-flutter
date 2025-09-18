
import 'dart:convert';

GroupModel groupModelFromJson(String str) =>
    GroupModel.fromJson(json.decode(str));

String groupModelToJson(GroupModel data) => json.encode(data.toJson());

class GroupModel {
  String message;
  List<Client> clients;

  GroupModel({
    required this.message,
    required this.clients,
  });

  factory GroupModel.fromJson(Map<String, dynamic> json) => GroupModel(
        message: json["message"] ?? "",
        clients: json["clients"] == null
            ? []
            : List<Client>.from(
                json["clients"].map((x) => Client.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "message": message,
        "clients": List<dynamic>.from(clients.map((x) => x.toJson())),
      };
}

class Client {
  String id;
  List<OrgnDetail> orgnDetails;

  Client({
    required this.id,
    required this.orgnDetails,
  });

  factory Client.fromJson(Map<String, dynamic> json) => Client(
        id: json["id"] ?? "",
        orgnDetails: json["orgn_details"] == null
            ? []
            : List<OrgnDetail>.from(
                json["orgn_details"].map((x) => OrgnDetail.fromJson(x))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "orgn_details": List<dynamic>.from(orgnDetails.map((x) => x.toJson())),
      };
}

class OrgnDetail {
  String orgnName;
  String orgnType;
  String logo;
  String address;

  OrgnDetail({
    required this.orgnName,
    required this.orgnType,
    required this.logo,
    required this.address,
  });

  factory OrgnDetail.fromJson(Map<String, dynamic> json) => OrgnDetail(
        orgnName: json["orgn_name"] ?? "",
        orgnType: json["orgn_type"] ?? "",
        logo: json["logo"] ?? "",
        address: json["address"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "orgn_name": orgnName,
        "orgn_type": orgnType,
        "logo": logo,
        "address": address,
      };
}

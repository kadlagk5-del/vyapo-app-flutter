import 'dart:convert';

GetBusinessTypeModel getBusinessTypeModelFromJson(String str) => GetBusinessTypeModel.fromJson(json.decode(str));

String getBusinessTypeModelToJson(GetBusinessTypeModel data) => json.encode(data.toJson());

class GetBusinessTypeModel {
  bool? success;
  String? message;
  List<BusinessTypeDatum>? data;

  GetBusinessTypeModel({
    this.success,
    this.message,
    this.data,
  });

  factory GetBusinessTypeModel.fromJson(Map<String, dynamic> json) => GetBusinessTypeModel(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<BusinessTypeDatum>.from(
                (json["data"] as List).map((x) => BusinessTypeDatum.fromJson((x as Map).cast<String, dynamic>())),
              ),
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
      };
}

class BusinessTypeDatum {
  String? id;
  String? businessType;

  BusinessTypeDatum({
    this.id,
    this.businessType,
  });

  factory BusinessTypeDatum.fromJson(Map<String, dynamic> json) => BusinessTypeDatum(
        id: json["id"]?.toString(),
        businessType: json["business_type"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "business_type": businessType,
      };
}



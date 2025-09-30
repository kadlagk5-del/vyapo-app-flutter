// To parse this JSON data, do
//
//     final categoryModel = categoryModelFromJson(jsonString);

import 'dart:convert';

CategoryModel categoryModelFromJson(String str) => CategoryModel.fromJson(json.decode(str));

String categoryModelToJson(CategoryModel data) => json.encode(data.toJson());

class CategoryModel {
    bool? success;
    String? message;
    List<Datum>? data;
    int? totalCount;
    int? totalPages;
    int? currentPage;
    int? limit;
    int? offset;

    CategoryModel({
        this.success,
        this.message,
        this.data,
        this.totalCount,
        this.totalPages,
        this.currentPage,
        this.limit,
        this.offset,
    });

    factory CategoryModel.fromJson(Map<String, dynamic> json) => CategoryModel(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
        totalCount: json["total_count"],
        totalPages: json["total_pages"],
        currentPage: json["current_page"],
        limit: json["limit"],
        offset: json["offset"],
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
        "total_count": totalCount,
        "total_pages": totalPages,
        "current_page": currentPage,
        "limit": limit,
        "offset": offset,
    };
}

class Datum {
    String? id;
    String? categoryName;
    dynamic categoryIcon;
    dynamic presignedImageUrl;
    String? description;
    String? clientId;
    List<Tag>? tags;
    DateTime? createdAt;
    DateTime? updatedAt;

    Datum({
        this.id,
        this.categoryName,
        this.categoryIcon,
        this.presignedImageUrl,
        this.description,
        this.clientId,
        this.tags,
        this.createdAt,
        this.updatedAt,
    });

    factory Datum.fromJson(Map<String, dynamic> json) => Datum(
        id: json["id"],
        categoryName: json["category_name"],
        categoryIcon: json["category_icon"],
        presignedImageUrl: json["presigned_image_url"],
        description: json["description"],
        clientId: json["client_id"],
        tags: json["tags"] == null ? [] : List<Tag>.from(json["tags"]!.map((x) => Tag.fromJson(x))),
        createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
        updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "category_name": categoryName,
        "category_icon": categoryIcon,
        "presigned_image_url": presignedImageUrl,
        "description": description,
        "client_id": clientId,
        "tags": tags == null ? [] : List<dynamic>.from(tags!.map((x) => x.toJson())),
        "created_at": createdAt?.toIso8601String(),
        "updated_at": updatedAt?.toIso8601String(),
    };
}

class Tag {
    String? productTagId;
    String? name;

    Tag({
        this.productTagId,
        this.name,
    });

    factory Tag.fromJson(Map<String, dynamic> json) => Tag(
        productTagId: json["product_tag_id"],
        name: json["name"],
    );

    Map<String, dynamic> toJson() => {
        "product_tag_id": productTagId,
        "name": name,
    };
}

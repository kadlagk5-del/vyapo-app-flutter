import 'dart:convert';

ProductSubcategoriesModel productSubcategoriesModelFromJson(String str) => ProductSubcategoriesModel.fromJson(json.decode(str));

String productSubcategoriesModelToJson(ProductSubcategoriesModel data) => json.encode(data.toJson());

class ProductSubcategoriesModel {
  bool? success;
  String? message;
  List<SubcategoryDatum>? data;
  int? totalCount;
  int? currentPage;
  int? limit;
  int? totalPages;

  ProductSubcategoriesModel({
    this.success,
    this.message,
    this.data,
    this.totalCount,
    this.currentPage,
    this.limit,
    this.totalPages,
  });

  factory ProductSubcategoriesModel.fromJson(Map<String, dynamic> json) => ProductSubcategoriesModel(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<SubcategoryDatum>.from(
                (json["data"] as List).map((x) => SubcategoryDatum.fromJson((x as Map).cast<String, dynamic>())),
              ),
        totalCount: json["total_count"],
        currentPage: json["current_page"],
        limit: json["limit"],
        totalPages: json["total_pages"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
        "total_count": totalCount,
        "current_page": currentPage,
        "limit": limit,
        "total_pages": totalPages,
      };
}

class SubcategoryDatum {
  String? id;
  String? subCategoryName;
  String? description;
  String? categoryName;
  String? clientId;
  String? productCategoryId;
  String? subCategoryIconUrl;
  List<SubcategoryTag>? tags;

  SubcategoryDatum({
    this.id,
    this.subCategoryName,
    this.description,
    this.categoryName,
    this.clientId,
    this.productCategoryId,
    this.subCategoryIconUrl,
    this.tags,
  });

  factory SubcategoryDatum.fromJson(Map<String, dynamic> json) => SubcategoryDatum(
        id: json["id"],
        subCategoryName: json["sub_category_name"],
        description: json["description"],
        categoryName: json["category_name"],
        clientId: json["client_id"],
        productCategoryId: json["product_category_id"],
        subCategoryIconUrl: json["sub_category_icon_url"],
        tags: json["tags"] == null ? [] : List<SubcategoryTag>.from((json["tags"] as List).map((x) => SubcategoryTag.fromJson((x as Map).cast<String, dynamic>()))),
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "sub_category_name": subCategoryName,
        "description": description,
        "category_name": categoryName,
        "client_id": clientId,
        "product_category_id": productCategoryId,
        "sub_category_icon_url": subCategoryIconUrl,
        "tags": tags == null ? [] : List<dynamic>.from(tags!.map((x) => x.toJson())),
      };
}

class SubcategoryTag {
  String? productTagId;
  String? name;

  SubcategoryTag({
    this.productTagId,
    this.name,
  });

  factory SubcategoryTag.fromJson(Map<String, dynamic> json) => SubcategoryTag(
        productTagId: json["product_tag_id"],
        name: json["name"],
      );

  Map<String, dynamic> toJson() => {
        "product_tag_id": productTagId,
        "name": name,
      };
}



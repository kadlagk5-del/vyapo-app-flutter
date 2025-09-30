import 'dart:convert';

GetAllProductModel getAllProductModelFromJson(String str) => GetAllProductModel.fromJson(json.decode(str));

String getAllProductModelToJson(GetAllProductModel data) => json.encode(data.toJson());

class GetAllProductModel {
  bool? success;
  String? message;
  List<ProductDatum>? data;
  int? totalCount;
  int? totalPages;
  int? currentPage;
  int? limit;

  GetAllProductModel({
    this.success,
    this.message,
    this.data,
    this.totalCount,
    this.totalPages,
    this.currentPage,
    this.limit,
  });

  factory GetAllProductModel.fromJson(Map<String, dynamic> json) => GetAllProductModel(
        success: json["success"],
        message: json["message"],
        data: json["data"] == null
            ? []
            : List<ProductDatum>.from((json["data"] as List).map((x) => ProductDatum.fromJson((x as Map).cast<String, dynamic>()))),
        totalCount: json["total_count"],
        totalPages: json["total_pages"],
        currentPage: json["current_page"],
        limit: json["limit"],
      );

  Map<String, dynamic> toJson() => {
        "success": success,
        "message": message,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
        "total_count": totalCount,
        "total_pages": totalPages,
        "current_page": currentPage,
        "limit": limit,
      };
}

class ProductDatum {
  String? productId;
  String? name;
  String? clientId;
  List<String>? characteristics;
  String? sku;
  List<Media>? media;
  List<Variant>? variants;

  ProductDatum({
    this.productId,
    this.name,
    this.clientId,
    this.characteristics,
    this.sku,
    this.media,
    this.variants,
  });

  factory ProductDatum.fromJson(Map<String, dynamic> json) => ProductDatum(
        productId: json["product_id"],
        name: json["name"],
        clientId: json["client_id"],
        characteristics: json["characteristics"] == null ? [] : List<String>.from((json["characteristics"] as List).map((x) => x.toString())),
        sku: json["sku"],
        media: json["media"] == null ? [] : List<Media>.from((json["media"] as List).map((x) => Media.fromJson((x as Map).cast<String, dynamic>()))),
        variants: json["variants"] == null ? [] : List<Variant>.from((json["variants"] as List).map((x) => Variant.fromJson((x as Map).cast<String, dynamic>()))),
      );

  Map<String, dynamic> toJson() => {
        "product_id": productId,
        "name": name,
        "client_id": clientId,
        "characteristics": characteristics == null ? [] : List<dynamic>.from(characteristics!.map((x) => x)),
        "sku": sku,
        "media": media == null ? [] : List<dynamic>.from(media!.map((x) => x.toJson())),
        "variants": variants == null ? [] : List<dynamic>.from(variants!.map((x) => x.toJson())),
      };
}

class Media {
  String? id;
  String? mediaUrl;

  Media({
    this.id,
    this.mediaUrl,
  });

  factory Media.fromJson(Map<String, dynamic> json) => Media(
        id: json["id"],
        mediaUrl: json["media_url"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "media_url": mediaUrl,
      };
}

class Variant {
  int? regularPrice;
  int? totalQuantity;

  Variant({
    this.regularPrice,
    this.totalQuantity,
  });

  factory Variant.fromJson(Map<String, dynamic> json) => Variant(
        regularPrice: json["regular_price"],
        totalQuantity: json["total_quantity"],
      );

  Map<String, dynamic> toJson() => {
        "regular_price": regularPrice,
        "total_quantity": totalQuantity,
      };
}



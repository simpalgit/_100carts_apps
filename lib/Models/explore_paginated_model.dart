import 'home_model.dart';

class UserProductPaginatedModel {
  final bool? response;
  final int? totalSize;
  final int? limit;
  final int? offset;
  final List<ProductModel>? data;

  UserProductPaginatedModel({
    this.response,
    this.totalSize,
    this.limit,
    this.offset,
    this.data,
  });

  factory UserProductPaginatedModel.fromJson(Map<String, dynamic> json) =>
      UserProductPaginatedModel(
        response: json["response"],
        data: json["data"] == null
            ? []
            : List<ProductModel>.from(
                json["data"]!.map((x) => ProductModel.fromJson(x))),
        offset: int.tryParse(json["offset"]?.toString() ?? "0") ?? 0,
        limit: int.tryParse(json["limit"]?.toString() ?? "20") ?? 20,
        totalSize: json["total"] is int
            ? json["total"]
            : int.tryParse(json["total"]?.toString() ?? "0") ?? 0,
      );
}

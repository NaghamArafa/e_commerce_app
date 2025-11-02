import 'package:ecommerce/api/model/categories_dto.dart';
import 'package:ecommerce/api/model/pagination.dart';
import 'package:json_annotation/json_annotation.dart';

part 'categories_response.g.dart';

@JsonSerializable()
class CategoriesResponse {
  @JsonKey(name: "results")
  final int? results;
  @JsonKey(name: "metadata")
  final Pagination? pagination;
  @JsonKey(name: "data")
  final List<CategoriesDTO>? data;

  CategoriesResponse ({
    this.results,
    this.pagination,
    this.data,
  });

  factory CategoriesResponse.fromJson(Map<String, dynamic> json) {
    return _$CategoriesResponseFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$CategoriesResponseToJson(this);
  }
}



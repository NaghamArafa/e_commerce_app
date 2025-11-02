import 'package:json_annotation/json_annotation.dart';
part 'pagination.g.dart';
@JsonSerializable()
class Pagination {
  @JsonKey(name: "currentPage")
  final int? currentPage;
  @JsonKey(name: "numberOfPages")
  final int? numberOfPages;
  @JsonKey(name: "limit")
  final int? limit;

  Pagination ({
    this.currentPage,
    this.numberOfPages,
    this.limit,
  });

  factory Pagination.fromJson(Map<String, dynamic> json) {
    return _$PaginationFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$PaginationToJson(this);
  }
}

import 'package:ecommerce/domain/model/categories_model.dart';
import 'package:json_annotation/json_annotation.dart';

part 'categories_dto.g.dart';

@JsonSerializable()
class CategoriesDTO {
  @JsonKey(name: "_id")
  final String? Id;
  @JsonKey(name: "name")
  final String? name;
  @JsonKey(name: "slug")
  final String? slug;
  @JsonKey(name: "image")
  final String? image;
  @JsonKey(name: "createdAt")
  final String? createdAt;
  @JsonKey(name: "updatedAt")
  final String? updatedAt;

  CategoriesDTO ({
    this.Id,
    this.name,
    this.slug,
    this.image,
    this.createdAt,
    this.updatedAt,
  });

  factory CategoriesDTO.fromJson(Map<String, dynamic> json) {
    return _$CategoriesDTOFromJson(json);
  }

  Map<String, dynamic> toJson() {
    return _$CategoriesDTOToJson(this);
  }

  CategoriesModel toCategoriesModel(){
    return CategoriesModel(
      id: Id,
      title: name,
      imageurl: image
    );
  }
}



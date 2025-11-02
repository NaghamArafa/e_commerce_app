import 'package:ecommerce/domain/model/categories_model.dart';
import 'package:ecommerce/domain/result.dart';
import 'package:injectable/injectable.dart';

@injectable
abstract class CategoriesOnlineDataSource {

  Future<Result<List<CategoriesModel>>> getCategories(
      {page =1 , perPage = 20});
}
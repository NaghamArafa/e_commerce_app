import 'package:ecommerce/domain/model/categories_model.dart';
import 'package:ecommerce/domain/result.dart';
import 'package:injectable/injectable.dart';

@injectable
abstract class CategoriesRepo {

  Future<Result<List<CategoriesModel>>> getAllCategories(
      {int page =1 ,
        int perPage = 20}
      );
}
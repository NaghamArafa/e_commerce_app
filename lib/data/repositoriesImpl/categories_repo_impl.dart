import 'package:ecommerce/data/dataSource/categories_online_data_source.dart';
import 'package:ecommerce/domain/model/categories_model.dart';
import 'package:ecommerce/domain/repositories/categories_repo.dart';
import 'package:ecommerce/domain/result.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: CategoriesRepo)
class CategoriesRepoImpl  implements CategoriesRepo{

  CategoriesOnlineDataSource onlineDataSource ;
  CategoriesRepoImpl(this.onlineDataSource);
  @override
  Future<Result<List<CategoriesModel>>> getAllCategories(
      {int page = 1, int perPage = 20}) {

    return onlineDataSource.getCategories(page: page , perPage: perPage);
  }

}
import 'package:ecommerce/domain/model/categories_model.dart';
import 'package:ecommerce/domain/repositories/categories_repo.dart';
import 'package:ecommerce/domain/result.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetCategoriesUseCase {

  CategoriesRepo categoriesRepo;

  GetCategoriesUseCase(this.categoriesRepo);

  Future<Result<List<CategoriesModel>>> invoke(){
  return categoriesRepo.getAllCategories();
  }

  Future<Result<List<CategoriesModel>>> invokePaginated(
      {int page =1 ,
        int perPage = 20}){
    return categoriesRepo.getAllCategories(
      page : page ,
      perPage : perPage
    );
  }
}
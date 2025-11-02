
import 'package:ecommerce/domain/model/categories_model.dart';
import 'package:ecommerce/domain/result.dart';
import 'package:ecommerce/domain/useCase/get_categories_use_case.dart';
import 'package:injectable/injectable.dart';

@injectable
class HomeViewModel {
  GetCategoriesUseCase categoriesUseCase;
  HomeViewModel(this.categoriesUseCase);

  void getCategories()async{
   var result = await categoriesUseCase.invoke();
   switch(result){
     case Success<List<CategoriesModel>>():{

     }

     case Failure<List<CategoriesModel>>():{

     }

   }
  }
}
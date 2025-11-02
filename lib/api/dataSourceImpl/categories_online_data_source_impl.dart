import 'package:ecommerce/api/api_client.dart';
import 'package:ecommerce/api/api_utilts.dart';
import 'package:ecommerce/data/dataSource/categories_online_data_source.dart';
import 'package:ecommerce/domain/model/categories_model.dart';
import 'package:ecommerce/domain/result.dart';
import 'package:injectable/injectable.dart';

@Injectable(as: CategoriesOnlineDataSource)
class CategoriesOnlineDataSourceImpl implements CategoriesOnlineDataSource{
  ApiClient apiClient;
  @override
  CategoriesOnlineDataSourceImpl(this.apiClient);
  Future<Result<List<CategoriesModel>>> getCategories({page = 1, perPage = 20}) async{
   return executeApi<List<CategoriesModel>>(()async{
      var response = await apiClient.getAllCategories(page : page , perPage: perPage);
      return response.data?.map((dto) => dto.toCategoriesModel(),).toList()?? [];

    });

  }


}
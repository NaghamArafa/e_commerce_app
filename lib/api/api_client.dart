
import 'package:dio/dio.dart';
import 'package:ecommerce/api/model/response/categories_response.dart';
import 'package:injectable/injectable.dart';

import 'package:retrofit/retrofit.dart';

part 'api_client.g.dart';

@RestApi(baseUrl: 'https://ecommerce.routemisr.com/api/')
@singleton
abstract class ApiClient {

  @FactoryMethod()
  factory ApiClient(Dio dio, {String? baseUrl}) = _ApiClient;
  @GET('v1/categories')
  Future<CategoriesResponse> getAllCategories ({
    @Query("page") int page = 1,
    @Query("limit") int perPage = 20}
      );

}
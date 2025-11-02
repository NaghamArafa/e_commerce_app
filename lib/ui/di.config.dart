// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../api/api_client.dart' as _i277;
import '../api/dataSourceImpl/categories_online_data_source_impl.dart' as _i4;
import '../data/dataSource/categories_online_data_source.dart' as _i722;
import '../data/repositoriesImpl/categories_repo_impl.dart' as _i761;
import '../domain/repositories/categories_repo.dart' as _i328;
import '../domain/useCase/get_categories_use_case.dart' as _i63;
import 'home/home_view_model.dart' as _i508;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.singleton<_i277.ApiClient>(
      () => _i277.ApiClient(gh<_i361.Dio>(), baseUrl: gh<String>()),
    );
    gh.factory<_i722.CategoriesOnlineDataSource>(
      () => _i4.CategoriesOnlineDataSourceImpl(gh<_i277.ApiClient>()),
    );
    gh.factory<_i328.CategoriesRepo>(
      () => _i761.CategoriesRepoImpl(gh<_i722.CategoriesOnlineDataSource>()),
    );
    gh.factory<_i63.GetCategoriesUseCase>(
      () => _i63.GetCategoriesUseCase(gh<_i328.CategoriesRepo>()),
    );
    gh.factory<_i508.HomeViewModel>(
      () => _i508.HomeViewModel(gh<_i63.GetCategoriesUseCase>()),
    );
    return this;
  }
}

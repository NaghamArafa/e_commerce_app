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

import 'api/api_client.dart' as _i332;
import 'api/dataSourceImpl/categories_online_data_source_impl.dart' as _i34;
import 'data/dataSource/categories_online_data_source.dart' as _i464;
import 'data/repositoriesImpl/categories_repo_impl.dart' as _i539;
import 'domain/repositories/categories_repo.dart' as _i581;
import 'domain/useCase/get_categories_use_case.dart' as _i659;
import 'ui/home/home_view_model.dart' as _i11;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.singleton<_i332.ApiClient>(
      () => _i332.ApiClient(gh<_i361.Dio>(), baseUrl: gh<String>()),
    );
    gh.factory<_i464.CategoriesOnlineDataSource>(
      () => _i34.CategoriesOnlineDataSourceImpl(gh<_i332.ApiClient>()),
    );
    gh.factory<_i581.CategoriesRepo>(
      () => _i539.CategoriesRepoImpl(gh<_i464.CategoriesOnlineDataSource>()),
    );
    gh.factory<_i659.GetCategoriesUseCase>(
      () => _i659.GetCategoriesUseCase(gh<_i581.CategoriesRepo>()),
    );
    gh.factory<_i11.HomeViewModel>(
      () => _i11.HomeViewModel(gh<_i659.GetCategoriesUseCase>()),
    );
    return this;
  }
}

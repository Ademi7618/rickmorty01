// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../cubit/rick_cubit.dart' as _i630;
import '../data/datasouras/api_services.dart' as _i388;
import '../data/repositories/rick_repository_impl.dart' as _i166;
import '../domain/repos1/rick_repository%20.dart' as _i788;
import '../domain/usecase/get_characters_use_case.dart' as _i721;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.factory<_i388.ApiServices>(() => _i388.ApiServices());
    gh.lazySingleton<_i788.RickRepository>(
        () => _i166.RickRepositoryImpl(gh<_i388.ApiServices>()));
    gh.lazySingleton<_i721.GetCharactersUseCase>(
        () => _i721.GetCharactersUseCase(gh<_i788.RickRepository>()));
    gh.factory<_i630.RickCubit>(
        () => _i630.RickCubit(gh<_i788.RickRepository>()));
    return this;
  }
}

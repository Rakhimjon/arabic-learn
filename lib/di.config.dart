// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:arabic_learn/application/device_info/device_info_cubit.dart'
    as _i870;
import 'package:arabic_learn/application/theme/theme_cubit.dart' as _i113;
import 'package:arabic_learn/infrastructure/services/cache/app_cache.dart'
    as _i490;
import 'package:arabic_learn/infrastructure/services/cache/cache_service.dart'
    as _i181;
import 'package:arabic_learn/infrastructure/services/speech/speech_service.dart'
    as _i826;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.factory<_i870.DeviceInfoCubit>(() => _i870.DeviceInfoCubit());
    await gh.singletonAsync<_i181.CacheService>(() {
      final i = _i181.CacheService();
      return i.init().then((_) => i);
    }, preResolve: true);
    gh.singleton<_i826.SpeechService>(() => _i826.SpeechService());
    gh.factory<_i490.AppCache>(() => _i490.AppCache(gh<_i181.CacheService>()));
    gh.factory<_i113.ThemeCubit>(() => _i113.ThemeCubit(gh<_i490.AppCache>()));
    return this;
  }
}

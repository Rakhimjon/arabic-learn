// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:arabic_learn/application/courses/courses_cubit.dart' as _i543;
import 'package:arabic_learn/application/device_info/device_info_cubit.dart'
    as _i870;
import 'package:arabic_learn/application/lesson/lesson_cubit.dart' as _i101;
import 'package:arabic_learn/application/lessons/lessons_cubit.dart' as _i321;
import 'package:arabic_learn/application/notebook/notebook_cubit.dart' as _i292;
import 'package:arabic_learn/application/quiz/quiz_cubit.dart' as _i68;
import 'package:arabic_learn/application/review/review_cubit.dart' as _i521;
import 'package:arabic_learn/application/speak/speak_cubit.dart' as _i511;
import 'package:arabic_learn/application/theme/theme_cubit.dart' as _i113;
import 'package:arabic_learn/application/tutor/tutor_cubit.dart' as _i945;
import 'package:arabic_learn/application/typing/typing_cubit.dart' as _i35;
import 'package:arabic_learn/domain/facades/content_facade.dart' as _i369;
import 'package:arabic_learn/infrastructure/repositories/content_repository.dart'
    as _i685;
import 'package:arabic_learn/infrastructure/services/cache/app_cache.dart'
    as _i490;
import 'package:arabic_learn/infrastructure/services/cache/cache_service.dart'
    as _i181;
import 'package:arabic_learn/infrastructure/services/speech/speech_service.dart'
    as _i826;
import 'package:arabic_learn/infrastructure/services/sync/sync_service.dart'
    as _i561;
import 'package:arabic_learn/infrastructure/services/tutor/tutor_service.dart'
    as _i117;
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
    gh.lazySingleton<_i117.TutorService>(() => _i117.TutorService());
    gh.singleton<_i369.ContentFacade>(() => _i685.ContentRepository());
    gh.factory<_i490.AppCache>(() => _i490.AppCache(gh<_i181.CacheService>()));
    gh.factory<_i543.CoursesCubit>(
      () => _i543.CoursesCubit(gh<_i369.ContentFacade>(), gh<_i490.AppCache>()),
    );
    gh.factory<_i101.LessonCubit>(
      () => _i101.LessonCubit(gh<_i369.ContentFacade>(), gh<_i490.AppCache>()),
    );
    gh.factory<_i321.LessonsCubit>(
      () => _i321.LessonsCubit(gh<_i369.ContentFacade>(), gh<_i490.AppCache>()),
    );
    gh.factory<_i292.NotebookCubit>(
      () =>
          _i292.NotebookCubit(gh<_i369.ContentFacade>(), gh<_i490.AppCache>()),
    );
    gh.factory<_i68.QuizCubit>(
      () => _i68.QuizCubit(gh<_i369.ContentFacade>(), gh<_i490.AppCache>()),
    );
    gh.factory<_i511.SpeakCubit>(
      () => _i511.SpeakCubit(gh<_i369.ContentFacade>(), gh<_i490.AppCache>()),
    );
    gh.factory<_i35.TypingCubit>(
      () => _i35.TypingCubit(gh<_i369.ContentFacade>(), gh<_i490.AppCache>()),
    );
    gh.singleton<_i826.SpeechService>(
      () => _i826.SpeechService(gh<_i490.AppCache>()),
    );
    gh.singleton<_i561.SyncService>(
      () => _i561.SyncService(gh<_i490.AppCache>()),
    );
    gh.factory<_i521.ReviewCubit>(
      () => _i521.ReviewCubit(gh<_i490.AppCache>()),
    );
    gh.factory<_i113.ThemeCubit>(() => _i113.ThemeCubit(gh<_i490.AppCache>()));
    gh.factory<_i945.TutorCubit>(
      () => _i945.TutorCubit(
        gh<_i117.TutorService>(),
        gh<_i369.ContentFacade>(),
        gh<_i490.AppCache>(),
        gh<_i826.SpeechService>(),
        gh<_i561.SyncService>(),
      ),
    );
    return this;
  }
}

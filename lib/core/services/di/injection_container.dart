part of 'injection_container.main.dart';

final sl = GetIt.instance;

Future<void> initServiceLocator() async {
  await _initDataSourceLocator();
}

Future<void> _initDataSourceLocator() async {
  sl.registerLazySingleton<ApiService>(
    () => ApiService(APIConstants.auroraBaseUrl),
  );

  // Register Repository
  sl.registerLazySingleton<ImageRepository>(
    () => ImageRepositoryImpl(apiService: sl()),
  );

  sl.registerFactory(() => ImageViewCubit(repository: sl()));
}

class Injector {
  static MultiBlocProvider initWithMultiBlocProvider(final Widget child) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<ImageViewCubit>(
          create: (_) => sl<ImageViewCubit>()..fetchRandomImage(),
        ),
      ],
      child: child,
    );
  }
}

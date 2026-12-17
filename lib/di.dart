import 'package:get_it/get_it.dart';

import 'data/catalog_repository_impl.dart';
import 'data/catalog_source.dart';
import 'data/local_catalog_source.dart';
import 'domain/catalog_repository.dart';
import 'domain/load_catalog.dart';
import 'presentation/catalog_cubit.dart';

GetIt configureDependencies() {
  final di = GetIt.asNewInstance();
  return di
    ..registerLazySingleton<CatalogSource>(LocalCatalogSource.new)
    ..registerLazySingleton<CatalogRepository>(
      () => CatalogRepositoryImpl(di<CatalogSource>()),
    )
    ..registerLazySingleton<LoadCatalog>(
      () => LoadCatalog(di<CatalogRepository>()),
    )
    ..registerFactory<CatalogCubit>(() => CatalogCubit(di<LoadCatalog>()));
}

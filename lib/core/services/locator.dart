import 'package:get_it/get_it.dart';
import 'package:persian_motivational/features/main/data/dataSource/main_local_provider.dart';
import 'package:persian_motivational/features/main/data/repositories/main_repository_lmpl.dart';
import 'package:persian_motivational/features/main/domain/repositories/main_repository.dart';
import 'package:persian_motivational/features/main/domain/usecases/get_motivations_usecase.dart';
import 'package:persian_motivational/features/main/presentation/bloc/main_bloc.dart';

GetIt locator = GetIt.instance;

setup() {
  /// app global
  ///   ...
  /// local Storage
  // locator.registerSingleton<StorageBoxes>(StorageBoxes());

  /// providers
  locator.registerSingleton<MainLocalProvider>(MainLocalProvider());

  /// repositories
  locator.registerSingleton<MainRepository>(
    MainRepositoryImpl(
      localProvider: locator(),
    ),
  );

  /// usecases
  locator.registerSingleton<GetMotivationsusecase>(
    GetMotivationsusecase(
      repository: locator(),
    ),
  );

  /// state managements
  locator.registerSingleton<MainBloc>(
    MainBloc(
      motivationsusecase: locator(),
    ),
  );
}

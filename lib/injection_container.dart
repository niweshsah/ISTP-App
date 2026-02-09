import 'package:get_it/get_it.dart';
import 'package:image_picker/image_picker.dart';

// Core Services
import 'core/services/camera_service.dart';
import 'core/services/location_service.dart';

// Feature - Biodiversity
import 'features/biodiversity/data/datasources/biodiversity_local_datasource.dart';
import 'features/biodiversity/data/repositories/biodiversity_repository_impl.dart';
import 'features/biodiversity/domain/repositories/biodiversity_repository.dart';
import 'features/biodiversity/domain/usecases/add_biodiversity_entry.dart';
import 'features/biodiversity/domain/usecases/delete_biodiversity_entry.dart';
import 'features/biodiversity/domain/usecases/get_all_biodiversity_entries.dart';
import 'features/biodiversity/domain/usecases/get_biodiversity_entry.dart';
import 'features/biodiversity/presentation/bloc/biodiversity_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  //! Features - Biodiversity
  // Bloc
  sl.registerFactory(
    () => BiodiversityBloc(
      addEntry: sl(),
      getAllEntries: sl(),
      getEntry: sl(),
      deleteEntry: sl(),
      cameraService: sl(),
      locationService: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => AddBiodiversityEntry(sl()));
  sl.registerLazySingleton(() => GetAllBiodiversityEntries(sl()));
  sl.registerLazySingleton(() => GetBiodiversityEntry(sl()));
  sl.registerLazySingleton(() => DeleteBiodiversityEntry(sl()));

  // Repository
  sl.registerLazySingleton<BiodiversityRepository>(
    () => BiodiversityRepositoryImpl(localDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<BiodiversityLocalDataSource>(
    () => MockBiodiversityLocalDataSource(),
  );

  //! Core Services
  sl.registerLazySingleton<CameraService>(
    () => CameraServiceImpl(imagePicker: sl()),
  );

  sl.registerLazySingleton<LocationService>(() => LocationServiceImpl());

  //! External
  sl.registerLazySingleton(() => ImagePicker());
}

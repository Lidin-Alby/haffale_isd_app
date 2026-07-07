import 'package:get_it/get_it.dart';
import 'package:isd_application/features%20new/incentives/data/datasources/incentive_remote_datasource.dart';
import 'package:isd_application/features%20new/incentives/data/repositories/incentive_repository_impl.dart';
import 'package:isd_application/features%20new/incentives/domain/repositories/incentive_repository.dart';
import 'package:isd_application/features%20new/incentives/domain/usecases/add_category.dart';
import 'package:isd_application/features%20new/incentives/domain/usecases/add_category_bundle.dart';
import 'package:isd_application/features%20new/incentives/domain/usecases/add_incentive.dart';
import 'package:isd_application/features%20new/incentives/domain/usecases/add_product.dart';
import 'package:isd_application/features%20new/incentives/domain/usecases/edit_product.dart';
import 'package:isd_application/features%20new/incentives/domain/usecases/get_categories.dart';
import 'package:isd_application/features%20new/incentives/domain/usecases/get_incentives.dart';
import 'package:isd_application/features%20new/incentives/domain/usecases/get_products.dart';
import 'package:isd_application/features%20new/incentives/domain/usecases/parse_categories_from_csv.dart';
import 'package:isd_application/features%20new/incentives/presentation/bloc/category/add_category_cubit.dart';
import 'package:isd_application/features%20new/incentives/presentation/bloc/category/category_bloc.dart';
import 'package:isd_application/features%20new/incentives/presentation/bloc/incentive/add_incentive_cubit.dart';
import 'package:isd_application/features%20new/incentives/presentation/bloc/incentive/incentive_bloc.dart';
import 'package:isd_application/features%20new/incentives/presentation/bloc/product/add_product_cubit.dart';
import 'package:isd_application/features%20new/incentives/presentation/bloc/product/product_bloc.dart';

initIncentives(GetIt sl) {
  sl.registerFactory(() => AddIncentiveCubit(sl(), sl()));
  sl.registerFactory(() => AddCategoryCubit(sl(), sl(), sl(), sl()));
  sl.registerFactory(() => AddProductCubit(sl(), sl(), sl()));
  sl.registerLazySingleton(() => AddCategoryBundle(sl()));
  sl.registerLazySingleton(() => ParseCategoriesFromCsv());

  sl.registerLazySingleton(() => IncentiveBloc(sl()));
  sl.registerLazySingleton(() => CategoryBloc(sl(), sl()));
  sl.registerLazySingleton(() => ProductBloc(sl(), sl()));

  sl.registerLazySingleton(() => GetIncentives(sl()));
  sl.registerLazySingleton(() => GetCategories(sl()));
  sl.registerLazySingleton(() => GetProducts(sl()));
  sl.registerLazySingleton(() => EditProduct(sl()));

  sl.registerLazySingleton(() => AddIncentive(sl()));
  sl.registerLazySingleton(() => AddCategory(sl()));
  sl.registerLazySingleton(() => AddProduct(sl()));

  sl.registerLazySingleton<IncentiveRepository>(
    () => IncentiveRepositoryImpl(remoteDatasource: sl()),
  );
  sl.registerLazySingleton<IncentiveRemoteDatasource>(
    () => IncentiveRemoteDatasourrceImpl(firestore: sl()),
  );
}

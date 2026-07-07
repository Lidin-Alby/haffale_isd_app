import 'package:get_it/get_it.dart';
import 'package:isd_application/features%20new/bills/data/datasources/bill_remote_datasource.dart';
import 'package:isd_application/features%20new/bills/data/repositories/bill_repository_impl.dart';
import 'package:isd_application/features%20new/bills/domain/repositories/bill_repository.dart';
import 'package:isd_application/features%20new/bills/domain/usecases/add_bill.dart';
import 'package:isd_application/features%20new/bills/domain/usecases/delete_bill.dart';
import 'package:isd_application/features%20new/bills/domain/usecases/get_bills.dart';
import 'package:isd_application/features%20new/bills/domain/usecases/update_bill_status.dart';
import 'package:isd_application/features%20new/bills/presentation/bloc/bill_bloc.dart';
import 'package:isd_application/features%20new/bills/presentation/cubit/delete_bill_cubit.dart';
import 'package:isd_application/features%20new/bills/presentation/cubit/upload_bill_cubit.dart';

initBill(GetIt sl) {
  sl.registerFactory(() => UploadBillCubit(sl(), sl()));
  sl.registerLazySingleton(() => AddBill(sl()));
  sl.registerLazySingleton(() => DeleteBill(sl()));
  sl.registerFactory(() => DeleteBillCubit(sl(), sl()));
  sl.registerLazySingleton(() => GetBills(sl()));
  sl.registerLazySingleton(() => UpdateBillStatus(sl()));
  sl.registerLazySingleton(() => BillBloc(sl(), sl()));

  sl.registerLazySingleton<BillRepository>(() => BillRepositoryImpl(sl()));
  sl.registerLazySingleton<BillRemoteDatasource>(
    () => BillRemoteDatasourceImpl(sl(), sl()),
  );
}

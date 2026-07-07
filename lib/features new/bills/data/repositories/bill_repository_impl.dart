import 'dart:typed_data';

import 'package:isd_application/core/errors/exception.dart';
import 'package:isd_application/core/errors/failure.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/bills/data/datasources/bill_remote_datasource.dart';
import 'package:isd_application/features%20new/bills/data/models/bill_model.dart';
import 'package:isd_application/features%20new/bills/domain/entities/bill.dart';
import 'package:isd_application/features%20new/bills/domain/enums/bill_status.dart';
import 'package:isd_application/features%20new/bills/domain/repositories/bill_repository.dart';

class BillRepositoryImpl implements BillRepository {
  final BillRemoteDatasource remoteDatasource;

  BillRepositoryImpl(this.remoteDatasource);
  @override
  Future<Result<List<Bill>>> getBills(String uid) async {
    try {
      final bills = await remoteDatasource.getBills(uid);
      return Success(bills);
    } on ServerException catch (e) {
      return Error(ServerFailure(message: e.message));
    } catch (e) {
      return Error(UnexpectedFailure(message: e.toString()));
    }
  }

  @override
  Future<Result<Bill>> getBillDetails(String uid, String invoiceId) async {
    try {
      final bill = await remoteDatasource.getBillDetails(uid, invoiceId);
      return Success(bill);
    } on ServerException catch (e) {
      return Error(ServerFailure(message: e.message));
    } catch (e) {
      return Error(UnexpectedFailure(message: e.toString()));
    }
  }

  @override
  Future<Result<Bill>> addBill(
    String uid,
    Uint8List invoiceBytes,
    String filename,
    Bill newBill,
    Function(double progress) onProgress,
  ) async {
    try {
      final billModel = BillModel.fromEntity(newBill);
      final updatedModel = await remoteDatasource.addBill(
        uid,
        invoiceBytes,
        filename,
        billModel,
        onProgress,
      );
      return Success(updatedModel);
    } on ServerException catch (e) {
      return Error(ServerFailure(message: e.message));
    } catch (e) {
      return Error(UnexpectedFailure(message: e.toString()));
    }
  }

  @override
  Future<Result<void>> deleteBill(
    String uid,
    String invoiceId,
    String invoiceUrl,
  ) async {
    try {
      await remoteDatasource.deleteBill(uid, invoiceId, invoiceUrl);
      return Success(null);
    } on ServerException catch (e) {
      return Error(ServerFailure(message: e.message));
    } catch (e) {
      return Error(UnexpectedFailure(message: e.toString()));
    }
  }

  @override
  Future<Result<void>> updateBillStatus(
    String uid,
    String invoiceId,
    BillStatus newStatus,
    String? remarks,
  ) async {
    try {
      await remoteDatasource.updateBillStatus(
        uid,
        invoiceId,
        newStatus,
        remarks,
      );
      return Success(null);
    } on ServerException catch (e) {
      return Error(ServerFailure(message: e.message));
    } catch (e) {
      return Error(UnexpectedFailure(message: e.toString()));
    }
  }
}

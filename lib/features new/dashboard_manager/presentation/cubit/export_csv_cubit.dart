import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isd_application/core/utils/result.dart';
import 'package:isd_application/features%20new/dashboard_manager/domain/entities/csv_structure.dart';
import 'package:isd_application/features%20new/dashboard_manager/domain/usecases/get_csv_data.dart';
import 'package:isd_application/features%20new/dashboard_manager/presentation/utils/csv_exporter.dart';

part 'export_csv_state.dart';

class ExportCsvCubit extends Cubit<ExportCsvState> {
  final GetCsvData _getCsvData;
  ExportCsvCubit(this._getCsvData) : super(ExportCsvState());
  Future<void> onCsvExport(
    String teamId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    emit(state.copyWith(status: CsvStatus.processing));
    final results = await _getCsvData(teamId, startDate, endDate);
    switch (results) {
      case Success<List<CsvStructure>>(:var data):
        try {
          await CsvExporter().export(data);
          emit(state.copyWith(status: CsvStatus.success));
        } catch (e) {
          emit(state.copyWith(error: e.toString(), status: CsvStatus.error));
        }
      case Error<List<CsvStructure>>(:var failure):
        emit(state.copyWith(error: failure.message, status: CsvStatus.error));
    }
    ;
  }
}

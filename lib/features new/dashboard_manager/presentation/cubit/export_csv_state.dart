part of 'export_csv_cubit.dart';

enum CsvStatus { initial, processing, success, error }

class ExportCsvState {
  final CsvStatus status;
  final String? error;

  ExportCsvState({this.status = CsvStatus.initial, this.error});

  ExportCsvState copyWith({CsvStatus? status, String? error}) {
    return ExportCsvState(status: status ?? this.status, error: error);
  }
}

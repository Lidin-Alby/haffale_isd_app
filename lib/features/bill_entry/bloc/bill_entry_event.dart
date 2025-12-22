part of 'bill_entry_bloc.dart';

abstract class BillEntryEvent {}

class FetchProductsFromIncentive extends BillEntryEvent {
  final String incentiveName;

  FetchProductsFromIncentive(this.incentiveName);
}

class AddProductEvent extends BillEntryEvent {}

class OnInvoicePickEvent extends BillEntryEvent {
  final bool isCamera;

  OnInvoicePickEvent(this.isCamera);
}

class UploadBillEvent extends BillEntryEvent {
  final String invoiceId;
  final DateTime? soldDate;
  List<SoldProduct> soldProducts;
  final XFile? invoice;

  UploadBillEvent({
    required this.invoiceId,
    required this.soldDate,
    required this.invoice,
    required this.soldProducts,
  });
}

class OnDeleteProductFromBillEntryEvent extends BillEntryEvent {
  final int index;

  OnDeleteProductFromBillEntryEvent(this.index);
}

class ResetBillEvent extends BillEntryEvent {}

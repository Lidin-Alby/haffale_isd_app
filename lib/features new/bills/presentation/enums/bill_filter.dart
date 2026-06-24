enum BillFilter {
  all(label: 'All'),
  approved(label: 'Approved'),
  pending(label: 'Pending'),
  paid(label: 'Paid'),
  rejected(label: 'Rejected');

  final String label;
  const BillFilter({required this.label});
}

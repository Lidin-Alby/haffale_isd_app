enum IncentiveType {
  defaultAmt(label: 'Default'),
  combo(label: 'Combo'),
  aging(label: 'Aging');

  final String label;

  const IncentiveType({required this.label});
}

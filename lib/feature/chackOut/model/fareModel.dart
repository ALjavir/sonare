class Faremodel {
  final int inSideDhaka;
  final int outSideDhaka;
  final int tax;

  Faremodel(
      {required this.inSideDhaka,
      required this.outSideDhaka,
      required this.tax});

  factory Faremodel.fromMap(Map<String, dynamic> data) {
    return Faremodel(
        inSideDhaka: data['inSideDhaka'],
        outSideDhaka: data['outSideDhaka'],
        tax: data['tax']);
  }
}

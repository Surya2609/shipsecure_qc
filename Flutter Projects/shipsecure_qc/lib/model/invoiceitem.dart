// class SalesInvoiceItem {
//   final String itemCode;
//   final String itemName;
//   final double qty;
//   final double rate;
//   final double amount;
//
//   SalesInvoiceItem({
//     required this.itemCode,
//     required this.itemName,
//     required this.qty,
//     required this.rate,
//     required this.amount,
//   });
//
//   /// Factory constructor to create a SalesInvoiceItem from a JSON map.
//   factory SalesInvoiceItem.fromJson(Map<String, dynamic> json) {
//     return SalesInvoiceItem(
//       itemCode: json['item_code'] as String,
//       itemName: json['item_name'] as String,
//       qty: (json['qty'] as num).toDouble(),
//       rate: (json['rate'] as num).toDouble(),
//       amount: (json['amount'] as num).toDouble(),
//     );
//   }
// }
// models.dart
class SalesInvoice {
  final String name;
  final String customer;
  final String postingDate;
  final double grandTotal;
  final List<SalesInvoiceItem> items; // Nested list for child items

  SalesInvoice({
    required this.name,
    required this.customer,
    required this.postingDate,
    required this.grandTotal,
    required this.items,
  });

  // Factory constructor to create a SalesInvoice from a JSON map
  factory SalesInvoice.fromJson(Map<String, dynamic> json) {
    // Safely cast the 'items' list and map each item to a SalesInvoiceItem object
    var itemsList = json['items'] as List;
    List<SalesInvoiceItem> parsedItems = itemsList
        .map((i) => SalesInvoiceItem.fromJson(i as Map<String, dynamic>))
        .toList();

    return SalesInvoice(
      name: json['name'] as String,
      customer: json['customer'] as String,
      postingDate: json['posting_date'] as String,
      grandTotal: (json['grand_total'] as num).toDouble(), // Robust casting for numbers
      items: parsedItems,
    );
  }
}

class SalesInvoiceItem {
  final String itemRowId;
  final String itemCode;
  final String itemName;
  final double qty;
  final double rate;
  final double amount;

  SalesInvoiceItem({
    required this.itemRowId,
    required this.itemCode,
    required this.itemName,
    required this.qty,
    required this.rate,
    required this.amount,
  });

  // Factory constructor to create a SalesInvoiceItem from a JSON map
  factory SalesInvoiceItem.fromJson(Map<String, dynamic> json) {
    return SalesInvoiceItem(
      itemRowId: json['item_row_id'] as String,
      itemCode: json['item_code'] as String,
      itemName: json['item_name'] as String,
      qty: (json['qty'] as num).toDouble(),
      rate: (json['rate'] as num).toDouble(),
      amount: (json['amount'] as num).toDouble(),
    );
  }
}
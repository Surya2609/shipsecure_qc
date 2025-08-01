//
// class SalesInvoicesReportScreen extends StatefulWidget {
//   @override
//   _SalesInvoicesReportScreenState createState() => _SalesInvoicesReportScreenState();
// }
//
// class _SalesInvoicesReportScreenState extends State<SalesInvoicesReportScreen> {
//   late Future<List<SalesInvoice>> _salesInvoicesFuture;
//
//   @override
//   void initState() {
//     super.initState();
//     // Initialize the Future to fetch data when the screen is created.
//     _salesInvoicesFuture = SalesInvoiceApiService().fetchSalesInvoices();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Sales Invoices Report'),
//         centerTitle: true,
//         backgroundColor: Colors.blueAccent,
//       ),
//       body: FutureBuilder<List<SalesInvoice>>(
//         future: _salesInvoicesFuture,
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             // Show a loading indicator while data is being fetched.
//             return const Center(child: CircularProgressIndicator());
//           } else if (snapshot.hasError) {
//             // Display an error message if something went wrong.
//             return Center(
//               child: Padding(
//                 padding: const EdgeInsets.all(16.0),
//                 child: Text(
//                   'Error: ${snapshot.error}',
//                   textAlign: TextAlign.center,
//                   style: const TextStyle(color: Colors.red, fontSize: 16),
//                 ),
//               ),
//             );
//           } else if (!snapshot.hasData |
//
//           | snapshot.data!.isEmpty) {
//             // Display a message if no data is found.
//             return const Center(child: Text('No sales invoices found.'));
//           } else {
//             // Display the list of sales invoices using ListView.builder.
//             return ListView.builder(
//               itemCount: snapshot.data!.length,
//               itemBuilder: (context, index) {
//                 SalesInvoice invoice = snapshot.data![index];
//                 return Card(
//                   margin: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
//                   elevation: 4.0,
//                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10.0)),
//                   child: ExpansionTile(
//                     leading: const Icon(Icons.receipt, color: Colors.blueGrey),
//                     title: Text(
//                       'Invoice: ${invoice.name}',
//                       style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
//                     ),
//                     subtitle: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children:,
//                     ),
//                     children:,
//                     rows: invoice.items.map((item) => DataRow(
//                       cells: <DataCell>,
//                     )).toList(),
//                   ),
//                 ),
//                 ),
//                 ],
//                 ),
//                 );
//               },
//             );
//           }
//         },
//       ),
//     );
//   }
// }
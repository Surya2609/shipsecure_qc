import 'dart:convert';

import 'package:shipsecure_qc/constants.dart';

import '../model/invoice.dart';
import 'package:http/http.dart' as http;

class SalesInvoiceApiService {
  // IMPORTANT: Replace this URL with your actual ERPNext site URL and custom API path.
  // Example for local ERPNext on host machine with Android emulator:
  // final String _erpnextBaseUrl = 'http://10.0.2.2:8000'; // Assuming ERPNext is on port 8000
  //
  // Make sure 'your_custom_app' and 'api.get_sales_invoices_with_items' match your ERPNext setup.
  final String _apiPath = '/api/method/my_api_app.api_methods.hello_world.get_sales_invoices_with_items';


  Future<List<SalesInvoice>> fetchSalesInvoices(String sessionId) async {
    final Uri apiUrl = Uri.parse('$baseUrl$_apiPath');

    if (sessionId.isEmpty) {
      throw Exception('Session ID is empty. Please log in again.');
    }
    // Extract 'sid=...' part from the full cookie string if necessary
    String cookieValue = sessionId.split(';')[0];

    try {
      final response = await http.get(
        apiUrl,
        headers: {
          "Content-Type": "application/json",
          "Cookie": cookieValue, // Send the session ID as a cookie
        },
      );

      if (response.statusCode == 200) {
        // Frappe API responses typically wrap the actual data payload within a 'message' key.
        final Map<String, dynamic> responseBody = json.decode(response.body);
        final List<dynamic> jsonList = responseBody['message'];

        // Map the list of JSON objects to a list of SalesInvoice Dart objects
        return jsonList.map((json) => SalesInvoice.fromJson(json)).toList();
      } else {
        // Handle non-200 status codes (e.g., 401 Unauthorized, 404 Not Found, 500 Internal Server Error)
        print('API Error: ${response.statusCode} - ${response.body}');
        throw Exception('Failed to load sales invoices: Server responded with ${response.statusCode}');
      }
    } catch (e) {
      // Handle network errors (e.g., no internet connection, host unreachable)
      print('Network Error: $e');
      throw Exception('Failed to connect to ERPNext API. Please check your network or API URL.');
    }
  }
}
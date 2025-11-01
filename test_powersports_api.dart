import 'dart:convert';
import 'package:http/http.dart' as http;

void main() async {
  print('🔍 Testing Powersports API...\n');

  // Test berbagai endpoint yang mungkin
  final endpoints = [
    'https://car-data.p.rapidapi.com/api/models/powersports',
    'https://api.api-ninjas.com/v1/motorcycles',
    'https://vpic.nhtsa.dot.gov/api/vehicles/GetModelsForMake/honda?format=json',
    'https://www.carqueryapi.com/api/0.3/?cmd=getTrims&make=honda',
  ];

  for (var endpoint in endpoints) {
    print('Testing: $endpoint');
    try {
      final response = await http.get(
        Uri.parse(endpoint),
        headers: {
          'User-Agent': 'Mozilla/5.0',
          'Accept': 'application/json',
        },
      ).timeout(Duration(seconds: 5));

      print('Status Code: ${response.statusCode}');
      
      if (response.statusCode == 200) {
        print('✅ SUCCESS!');
        print('Response preview: ${response.body.substring(0, response.body.length > 200 ? 200 : response.body.length)}...');
        
        // Parse JSON
        try {
          final data = json.decode(response.body);
          print('JSON parsed successfully!');
          print('Data type: ${data.runtimeType}');
          if (data is List) {
            print('Array length: ${data.length}');
            if (data.isNotEmpty) {
              print('First item keys: ${data[0].keys}');
            }
          } else if (data is Map) {
            print('Object keys: ${data.keys}');
          }
        } catch (e) {
          print('⚠️ JSON parse error: $e');
        }
      } else {
        print('❌ Failed with status: ${response.statusCode}');
        print('Response: ${response.body.substring(0, response.body.length > 100 ? 100 : response.body.length)}');
      }
    } catch (e) {
      print('❌ Error: $e');
    }
    print('---\n');
  }
}

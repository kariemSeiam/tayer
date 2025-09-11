import 'package:dio/dio.dart';

class ApiServices {
  final String _baseUrl = 'https://uaypyjnhrvcgpjiuvrkx.supabase.co/rest/v1/';
  Dio dio = Dio();
  final apiKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InVheXB5am5ocnZjZ3BqaXV2cmt4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDQ2MTg1MjUsImV4cCI6MjA2MDE5NDUyNX0.gUjUjWfQ0ElDaFqerPXX8H57_cox2NEFBr5wYX4Yc_A';
  ApiServices();

  Future<Response> getData(String endpoint, String filter,
      [int start = 0, int? end]) async {
    return await dio.get(
      _baseUrl + endpoint + filter,
      options: Options(
        headers: {'apikey': apiKey, 'Range': "$start-$end"},
      ),
    );
  }

  Future<Response> postData(
      {required String endpoint, Map<String, dynamic>? data}) async {
    return await dio.post(_baseUrl + endpoint,
        data: data,
        options: Options(headers: {
          'apikey': apiKey,
        }));
  }

  Future<Response> patchData(
      {required String endpoint, Map<String, dynamic>? data}) async {
    return await dio.patch(_baseUrl + endpoint,
        data: data,
        options: Options(headers: {
          'apikey': apiKey,
        }));
  }
}

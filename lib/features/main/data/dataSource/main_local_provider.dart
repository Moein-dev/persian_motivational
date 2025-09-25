import 'package:persian_motivational/core/data/motivations.dart';

class MainLocalProvider {
  Future<Map<String, dynamic>> getMotivations() async {
    final Map<String, dynamic> response = motivations;
    return response;
  }
}

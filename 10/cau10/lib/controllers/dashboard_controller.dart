import '../data/models/dashboard_data.dart';
import '../data/repository/dashboard_repository.dart';

class DashboardController {
  final DashboardRepository _repository = DashboardRepository();

  Future<DashboardData> getDashboard() {
    return _repository.fetchDashboard();
  }
}
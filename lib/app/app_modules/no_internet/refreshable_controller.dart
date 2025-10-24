// Base interface for controllers that support data refreshing
abstract class RefreshableController {
  Future<void> refreshData();
}
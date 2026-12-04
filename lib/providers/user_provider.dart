import 'package:flutter/foundation.dart';
import '../models/user.dart';
import '../services/api_service.dart';

class UserProvider extends ChangeNotifier {
  final ApiService _apiService;

  UserProvider({ApiService? apiService})
      : _apiService = apiService ?? ApiService();

  List<User> _users = [];
  String _searchQuery = '';
  bool _isLoading = false;
  bool _isDataLoaded = false; // Latihan 5: Flag caching
  String? _errorMessage;

  // Latihan 2: Getter mengembalikan daftar yang sudah difilter
  List<User> get users {
    if (_searchQuery.isEmpty) return _users;
    final query = _searchQuery.toLowerCase();
    return _users.where((user) {
      return user.name.toLowerCase().contains(query) ||
          user.email.toLowerCase().contains(query);
    }).toList();
  }

  bool get isLoading => _isLoading;
  bool get isDataLoaded => _isDataLoaded;
  String? get errorMessage => _errorMessage;
  bool get hasError => _errorMessage != null;
  bool get isEmpty => users.isEmpty && !_isLoading && !hasError;

  /// Latihan 2: Mengubah kata kunci pencarian secara real-time
  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  /// Latihan 5: Fetch data dengan dukungan caching & forceRefresh
  Future<void> fetchUsers({bool forceRefresh = false}) async {
    // Jika data sudah dimuat dan bukan forceRefresh, gunakan cache
    if (_isDataLoaded && !forceRefresh) return;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _users = await _apiService.getUsers();
      _isDataLoaded = true;
      _errorMessage = null;
    } catch (e) {
      _errorMessage = e.toString();
      if (!forceRefresh) {
        _users = [];
        _isDataLoaded = false;
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Force refresh untuk memuat ulang dari API
  Future<void> refresh() async {
    await fetchUsers(forceRefresh: true);
  }

  @override
  void dispose() {
    _apiService.dispose();
    super.dispose();
  }
}
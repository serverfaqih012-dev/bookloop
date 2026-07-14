import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:bookloop/model/book_models.dart';
import 'package:bookloop/dataaccess/book_dataaccess.dart';

class BookController extends GetxController {
  final BookDataAccess _dataAccess = BookDataAccess();
  final GetStorage _storage = GetStorage();

  final RxInt selectedIndex = 0.obs;
  final RxList<BookItem> bookLocalList = <BookItem>[].obs;

  final RxList<BookRecommendation> searchResults = <BookRecommendation>[].obs;
  final RxBool isSearching = false.obs;

  final RxString profileName = ''.obs;
  final RxString profilePhone = ''.obs;
  final RxString profileImagePath = ''.obs;

  static const String _keyName = 'profileName';
  static const String _keyPhone = 'profilePhone';
  static const String _keyImage = 'profileImagePath';

  @override
  void onInit() {
    super.onInit();
    _loadProfile();
    getBookLocal();
  }

  void _loadProfile() {
    profileName.value = _storage.read(_keyName) ?? '';
    profilePhone.value = _storage.read(_keyPhone) ?? '';
    profileImagePath.value = _storage.read(_keyImage) ?? '';
  }

  void changeTab(int index) {
    selectedIndex.value = index;
  }

  Future<void> getBookLocal() async {
    final items = await _dataAccess.getAll();
    bookLocalList.value = items;
  }

  Future<void> insertBook(BookItem item) async {
    await _dataAccess.insert(item);
    await getBookLocal();
  }

  Future<void> updateBookStatus(int id, String status) async {
    await _dataAccess.updateStatus(id, status);
    await getBookLocal();
  }

  Future<void> deleteBook(int id) async {
    await _dataAccess.delete(id);
    await getBookLocal();
  }

  Future<void> searchBookOnline(String query) async {
    if (query.trim().isEmpty) return;
    isSearching.value = true;
    try {
      final response = await GetConnect().get(
        'https://openlibrary.org/search.json?q=${Uri.encodeComponent(query)}&limit=10',
      );
      if (response.statusCode == 200) {
        final List<dynamic> data = response.body['docs'] as List<dynamic>;
        searchResults.value =
            data.map((json) => BookRecommendation.fromJson(json)).toList();
      } else {
        searchResults.clear();
      }
    } catch (e) {
      searchResults.clear();
    } finally {
      isSearching.value = false;
    }
  }

  void updateProfileName(String name) {
    profileName.value = name;
    _storage.write(_keyName, name);
  }

  void updateProfilePhone(String phone) {
    profilePhone.value = phone;
    _storage.write(_keyPhone, phone);
  }

  void updateProfileImagePath(String path) {
    profileImagePath.value = path;
    _storage.write(_keyImage, path);
  }
}

class FavoriteManager {
  static final List<Map<String, dynamic>> _favorites = [];

  static void addFavorite(String name, String type) {
    _favorites.add({
      'name': name,
      'type': type, // 'service' or 'product'
    });
  }

  static void removeFavorite(String name) {
    _favorites.removeWhere((item) => item['name'] == name);
  }

  static List<Map<String, dynamic>> getFavorites() {
    return _favorites;
  }

  static bool isFavorite(String name) {
    return _favorites.any((item) => item['name'] == name);
  }
}

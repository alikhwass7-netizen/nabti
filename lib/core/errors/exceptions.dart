/// Base exception classes for local storage and data sources
class CacheException implements Exception {
  final String message;
  const CacheException([this.message = 'Cache operation failed']);

  @override
  String toString() => 'CacheException: $message';
}

class LocalAssetException implements Exception {
  final String message;
  const LocalAssetException([this.message = 'Failed to load local asset']);

  @override
  String toString() => 'LocalAssetException: $message';
}

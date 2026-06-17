/// Exceptions thrown by datasources (data layer only).
///
/// Repositories catch these and map them to [Failure]s before they ever
/// reach the domain or presentation layers.
class ServerException implements Exception {
  final String message;
  const ServerException([this.message = 'Server error']);
}

class NetworkException implements Exception {
  final String message;
  const NetworkException([this.message = 'No internet connection']);
}

class CacheException implements Exception {
  final String message;
  const CacheException([this.message = 'Cache error']);
}

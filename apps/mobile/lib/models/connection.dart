class ServiceConnection {
  const ServiceConnection({
    required this.id,
    required this.name,
    required this.baseUrl,
    this.lastStatusCode,
    this.lastElapsedMs,
    this.lastCheckedAtMs,
    this.lastError,
  });

  final String id;
  final String name;
  final String baseUrl;
  final int? lastStatusCode;
  final int? lastElapsedMs;
  final int? lastCheckedAtMs;
  final String? lastError;

  String get host {
    final uri = Uri.tryParse(baseUrl);
    if (uri == null || uri.host.isEmpty) return baseUrl;
    return uri.port > 0 && uri.port != 80 && uri.port != 443
        ? '${uri.host}:${uri.port}'
        : uri.host;
  }

  ServiceConnection copyWith({
    String? name,
    String? baseUrl,
    int? lastStatusCode,
    int? lastElapsedMs,
    int? lastCheckedAtMs,
    String? lastError,
    bool clearLastError = false,
  }) {
    return ServiceConnection(
      id: id,
      name: name ?? this.name,
      baseUrl: baseUrl ?? this.baseUrl,
      lastStatusCode: lastStatusCode ?? this.lastStatusCode,
      lastElapsedMs: lastElapsedMs ?? this.lastElapsedMs,
      lastCheckedAtMs: lastCheckedAtMs ?? this.lastCheckedAtMs,
      lastError: clearLastError ? null : (lastError ?? this.lastError),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'baseUrl': baseUrl,
      'lastStatusCode': lastStatusCode,
      'lastElapsedMs': lastElapsedMs,
      'lastCheckedAtMs': lastCheckedAtMs,
      'lastError': lastError,
    };
  }

  factory ServiceConnection.fromJson(Map<String, dynamic> json) {
    return ServiceConnection(
      id: json['id'] as String,
      name: json['name'] as String,
      baseUrl: json['baseUrl'] as String,
      lastStatusCode: json['lastStatusCode'] as int?,
      lastElapsedMs: json['lastElapsedMs'] as int?,
      lastCheckedAtMs: json['lastCheckedAtMs'] as int?,
      lastError: json['lastError'] as String?,
    );
  }
}

class RequestResponseData {
  const RequestResponseData({
    required this.ok,
    required this.statusCode,
    required this.elapsedMs,
    required this.body,
    required this.error,
  });

  final bool ok;
  final int statusCode;
  final int elapsedMs;
  final String body;
  final String error;
}

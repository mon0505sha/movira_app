import 'dart:convert';
import 'dart:io';

/// Production REST API client connecting MOVIRA Flutter UI to the
/// Node.js + Express + MongoDB backend (`/api/v1`).
class MoviraApiClient {
  MoviraApiClient({
    this.baseUrl = 'http://10.0.2.2:5000/api/v1', // Android emulator -> localhost:5000
    String? token,
  }) : _token = token;

  final String baseUrl;
  String? _token;

  String? get token => _token;
  set token(String? value) => _token = value;

  Future<Map<String, dynamic>> _request(
    String method,
    String path, {
    Map<String, dynamic>? body,
  }) async {
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 8);
    try {
      final uri = Uri.parse('$baseUrl$path');
      final req = await client.openUrl(method, uri);
      req.headers.set(HttpHeaders.contentTypeHeader, 'application/json');
      if (_token != null && _token!.isNotEmpty) {
        req.headers.set(HttpHeaders.authorizationHeader, 'Bearer $_token');
      }
      if (body != null) {
        req.write(jsonEncode(body));
      }
      final res = await req.close();
      final raw = await res.transform(utf8.decoder).join();
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      if (res.statusCode >= 400 || decoded['success'] == false) {
        final err = decoded['error'] as Map<String, dynamic>?;
        throw HttpException(err?['message']?.toString() ?? 'Request failed');
      }
      return decoded;
    } finally {
      client.close();
    }
  }

  // Auth
  Future<Map<String, dynamic>> signUp(String name, String email, String password) async {
    final res = await _request('POST', '/auth/signup', body: {
      'name': name,
      'email': email,
      'password': password,
    });
    _token = res['data']['token'] as String?;
    return res;
  }

  Future<Map<String, dynamic>> login(String email, String password) async {
    final res = await _request('POST', '/auth/login', body: {
      'email': email,
      'password': password,
    });
    _token = res['data']['token'] as String?;
    return res;
  }

  Future<Map<String, dynamic>> googleSignIn(String name, String email) async {
    final res = await _request('POST', '/auth/google', body: {
      'name': name,
      'email': email,
    });
    _token = res['data']['token'] as String?;
    return res;
  }

  Future<Map<String, dynamic>> forgotPassword(String email) =>
      _request('POST', '/auth/forgot-password', body: {'email': email});

  Future<Map<String, dynamic>> verifyOtp(String email, String otp) =>
      _request('POST', '/auth/verify-otp', body: {'email': email, 'otp': otp});

  // Dances & Search
  Future<Map<String, dynamic>> fetchDances({String? q, String? country, String? level}) {
    final params = <String, String>{};
    if (q != null && q.isNotEmpty) params['q'] = q;
    if (country != null && country != 'All') params['country'] = country;
    if (level != null && level != 'All') params['level'] = level;
    final qs = params.isEmpty ? '' : '?${Uri(queryParameters: params).query}';
    return _request('GET', '/dances$qs');
  }

  Future<Map<String, dynamic>> fetchIndiaStateWise() =>
      _request('GET', '/dances/india/state-wise');

  Future<Map<String, dynamic>> fetchWorldDances() =>
      _request('GET', '/dances/world');

  Future<Map<String, dynamic>> fetchDanceDetail(String slug) =>
      _request('GET', '/dances/$slug');

  // Videos & Tutorials
  Future<Map<String, dynamic>> fetchVideos({String? category}) =>
      _request('GET', '/videos${category != null ? "?category=$category" : ""}');

  Future<Map<String, dynamic>> saveVideoProgress(String videoId, int seconds) =>
      _request('POST', '/videos/$videoId/progress', body: {'seconds': seconds});

  Future<Map<String, dynamic>> toggleVideoBookmark(String videoId) =>
      _request('POST', '/videos/$videoId/bookmark');

  Future<Map<String, dynamic>> fetchTutorials({String? level}) =>
      _request('GET', '/tutorials${level != null ? "?level=$level" : ""}');

  Future<Map<String, dynamic>> completeTutorialStep(String danceSlug, int stepIndex) =>
      _request('POST', '/tutorials/complete', body: {
        'danceSlug': danceSlug,
        'stepIndex': stepIndex,
      });

  // Quizzes, Profile, Collections, Progress, Notifications, Community, AI
  Future<Map<String, dynamic>> fetchQuizzes({String? level}) =>
      _request('GET', '/quizzes${level != null ? "?level=$level" : ""}');

  Future<Map<String, dynamic>> submitQuizAttempt(Map<String, dynamic> payload) =>
      _request('POST', '/quizzes/attempts', body: payload);

  Future<Map<String, dynamic>> fetchProfile() => _request('GET', '/profile');

  Future<Map<String, dynamic>> updateProfile(Map<String, dynamic> payload) =>
      _request('PATCH', '/profile', body: payload);

  Future<Map<String, dynamic>> fetchCollections() => _request('GET', '/collections');

  Future<Map<String, dynamic>> createCollection(String name) =>
      _request('POST', '/collections', body: {'name': name});

  Future<Map<String, dynamic>> renameCollection(String id, String name) =>
      _request('PATCH', '/collections/$id', body: {'name': name});

  Future<Map<String, dynamic>> fetchProgressDashboard() => _request('GET', '/progress');

  Future<Map<String, dynamic>> fetchNotifications() => _request('GET', '/notifications');

  Future<Map<String, dynamic>> fetchCommunityPosts() => _request('GET', '/community');

  Future<Map<String, dynamic>> createCommunityPost(Map<String, dynamic> payload) =>
      _request('POST', '/community', body: payload);

  Future<Map<String, dynamic>> askAssistant(String query) =>
      _request('POST', '/assistant/ask', body: {'query': query});
}

import 'dart:convert';
import 'dart:typed_data';

import 'package:http/http.dart' as http;
import 'api_config.dart';

class ApiService {
  static final ApiService _instance = ApiService._internal();

  factory ApiService() {
    return _instance;
  }

  ApiService._internal();

  // Inscription — utilise phone pas email
  Future<Map<String, dynamic>> register({
    required String phone,
    required String password,
    required String fullName,
    required String role,
    String language = 'fr',
    String? specialty,
    String? cnomNumber,
    List<String>? languages,
  }) async {
    try {
      // Nettoie le numéro de téléphone : enlève les espaces
      final cleanPhone = phone.replaceAll(' ', '').replaceAll('-', '');
      
      final payload = {
        'phone': cleanPhone,
        'password': password,
        'full_name': fullName,
        'role': role,
        'language': language,
        if (specialty != null && specialty.trim().isNotEmpty)
          'specialty': specialty.trim(),
        if (cnomNumber != null && cnomNumber.trim().isNotEmpty)
          'cnom_number': cnomNumber.trim(),
        if (languages != null && languages.isNotEmpty) 'languages': languages,
      };

      final response = await http.post(
        Uri.parse('$apiBaseUrl/auth/register'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(payload),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Inscription échouée: ${response.body}');
      }
    } catch (e) {
      throw Exception('Erreur inscription: $e');
    }
  }

  // Connexion — utilise phone pas email
  Future<Map<String, dynamic>> login({
    required String phone,
    required String password,
  }) async {
    try {
      // Nettoie le numéro de téléphone : enlève les espaces et tirets
      final cleanPhone = phone.replaceAll(' ', '').replaceAll('-', '');
      
      final response = await http.post(
        Uri.parse('$apiBaseUrl/auth/login'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'phone': cleanPhone,
          'password': password,
        }),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Connexion échouée: ${response.body}');
      }
    } catch (e) {
      throw Exception('Erreur connexion: $e');
    }
  }

  // Rafraîchir les tokens
  Future<Map<String, dynamic>> refreshToken(String refreshToken) async {
    try {
      final response = await http.post(
        Uri.parse('$apiBaseUrl/auth/refresh'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'refresh_token': refreshToken}),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Refresh échoué: ${response.body}');
      }
    } catch (e) {
      throw Exception('Erreur refresh: $e');
    }
  }

  // Déconnexion — révoque le refresh token côté serveur
  Future<void> logout({required String refreshToken}) async {
    try {
      final response = await http.post(
        Uri.parse('$apiBaseUrl/auth/logout'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'refresh_token': refreshToken}),
      );

      if (response.statusCode != 204) {
        throw Exception('Erreur déconnexion: ${response.body}');
      }
    } catch (e) {
      throw Exception('Erreur déconnexion: $e');
    }
  }

  // Triage vocal — upload fichier audio
  Future<Map<String, dynamic>> submitTriageAudio({
    String? filePath,
    Uint8List? audioBytes,
    required String language,
    required String token,
  }) async {
    if (useMockApi) {
      return _demoTriageResult(language);
    }

    try {
      var request = http.MultipartRequest(
        'POST',
        Uri.parse('$apiBaseUrl/triage/voice'),
      );

      request.headers['Authorization'] = 'Bearer $token';

      if (audioBytes != null) {
        request.files.add(
          http.MultipartFile.fromBytes(
            'audio_file',
            audioBytes,
            filename: 'audio.wav',
          ),
        );
      } else if (filePath != null) {
        request.files.add(
          await http.MultipartFile.fromPath('audio_file', filePath),
        );
      } else {
        throw Exception('Aucun fichier audio disponible pour l’envoi.');
      }

      request.fields['language'] = language;

      var response = await request.send();
      final responseBody = await response.stream.bytesToString();

      if (response.statusCode == 200 || response.statusCode == 201) {
        return jsonDecode(responseBody);
      } else {
        throw Exception('Triage échoué: $responseBody');
      }
    } catch (e) {
      throw Exception('Erreur triage: $e');
    }
  }

  // Profil utilisateur connecté
  Future<Map<String, dynamic>> getUserProfile(String token) async {
    try {
      final response = await http.get(
        Uri.parse('$apiBaseUrl/auth/me'),
        headers: {'Authorization': 'Bearer $token'},
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Profil introuvable');
      }
    } catch (e) {
      throw Exception('Erreur profil: $e');
    }
  }

  // Historique des triages
  Future<Map<String, dynamic>> getTriageHistory(String token) async {
    try {
      final response = await http.get(
        Uri.parse('$apiBaseUrl/triage/history'),
        headers: {'Authorization': 'Bearer $token'},
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Historique introuvable');
      }
    } catch (e) {
      throw Exception('Erreur historique: $e');
    }
  }

  // TODO: findAvailableDoctors — disponible après build du module matching
  Future<List<Map<String, dynamic>>> findAvailableDoctors({
    required String token,
    required String language,
    required int urgencyLevel,
  }) async {
    if (useMockApi) {
      return _demoDoctors(language);
    }

    try {
      final uri = Uri.parse('$apiBaseUrl/doctors/match').replace(
        queryParameters: {
          'language': language,
          'urgency_level': urgencyLevel.toString(),
        },
      );
      final response = await http.get(
        uri,
        headers: {'Authorization': 'Bearer $token'},
      );

      if (response.statusCode == 200) {
        final body = jsonDecode(response.body);
        final doctors = body['doctors'] as List<dynamic>? ?? [];
        return doctors.cast<Map<String, dynamic>>();
      } else {
        throw Exception('Matching medecin echoue: ${response.body}');
      }
    } catch (e) {
      throw Exception('Erreur matching medecin: $e');
    }
  }

  Map<String, dynamic> _demoTriageResult(String language) {
    return {
      'id': 'demo-triage',
      'urgency_level': 2,
      'summary':
          'Vos symptomes ont ete recus. Le service IA reel est indisponible pour le moment.',
      'advice':
          'Surveillez vos symptomes, hydratez-vous et consultez un professionnel de sante si la situation empire.',
      'transcript': 'Enregistrement vocal pret pour analyse.',
      'language': language,
      'created_at': DateTime.now().toIso8601String(),
      'is_demo': true,
    };
  }

  List<Map<String, dynamic>> _demoDoctors(String language) {
    return [
      {
        'id': 'demo-doctor-1',
        'user_id': 'demo-user-doctor-1',
        'full_name': 'Dr. Amadou Fall',
        'specialty': 'Medecine generale',
        'cnom_number': 'DEMO-CNOM-001',
        'languages': [language, 'fr', 'wo'],
        'is_available': true,
        'photo_url': null,
        'match_reason': 'Mode demo',
      },
      {
        'id': 'demo-doctor-2',
        'user_id': 'demo-user-doctor-2',
        'full_name': 'Dr. Aminata Diop',
        'specialty': 'Pediatrie',
        'cnom_number': 'DEMO-CNOM-002',
        'languages': ['fr', 'wo', 'en'],
        'is_available': true,
        'photo_url': null,
        'match_reason': 'Mode demo',
      },
    ];
  }
}

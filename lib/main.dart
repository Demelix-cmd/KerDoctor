import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'api_service.dart';
import 'package:record/record.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import 'services/user_provider.dart';
import 'src/audio_blob_loader.dart';
import 'src/file_io.dart' if (dart.library.html) 'src/file_stub.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const KerDoctorApp());
}

class K {
  static const orange = Color(0xFFE8621A);
  static const orangeLight = Color(0xFFFFF3EC);
  static const orangeDark = Color(0xFFC44E0F);
  static const navy = Color(0xFF1A2B4A);
  static const dark = Color(0xFF0F1E36);
  static const gray = Color(0xFF64748B);
  static const grayLight = Color(0xFFF1F5F9);
  static const grayBorder = Color(0xFFE2E8F0);
  static const white = Colors.white;
  static const green = Color(0xFF16A34A);
  static const greenBg = Color(0xFFDCFCE7);
  static const red = Color(0xFFDC2626);
  static const yellow = Color(0xFFD97706);
  static const yellowBg = Color(0xFFFEF3C7);
  static const teal = Color(0xFF0D9488);
}

const Map<String, Map<String, String>> translations = {
  'fr': {
    'login_title': 'Connexion',
    'login_subtitle': 'Entrez votre numéro et mot de passe',
    'phone_label': 'Numéro de téléphone',
    'phone_hint': '+221771234567',
    'password_label': 'Mot de passe',
    'login_button': 'Se connecter',
    'no_account': 'Pas de compte ? ',
    'signup_text': "S'inscrire",
    'register_title': 'Créer un compte',
    'register_subtitle': 'Rejoignez KerDoctor gratuitement',
    'name_label': 'Nom complet',
    'register_button': "S'inscrire",
    'register_error': 'Erreur lors de l\'inscription — vérifiez vos données',
    'login_error': 'Téléphone ou mot de passe incorrect',
<<<<<<< HEAD
    'profile_title': 'Mon profil',
    'profile_subtitle': 'Détails de votre compte',
    'profile_phone': 'Téléphone',
    'profile_role': 'Rôle',
    'profile_language': 'Langue',
    'logout_button': 'Se déconnecter',
    'profile_loading': 'Chargement du profil...',
    'profile_error': 'Impossible de charger le profil',
=======
    'home_welcome_back': 'Bon retour,',
    'home_start_consultation': 'Commencez votre consultation',
    'home_fee_description': 'Obtenez des conseils médicaux professionnels instantanément. Frais forfaitaire de ',
    'home_no_hidden_costs': '. Aucun coût caché.',
    'home_consultation_fee_label': 'Frais de consultation',
    'home_consultation_fee_amount': '3 000 FCFA',
    'home_consult_button': 'Parlez à un médecin',
    'home_quick_actions': 'Actions rapides',
    'quick_prescriptions': 'Ordonnances',
    'quick_medication_reminders': 'Médicaments\nRappels',
    'quick_history': 'Historique',
    'quick_support': 'Support',
    'quick_none': 'Aucune pour le moment',
    'quick_after_consultation': 'Après consultation',
    'quick_no_triage': 'Aucun triage',
    'quick_available': 'Disponible',
    'health_tip_title': 'Conseil santé du jour',
    'health_tip_text': 'Restez hydraté sous la chaleur. Buvez au moins 2 litres d’eau par jour pour maintenir votre niveau d’énergie.',
    'symptom_check_title': 'Décrivez ce que vous ressentez',
    'symptom_check_description': 'Appuyez sur le micro et parlez clairement dans votre langue préférée (Wolof, Français ou Anglais).',
    'symptom_record_ready': 'Prêt à enregistrer',
    'symptom_record_done': 'Enregistrement terminé',
    'symptom_recording': 'Parlez maintenant, puis touchez à nouveau pour arrêter.',
    'symptom_recording_ready': 'Votre message est prêt à l’analyse.',
    'symptom_recording_prompt': 'Appuyez sur le micro et décrivez vos symptômes en Wolof, Pulaar, Français ou Anglais.',
    'symptom_analyze': 'Analyser les symptômes',
    'symptom_no_micro_permission': 'Permission micro manquante',
    'symptom_playback_not_implemented': 'Lecture non implémentée',
    'symptom_record_button_stop': 'Arrêter',
    'symptom_record_button_tap_to_speak': 'Appuyez pour parler',
    'symptom_playback': 'Lecture',
    'symptom_clear': 'Effacer',
    'nav_home': 'Accueil',
    'nav_consults': 'Consultations',
    'nav_profile': 'Profil',
    'welcome_language_select': 'Choisissez votre langue pour démarrer.',
    'welcome_tap_language': 'Touchez une langue pour continuer',
>>>>>>> 2019e05e0adb15fad78cfc28894a090db7bd8f25
  },
  'wo': {
    'login_title': 'Toppal',
    'login_subtitle': 'Tëŋal sa n° ak sa malloo',
    'phone_label': 'N° telefoñ',
    'phone_hint': '+221771234567',
    'password_label': 'Kenc',
    'login_button': 'Toppal',
    'no_account': 'Amul akaw ? ',
    'signup_text': 'Jokko',
    'register_title': 'Def akaw',
    'register_subtitle': 'Jokk KerDoctor bu ñu bëgg',
    'name_label': 'Tur bu nekk',
    'register_button': 'Jokko',
    'register_error': 'Doggu ci jokkoo — jàngal sa benn bu am solo',
    'login_error': 'Telefoñ wall kenc amul solo',
    'profile_title': 'Solo yii maa',
    'profile_subtitle': 'Moo tax sa akaw',
    'profile_phone': 'Telefoñ',
    'profile_role': 'Jëfandikukat',
    'profile_language': 'Liggéeyuwaay',
    'logout_button': 'Toppal',
    'profile_loading': 'Jëfandikoo solo...',
    'profile_error': 'Jàppaleek solo muy amul',
  },
  'pu': {
    'login_title': 'Saɗa',
    'login_subtitle': 'Naatin namba teleefon maa e leemse',
    'phone_label': 'Namba teleefon',
    'phone_hint': '+221771234567',
    'password_label': 'Leemse',
    'login_button': 'Saɗa',
    'no_account': 'Hay walli kontu ? ',
    'signup_text': 'Naat',
    'register_title': 'Naat kontu',
    'register_subtitle': 'Jokkude KerDoctor e kañum',
    'name_label': 'Innde ɗe am',
    'register_button': 'Naat',
    'register_error': 'Heɗɗaade e naatno — jokkude ɗe maɓɓe',
    'login_error': 'Teleefon wall leemse mawɗo',
    'profile_title': 'Konngu am',
    'profile_subtitle': 'Heddit e kontu maa',
    'profile_phone': 'Teleefon',
    'profile_role': 'Rolle',
    'profile_language': 'Laamu',
    'logout_button': 'Naamndu',
    'profile_loading': 'Konngol naatno...',
    'profile_error': 'Konngol konngu am faalaa',
  },
};

String tr(String language, String key) {
  return translations[language]?[key] ?? translations['fr']![key]!;
}

class KerDoctorApp extends StatelessWidget {
  const KerDoctorApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => UserProvider(),
      child: MaterialApp(
        title: 'KerDoctor',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: K.orange),
          useMaterial3: true,
          fontFamily: 'Roboto',
          scaffoldBackgroundColor: K.grayLight,
        ),
        home: const SplashScreen(),
      ),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    final provider = Provider.of<UserProvider>(context, listen: false);
    await provider.initializeFromStorage();

    if (!mounted) return;
    if (provider.isLoggedIn && provider.accessToken != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => HomeScreen(
            userName: provider.userName ?? 'Utilisateur',
            token: provider.accessToken!,
            language: 'fr',
          ),
        ),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const WelcomeScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(child: CircularProgressIndicator()),
    );
  }
}

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});
  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  String _selectedLanguage = 'fr';

  final List<Map<String, dynamic>> _languages = [
    {
      'icon': Icons.translate_rounded,
      'title': 'Français',
      'subtitle': 'French',
      'code': 'fr',
    },
    {
      'icon': Icons.language_rounded,
      'title': 'Wolof',
      'subtitle': 'Wolof',
      'code': 'wo',
    },
    {
      'icon': Icons.record_voice_over_rounded,
      'title': 'Pulaar',
      'subtitle': 'Fula',
      'code': 'pu',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: K.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 16),
                const Text(
                  'KerDoctor',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: K.navy,
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  height: 220,
                  decoration: BoxDecoration(
                    color: K.orangeLight,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.medical_services_rounded,
                      size: 100,
                      color: K.orange,
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                const Text(
                  'Welcome',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: K.navy,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Dalal ak jamm',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: K.orange,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Choose your language to get started with\nbetter healthcare.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15, color: K.gray, height: 1.5),
                ),
                const SizedBox(height: 32),
                ..._languages.map((lang) {
                  final code = lang['code'] as String;
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _langBtn(
                      context,
                      icon: lang['icon'] as IconData,
                      title: lang['title'] as String,
                      subtitle: lang['subtitle'] as String,
                      code: code,
                      selected: code == _selectedLanguage,
                    ),
                  );
                }),
                const SizedBox(height: 8),
                Text(
                  tr(_selectedLanguage, 'welcome_tap_language'),
                  style: const TextStyle(fontSize: 13, color: K.gray),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _langBtn(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required String code,
    required bool selected,
  }) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedLanguage = code;
        });
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => LoginScreen(language: code)),
        );
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: selected ? K.orange : K.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? K.orange : K.grayBorder,
            width: 1.5,
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: K.orange.withValues(alpha: 0.25),
                    blurRadius: 12,
                  ),
                ]
              : [],
        ),
        child: Row(
          children: [
            Icon(icon, color: selected ? K.white : K.gray, size: 26),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: selected ? K.white : K.navy,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: selected ? K.white.withValues(alpha: 0.8) : K.gray,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              color: selected ? K.white : K.gray,
            ),
          ],
        ),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final String userName;
  final String token;
  final String language;
  const HomeScreen({
    super.key,
    required this.userName,
    required this.token,
    required this.language,
  });
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: K.grayLight,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Row(
                children: [
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: K.orangeLight,
                      border: Border.all(color: K.orange, width: 2),
                    ),
                    child: const Icon(Icons.person_rounded, color: K.orange),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Welcome back,',
                          style: TextStyle(color: K.gray, fontSize: 13),
                        ),
                        Text(
                          userName,
                          style: TextStyle(
                            color: K.navy,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      Stack(
                        children: [
                          const Icon(
                            Icons.notifications_rounded,
                            color: K.navy,
                            size: 28,
                          ),
                          Positioned(
                            right: 0,
                            top: 0,
                            child: Container(
                              width: 8,
                              height: 8,
                              decoration: const BoxDecoration(
                                color: K.red,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(width: 14),
                      IconButton(
                        icon: const Icon(Icons.person_rounded, color: K.navy, size: 28),
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ProfileScreen(
                              token: token,
                              language: language,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: K.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 16,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      tr(language, 'home_start_consultation'),
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: K.navy,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 8),
                    RichText(
                      text: TextSpan(
                        text: tr(language, 'home_fee_description'),
                        style: const TextStyle(color: K.gray, fontSize: 14),
                        children: [
                          TextSpan(
                            text: tr(language, 'home_consultation_fee_amount'),
                            style: const TextStyle(
                              color: K.orange,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          TextSpan(text: tr(language, 'home_no_hidden_costs')),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: K.orangeLight,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.wallet_rounded, color: K.orange, size: 20),
                          const SizedBox(width: 10),
                          Text(
                            tr(language, 'home_consultation_fee_label'),
                            style: const TextStyle(color: K.orange, fontSize: 14),
                          ),
                          const Spacer(),
                          Text(
                            tr(language, 'home_consultation_fee_amount'),
                            style: const TextStyle(
                              color: K.navy,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton.icon(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                SymptomScreen(token: token, language: language),
                          ),
                        ),
                        icon: const Icon(Icons.medical_services_rounded),
                        label: Text(
                          tr(language, 'home_consult_button'),
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: K.orange,
                          foregroundColor: K.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: 0,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Text(
                tr(language, 'home_quick_actions'),
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: K.navy,
                ),
              ),
              const SizedBox(height: 14),
              Builder(builder: (context) {
                final actions = [
                  {
                    'icon': Icons.receipt_long_rounded,
                    'title': tr(language, 'quick_prescriptions'),
                    'subtitle': tr(language, 'quick_none'),
                    'color': K.orange,
                    'onTap': () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const RemindersScreen(),
                          ),
                        ),
                  },
                  {
                    'icon': Icons.alarm_rounded,
                    'title': tr(language, 'quick_medication_reminders'),
                    'subtitle': tr(language, 'quick_after_consultation'),
                    'color': K.yellow,
                    'onTap': () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const RemindersScreen(),
                          ),
                        ),
                  },
                  {
                    'icon': Icons.history_rounded,
                    'title': tr(language, 'quick_history'),
                    'subtitle': tr(language, 'quick_no_triage'),
                    'color': K.teal,
                    'onTap': () => ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(tr(language, 'quick_no_triage'))),
                        ),
                  },
                  {
                    'icon': Icons.support_agent_rounded,
                    'title': tr(language, 'quick_support'),
                    'subtitle': tr(language, 'quick_available'),
                    'color': K.gray,
                    'onTap': () => ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(tr(language, 'quick_available'))),
                        ),
                  },
                ];

                final crossAxisCount = MediaQuery.of(context).size.width > 560 ? 2 : 2;
                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.zero,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.22,
                  ),
                  itemCount: actions.length,
                  itemBuilder: (context, index) {
                    final action = actions[index];
                    return _qCard(
                      context,
                      action['icon'] as IconData,
                      action['title'] as String,
                      action['subtitle'] as String,
                      action['color'] as Color,
                      action['onTap'] as VoidCallback,
                    );
                  },
                );
              }),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: K.orange,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.lightbulb_rounded, color: K.white, size: 24),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            tr(language, 'health_tip_title'),
                            style: const TextStyle(
                              color: K.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            tr(language, 'health_tip_text'),
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: K.orange,
        unselectedItemColor: K.gray,
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(
            icon: const Icon(Icons.home_rounded),
            label: tr(language, 'nav_home'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.medical_services),
            label: tr(language, 'nav_consults'),
          ),
          BottomNavigationBarItem(
            icon: const Icon(Icons.person_rounded),
            label: tr(language, 'nav_profile'),
          ),
        ],
      ),
    );
  }

  Widget _qCard(
    BuildContext ctx,
    IconData icon,
    String title,
    String sub,
    Color color,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: K.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 10,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: K.navy,
                height: 1.3,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              sub,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 11, color: K.gray),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileScreen extends StatefulWidget {
  final String token;
  final String language;
  const ProfileScreen({super.key, required this.token, required this.language});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Map<String, dynamic>? _profile;
  bool _loading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final profile = await ApiService().getUserProfile(widget.token);
      if (mounted) {
        setState(() {
          _profile = profile;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString();
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
    }
  }

  Future<void> _logout() async {
    final provider = Provider.of<UserProvider>(context, listen: false);
    await provider.logout();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const WelcomeScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final language = widget.language;
    Widget content;

    if (_loading) {
      content = Center(child: Text(tr(language, 'profile_loading')));
    } else if (_error != null) {
      content = Center(child: Text('${tr(language, 'profile_error')}: $_error'));
    } else {
      content = _profile == null
          ? Center(child: Text(tr(language, 'profile_error')))
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tr(language, 'profile_subtitle'),
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: K.gray,
                  ),
                ),
                const SizedBox(height: 24),
                _profileRow(
                  tr(language, 'profile_phone'),
                  _profile?['phone'] ?? '-',
                ),
                const SizedBox(height: 14),
                _profileRow(
                  tr(language, 'profile_role'),
                  _profile?['role'] ?? '-',
                ),
                const SizedBox(height: 14),
                _profileRow(
                  tr(language, 'profile_language'),
                  _profile?['language'] ?? '-',
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton(
                    onPressed: _logout,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: K.red,
                      foregroundColor: K.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(
                      tr(language, 'logout_button'),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            );
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: K.white,
        elevation: 0,
        title: Text(
          tr(language, 'profile_title'),
          style: const TextStyle(color: K.navy),
        ),
        iconTheme: const IconThemeData(color: K.navy),
      ),
      backgroundColor: K.grayLight,
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: content is Map<String, dynamic>
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tr(language, 'profile_subtitle'),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: K.gray,
                    ),
                  ),
                  const SizedBox(height: 24),
                  _profileRow(
                    tr(language, 'profile_phone'),
                    _profile?['phone'] ?? '-',
                  ),
                  const SizedBox(height: 14),
                  _profileRow(
                    tr(language, 'profile_role'),
                    _profile?['role'] ?? '-',
                  ),
                  const SizedBox(height: 14),
                  _profileRow(
                    tr(language, 'profile_language'),
                    _profile?['language'] ?? '-',
                  ),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: _logout,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: K.red,
                        foregroundColor: K.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(
                        tr(language, 'logout_button'),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              )
            : Center(child: content),
      ),
    );
  }

  Widget _profileRow(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: K.gray, fontSize: 13)),
        const SizedBox(height: 6),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          decoration: BoxDecoration(
            color: K.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10),
            ],
          ),
          child: Text(
            value,
            style: const TextStyle(color: K.navy, fontSize: 15, fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}

class SymptomScreen extends StatefulWidget {
  final String token;
  final String language;
  const SymptomScreen({super.key, required this.token, required this.language});
  @override
  State<SymptomScreen> createState() => _SymptomScreenState();
}

class _SymptomScreenState extends State<SymptomScreen>
    with SingleTickerProviderStateMixin {
  bool _recording = false;
  bool _hasRecording = false;
  bool _analyzing = false;
  String? _audioFilePath;
  String? _analysisError;
  final AudioRecorder _recorder = AudioRecorder();
  late AnimationController _ctrl;
  late Animation<double> _pulse;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    )..repeat(reverse: true);
    _pulse = Tween<double>(
      begin: 1.0,
      end: 1.15,
    ).animate(CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _recorder.dispose();
    super.dispose();
  }

  Future<void> _startRecording() async {
    if (!await _recorder.hasPermission()) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(tr(widget.language, 'symptom_no_micro_permission'))),
        );
      }
      return;
    }

    const config = RecordConfig(encoder: AudioEncoder.wav, numChannels: 1);
    final recordingPath = kIsWeb
        ? 'kerdoctor_${DateTime.now().millisecondsSinceEpoch}.wav'
        : '${(await getTemporaryDirectory()).path}/kerdoctor_${DateTime.now().millisecondsSinceEpoch}.wav';

    await _recorder.start(config, path: recordingPath);

    setState(() {
      _audioFilePath = kIsWeb ? null : recordingPath;
      _recording = true;
      _hasRecording = false;
      _analysisError = null;
    });
  }

  Future<void> _stopRecording() async {
    if (!_recording) return;

    final outputPath = await _recorder.stop();
    if (kIsWeb) {
      _audioFilePath = outputPath;
    }

    setState(() {
      _recording = false;
      _hasRecording = true;
      _analysisError = null;
    });
  }

  Future<void> _clearRecording() async {
    if (_recording) {
      await _stopRecording();
    }

    if (_audioFilePath != null) {
      if (kIsWeb) {
        revokeBlobUrl(_audioFilePath!);
      } else {
        final file = File(_audioFilePath!);
        if (await file.exists()) {
          await file.delete();
        }
      }
    }

    setState(() {
      _audioFilePath = null;
      _hasRecording = false;
      _analysisError = null;
    });
  }

  Future<void> _analyzeRecording() async {
    if (_audioFilePath == null) return;
    setState(() {
      _analyzing = true;
    });

    try {
      Uint8List? audioBytes;
      if (kIsWeb && _audioFilePath != null) {
        audioBytes = await loadBlobUrlBytes(_audioFilePath!);
      }

      final provider = Provider.of<UserProvider>(context, listen: false);
      String currentToken = widget.token;
      Map<String, dynamic> result;

      try {
        result = await ApiService().submitTriageAudio(
          filePath: kIsWeb ? null : _audioFilePath,
          audioBytes: audioBytes,
          language: widget.language,
          token: currentToken,
        );
      } catch (e) {
        final errorMessage = e.toString();
        if (errorMessage.contains('Token invalide') ||
            errorMessage.contains('Token expir') ||
            errorMessage.contains('401')) {
          final refreshed = await provider.refreshAccessToken();
          if (refreshed && provider.accessToken != null) {
            currentToken = provider.accessToken!;
            result = await ApiService().submitTriageAudio(
              filePath: kIsWeb ? null : _audioFilePath,
              audioBytes: audioBytes,
              language: widget.language,
              token: currentToken,
            );
          } else {
            throw Exception('Session expirée, reconnectez-vous.');
          }
        } else {
          rethrow;
        }
      }

      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => TriageScreen(
            triageResult: result,
            token: currentToken,
            language: widget.language,
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _analysisError = e.toString().replaceFirst('Exception: ', '');
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Analyse impossible : ${_analysisError ?? 'Erreur inconnue'}',
          ),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _analyzing = false;
        });
      }
    }
  }

  Future<void> _playRecording() async {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(tr(widget.language, 'symptom_playback_not_implemented'))));
  }

  String get _recordingStatusText {
    if (_recording) return 'Recording...';
    if (_hasRecording) return 'Enregistrement terminé';
    return 'Prêt à enregistrer';
  }

  String get _recordingStatusSubtitle {
    if (_recording) {
      return 'Parlez maintenant, puis touchez à nouveau pour arrêter.';
    }
    if (_hasRecording) {
      return 'Votre message est prêt à l’analyse.';
    }
    return 'Appuyez sur le micro et décrivez vos symptômes en Wolof, Pulaar, Français ou Anglais.';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: K.grayLight,
      appBar: AppBar(
        backgroundColor: K.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: K.navy),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Symptom Check',
          style: TextStyle(
            color: K.navy,
            fontWeight: FontWeight.bold,
            fontSize: 17,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              tr(widget.language, 'symptom_check_title'),
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: K.navy,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              tr(widget.language, 'symptom_check_description'),
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 14, color: K.gray, height: 1.6),
            ),
            const SizedBox(height: 40),
            if (_recording)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(11, (i) {
                  final h = [
                    16.0,
                    28.0,
                    40.0,
                    32.0,
                    48.0,
                    36.0,
                    48.0,
                    32.0,
                    40.0,
                    28.0,
                    16.0,
                  ];
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 2.5),
                    width: 4,
                    height: h[i],
                    decoration: BoxDecoration(
                      color: K.orange,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  );
                }),
              )
            else
              const SizedBox(height: 48),
            const SizedBox(height: 28),
            GestureDetector(
              onTap: () async {
                if (!_recording) {
                  await _startRecording();
                } else {
                  await _stopRecording();
                }
              },
              child: AnimatedBuilder(
                animation: _pulse,
                builder: (_, child) => Transform.scale(
                  scale: _recording ? _pulse.value : 1.0,
                  child: child,
                ),
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: K.orange,
                    boxShadow: [
                      BoxShadow(
                        color: K.orange.withValues(alpha: 0.35),
                        blurRadius: 30,
                        spreadRadius: 8,
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          _recording ? Icons.stop_rounded : Icons.mic_rounded,
                          color: K.white,
                          size: 44,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          _recording
                              ? tr(
                                  widget.language,
                                  'symptom_record_button_stop',
                                )
                              : tr(
                                  widget.language,
                                  'symptom_record_button_tap_to_speak',
                                ),
                          textAlign: TextAlign.center,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: K.white,
                            fontSize: 13,
                            height: 1.15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: _recording
                    ? K.orangeLight
                    : (_hasRecording ? K.greenBg : K.white),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: _recording ? K.orange : (_hasRecording ? K.green : K.grayBorder),
                ),
              ),
              child: Column(
                children: [
                  Text(
                    _recordingStatusText,
                    style: TextStyle(
                      color: _recording ? K.orange : (_hasRecording ? K.green : K.gray),
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _recordingStatusSubtitle,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 14, color: K.gray, height: 1.4),
                  ),
                ],
              ),
            ),
            if (_analysisError != null) ...[
              const SizedBox(height: 12),
              Text(
                _analysisError!,
                textAlign: TextAlign.center,
                style: const TextStyle(color: K.red, fontSize: 13),
              ),
            ],
            if (!kIsWeb && _audioFilePath != null) ...[
              const SizedBox(height: 12),
              Text(
                'Fichier enregistré: ${_audioFilePath!.split('/').last}',
                style: const TextStyle(color: K.gray, fontSize: 12),
              ),
            ],
            const SizedBox(height: 32),
            if (_hasRecording || _recording)
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 16,
                runSpacing: 12,
                children: [
                  _ctrlBtn(Icons.stop_rounded, tr(widget.language, 'symptom_record_button_stop'), () async {
                    await _stopRecording();
                  }),
                  _ctrlBtn(
                    Icons.play_arrow_rounded,
                    tr(widget.language, 'symptom_playback'),
                    _playRecording,
                  ),
                  _ctrlBtn(Icons.delete_rounded, tr(widget.language, 'symptom_clear'), _clearRecording),
                ],
              ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: (!_hasRecording || _analyzing)
                    ? null
                    : _analyzeRecording,
                style: ElevatedButton.styleFrom(
                  backgroundColor: K.orange,
                  foregroundColor: K.white,
                  disabledBackgroundColor: K.grayBorder,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 0,
                ),
                child: _analyzing
                    ? const CircularProgressIndicator(color: K.white)
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            tr(widget.language, 'symptom_analyze'),
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Icon(Icons.arrow_forward_rounded),
                        ],
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _ctrlBtn(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: K.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: K.grayBorder),
        ),
        child: Column(
          children: [
            Icon(icon, size: 22, color: K.navy),
            const SizedBox(height: 4),
            Text(label, style: const TextStyle(fontSize: 12, color: K.gray)),
          ],
        ),
      ),
    );
  }
}

class TriageScreen extends StatelessWidget {
  final Map<String, dynamic>? triageResult;
  final String token;
  final String language;
  const TriageScreen({
    super.key,
    this.triageResult,
    required this.token,
    required this.language,
  });
  @override
  Widget build(BuildContext context) {
    if (triageResult == null) {
      return Scaffold(
        backgroundColor: K.grayLight,
        appBar: AppBar(
          backgroundColor: K.white,
          elevation: 0.5,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: K.navy),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text(
            'Triage Result',
            style: TextStyle(
              color: K.navy,
              fontWeight: FontWeight.bold,
              fontSize: 17,
            ),
          ),
          centerTitle: true,
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    final urgency = triageResult!['urgency_level'] as int;
    final summary = triageResult!['summary'] as String;
    final advice = triageResult!['advice'] as String;
    final transcript = triageResult!['transcript'] as String;
    final isDemo = triageResult!['is_demo'] == true;

    Color urgencyColor;
    String urgencyText;
    String recommendation;
    if (urgency == 1) {
      urgencyColor = K.red;
      urgencyText = 'Critical';
      recommendation = 'Emergency Care Required';
    } else if (urgency == 2) {
      urgencyColor = K.yellow;
      urgencyText = 'Moderate';
      recommendation = 'Consult Doctor within 24-48 hours';
    } else {
      urgencyColor = K.green;
      urgencyText = 'Low';
      recommendation = 'Self-care sufficient';
    }

    return Scaffold(
      backgroundColor: K.grayLight,
      appBar: AppBar(
        backgroundColor: K.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: K.navy),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Triage Result',
          style: TextStyle(
            color: K.navy,
            fontWeight: FontWeight.bold,
            fontSize: 17,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isDemo) ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: K.yellowBg,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: K.yellow.withValues(alpha: 0.25)),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.info_rounded, color: K.yellow, size: 20),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Mode démo: résultat local affiché car le triage IA réel est indisponible.',
                        style: TextStyle(
                          color: K.navy,
                          fontSize: 13,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
            ],
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: urgencyColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: urgencyColor.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.warning_rounded,
                      color: urgencyColor,
                      size: 32,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Urgency: $urgencyText',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: K.navy,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    advice,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: K.gray, fontSize: 14, height: 1.5),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            Container(
              width: double.infinity,
              height: 80,
              decoration: BoxDecoration(
                color: urgencyColor,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.medical_services_rounded,
                    color: K.white,
                    size: 22,
                  ),
                  SizedBox(width: 10),
                  Text(
                    recommendation,
                    style: TextStyle(
                      color: K.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Symptom Summary',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: K.navy,
                  ),
                ),
                Text(
                  'Edit',
                  style: const TextStyle(
                    fontSize: 14,
                    color: K.orange,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: K.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Text(transcript, style: TextStyle(color: K.gray)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Next Steps',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: K.navy,
              ),
            ),
            const SizedBox(height: 12),
            _step(1, summary),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Consultation Fee',
                  style: TextStyle(color: K.gray, fontSize: 14),
                ),
                const Text(
                  '2,500 CFA',
                  style: TextStyle(
                    color: K.navy,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CheckoutScreen(
                      token: token,
                      language: language,
                      urgencyLevel: urgency,
                    ),
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: K.orange,
                  foregroundColor: K.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 0,
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Proceed to Payment',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward_rounded),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _step(int n, String t) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
    decoration: BoxDecoration(
      color: K.white,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: K.grayBorder),
    ),
    child: Row(
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            color: K.orangeLight,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              '$n',
              style: const TextStyle(
                color: K.orange,
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Text(t, style: const TextStyle(color: K.navy, fontSize: 14)),
        ),
        const Icon(Icons.chevron_right_rounded, color: K.gray),
      ],
    ),
  );
}

class CheckoutScreen extends StatefulWidget {
  final String token;
  final String language;
  final int urgencyLevel;
  const CheckoutScreen({
    super.key,
    required this.token,
    required this.language,
    required this.urgencyLevel,
  });
  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  int _sel = -1;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: K.grayLight,
      appBar: AppBar(
        backgroundColor: K.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: K.navy),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Checkout',
          style: TextStyle(
            color: K.navy,
            fontWeight: FontWeight.bold,
            fontSize: 17,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 20),
            const Text(
              'TOTAL AMOUNT',
              style: TextStyle(
                color: K.gray,
                fontSize: 13,
                letterSpacing: 1.2,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              '2 500 FCFA',
              style: TextStyle(
                color: K.orange,
                fontSize: 38,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.medical_services_rounded, color: K.gray, size: 16),
                SizedBox(width: 6),
                Text(
                  'Consultation Fee',
                  style: TextStyle(color: K.gray, fontSize: 14),
                ),
              ],
            ),
            const SizedBox(height: 28),
            const Text(
              'Select your mobile money provider to securely\ncomplete your payment.',
              textAlign: TextAlign.center,
              style: TextStyle(color: K.gray, fontSize: 14, height: 1.6),
            ),
            const SizedBox(height: 24),
            _pay(
              0,
              Icons.waves_rounded,
              const Color(0xFF00A3E0),
              'Wave',
              'Pay with 1% fees',
            ),
            const SizedBox(height: 14),
            _pay(
              1,
              Icons.currency_exchange_rounded,
              const Color(0xFFFF6600),
              'Orange Money',
              'Standard rates apply',
            ),
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.lock_rounded, color: K.gray, size: 16),
                SizedBox(width: 6),
                Text(
                  'Payments are secure and encrypted',
                  style: TextStyle(color: K.gray, fontSize: 13),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                onPressed: _sel >= 0
                    ? () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => FindDoctorScreen(
                            token: widget.token,
                            language: widget.language,
                            urgencyLevel: widget.urgencyLevel,
                          ),
                        ),
                      )
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: K.orange,
                  foregroundColor: K.white,
                  disabledBackgroundColor: K.grayBorder,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 0,
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Pay 2 500 FCFA',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward_rounded),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget _pay(int idx, IconData icon, Color color, String title, String sub) {
    final sel = _sel == idx;
    return GestureDetector(
      onTap: () => setState(() => _sel = idx),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        decoration: BoxDecoration(
          color: K.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: sel ? K.orange : K.grayBorder,
            width: sel ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: K.white, size: 26),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: K.navy,
                    ),
                  ),
                  Text(
                    sub,
                    style: const TextStyle(color: K.gray, fontSize: 13),
                  ),
                ],
              ),
            ),
            if (sel) Icon(Icons.check_circle, color: K.orange),
          ],
        ),
      ),
    );
  }
}

class FindDoctorScreen extends StatefulWidget {
  final String token;
  final String language;
  final int urgencyLevel;
  const FindDoctorScreen({
    super.key,
    required this.token,
    required this.language,
    required this.urgencyLevel,
  });

  @override
  State<FindDoctorScreen> createState() => _FindDoctorScreenState();
}

class _FindDoctorScreenState extends State<FindDoctorScreen> {
  late final Future<List<Map<String, dynamic>>> _matchedDoctors;

  @override
  void initState() {
    super.initState();
    _matchedDoctors = ApiService().findAvailableDoctors(
      token: widget.token,
      language: widget.language,
      urgencyLevel: widget.urgencyLevel,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: K.grayLight,
      appBar: AppBar(
        backgroundColor: K.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: K.navy),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Finding a Doctor',
          style: TextStyle(
            color: K.navy,
            fontWeight: FontWeight.bold,
            fontSize: 17,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 180,
                height: 180,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: K.orangeLight,
                  border: Border.all(
                    color: K.orange.withValues(alpha: 0.2),
                    width: 16,
                  ),
                ),
                child: Container(
                  margin: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [K.orange, K.orangeDark],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: const Icon(
                    Icons.monitor_heart_rounded,
                    color: K.white,
                    size: 56,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Center(
              child: Text(
                'Finding the best doctor for you...',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: K.navy,
                ),
              ),
            ),
            const SizedBox(height: 8),
            const Center(
              child: Text(
                'Please wait while we match you with a specialist\nwho speaks your language (Wolof, French).',
                textAlign: TextAlign.center,
                style: TextStyle(color: K.gray, fontSize: 13, height: 1.5),
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: K.grayLight,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: K.grayBorder),
                ),
                child: const Text(
                  'Cancel Request',
                  style: TextStyle(
                    color: K.gray,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 28),
            FutureBuilder<List<Map<String, dynamic>>>(
              future: _matchedDoctors,
              builder: (context, snapshot) {
                final doctors = snapshot.data ?? [];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Matched Doctors',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: K.navy,
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: K.greenBg,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '${doctors.length} Available Now',
                            style: const TextStyle(
                              color: K.green,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    if (snapshot.connectionState == ConnectionState.waiting)
                      const Center(child: CircularProgressIndicator())
                    else if (snapshot.hasError)
                      _emptyDoctors(
                        'Matching indisponible',
                        snapshot.error.toString().replaceFirst('Exception: ', ''),
                      )
                    else if (doctors.isEmpty)
                      _emptyDoctors(
                        'Aucun medecin disponible',
                        'Aucun profil medecin disponible pour cette langue pour le moment.',
                      )
                    else
                      ...doctors.map((doctor) {
                        final languages = (doctor['languages'] as List<dynamic>? ?? [])
                            .map((item) => item.toString())
                            .join(', ');
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _doc(
                            context,
                            doctor['full_name']?.toString() ?? 'Medecin',
                            doctor['specialty']?.toString() ?? 'Generaliste',
                            doctor['match_reason']?.toString() ?? 'Disponible',
                            languages.isEmpty ? widget.language : languages,
                          ),
                        );
                      }),
                  ],
                );
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: K.orange,
        unselectedItemColor: K.gray,
        currentIndex: 1,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search_rounded),
            label: 'Find Doc',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today_rounded),
            label: 'Visits',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_rounded),
            label: 'Chat',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _emptyDoctors(String title, String message) => Container(
    width: double.infinity,
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: K.white,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: K.grayBorder),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: K.navy,
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          message,
          style: const TextStyle(color: K.gray, fontSize: 13, height: 1.4),
        ),
      ],
    ),
  );

  Widget _doc(
    BuildContext ctx,
    String name,
    String spec,
    String reason,
    String langs,
  ) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: K.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10),
      ],
    ),
    child: Column(
      children: [
        Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: K.orangeLight,
                border: Border.all(color: K.orange, width: 1.5),
              ),
              child: const Icon(
                Icons.person_rounded,
                color: K.orange,
                size: 28,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: K.navy,
                    ),
                  ),
                  Text(
                    spec,
                    style: const TextStyle(color: K.orange, fontSize: 13),
                  ),
                  Row(
                    children: [
                      const Icon(
                        Icons.translate_rounded,
                        size: 13,
                        color: K.gray,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        langs,
                        style: const TextStyle(color: K.gray, fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
              decoration: BoxDecoration(
                color: K.greenBg,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                reason,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: K.green,
                  fontSize: 11,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        SizedBox(
          width: double.infinity,
          height: 46,
          child: ElevatedButton.icon(
            onPressed: () => Navigator.push(
              ctx,
              MaterialPageRoute(
                builder: (_) => VideoCallScreen(doctorName: name),
              ),
            ),
            icon: const Icon(Icons.videocam_rounded, size: 20),
            label: const Text(
              'Connect Now',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: K.orange,
              foregroundColor: K.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
          ),
        ),
      ],
    ),
  );
}

class VideoCallScreen extends StatelessWidget {
  final String doctorName;
  const VideoCallScreen({super.key, required this.doctorName});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: double.infinity,
            color: const Color(0xFFE8F4F0),
            child: const Center(
              child: Icon(
                Icons.person_rounded,
                size: 180,
                color: Color(0xFFB0C4D8),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.9),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.arrow_back,
                        color: K.navy,
                        size: 20,
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      Text(
                        doctorName,
                        style: const TextStyle(
                          color: K.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          shadows: [
                            Shadow(color: Colors.black45, blurRadius: 8),
                          ],
                        ),
                      ),
                      const Row(
                        children: [
                          Icon(Icons.circle, color: K.green, size: 10),
                          SizedBox(width: 4),
                          Text(
                            '05:23',
                            style: TextStyle(
                              color: K.white,
                              fontSize: 13,
                              shadows: [
                                Shadow(color: Colors.black45, blurRadius: 8),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.9),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.chat_rounded,
                      color: K.navy,
                      size: 20,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 100,
            right: 16,
            child: Container(
              width: 100,
              height: 130,
              decoration: BoxDecoration(
                color: const Color(0xFF2A5F7A),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: K.white, width: 2),
              ),
              child: Stack(
                children: [
                  const Center(
                    child: Icon(
                      Icons.person_rounded,
                      size: 60,
                      color: Colors.white54,
                    ),
                  ),
                  Positioned(
                    bottom: 6,
                    right: 6,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.black45,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Icon(
                        Icons.camera_alt_rounded,
                        color: K.white,
                        size: 14,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.only(
                top: 20,
                bottom: 32,
                left: 24,
                right: 24,
              ),
              decoration: const BoxDecoration(
                color: K.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Column(
                children: [
                  Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: K.grayBorder,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _cb(
                        Icons.mic_off_rounded,
                        'Mute',
                        K.grayLight,
                        K.navy,
                        () {},
                      ),
                      _cb(
                        Icons.call_end_rounded,
                        'End',
                        K.red,
                        K.white,
                        () => Navigator.pop(context),
                      ),
                      _cb(
                        Icons.videocam_rounded,
                        'Camera',
                        K.grayLight,
                        K.navy,
                        () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      TextButton.icon(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.volume_up_rounded,
                          color: K.orange,
                          size: 18,
                        ),
                        label: const Text(
                          'Speaker',
                          style: TextStyle(
                            color: K.orange,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      TextButton.icon(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.more_horiz_rounded,
                          color: K.gray,
                          size: 18,
                        ),
                        label: const Text(
                          'More',
                          style: TextStyle(color: K.gray),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _cb(
    IconData icon,
    String label,
    Color bg,
    Color ic,
    VoidCallback onTap,
  ) => GestureDetector(
    onTap: onTap,
    child: Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(shape: BoxShape.circle, color: bg),
          child: Icon(icon, color: ic, size: 26),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 13,
            color: label == 'End' ? K.red : K.gray,
            fontWeight: label == 'End' ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    ),
  );
}

class RemindersScreen extends StatefulWidget {
  const RemindersScreen({super.key});
  @override
  State<RemindersScreen> createState() => _RemindersScreenState();
}

class _RemindersScreenState extends State<RemindersScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: K.grayLight,
      appBar: AppBar(
        backgroundColor: K.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: K.navy),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Rappels',
          style: TextStyle(
            color: K.navy,
            fontWeight: FontWeight.bold,
            fontSize: 17,
          ),
        ),
        centerTitle: true,
        actions: [
          TextButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.add, color: K.orange, size: 18),
            label: const Text(
              'Ajouter',
              style: TextStyle(color: K.orange, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: K.orange,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Suivi traitement', style: TextStyle(color: Colors.white70, fontSize: 13)),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.medication_rounded,
                          color: K.white,
                          size: 22,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    '0 actif',
                    style: TextStyle(
                      color: K.white,
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text('Les rappels apparaîtront après une ordonnance.', style: TextStyle(color: Colors.white70, fontSize: 13)),
                  const SizedBox(height: 14),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: 0,
                      backgroundColor: Colors.white.withValues(alpha: 0.25),
                      valueColor: const AlwaysStoppedAnimation<Color>(K.white),
                      minHeight: 10,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: K.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: K.grayBorder),
              ),
              child: const Column(
                children: [
                  Icon(Icons.receipt_long_rounded, color: K.orange, size: 42),
                  SizedBox(height: 12),
                  Text(
                    'Aucune ordonnance pour le moment',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: K.navy,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Après une consultation, tes médicaments et rappels apparaîtront ici.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: K.gray, fontSize: 13, height: 1.5),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: K.orange,
        unselectedItemColor: K.gray,
        currentIndex: 1,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: ''),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications_rounded),
            label: '',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: ''),
          BottomNavigationBarItem(
            icon: Icon(Icons.help_outline_rounded),
            label: '',
          ),
        ],
      ),
    );
  }
}

class LoginScreen extends StatefulWidget {
  final String language;
  const LoginScreen({super.key, required this.language});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _phoneCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  bool _loading = false;
  String? _error;

  Future<void> _login() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    final provider = Provider.of<UserProvider>(context, listen: false);
    try {
      final ok = await provider.login(
        phone: _phoneCtrl.text.trim(),
        password: _passCtrl.text.trim(),
      );
      if (!ok) {
        throw Exception(provider.error ?? tr(widget.language, 'login_error'));
      }

      final languageCode = widget.language;
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => HomeScreen(
            userName: provider.userName ?? 'Utilisateur',
            token: provider.accessToken!,
            language: languageCode,
          ),
        ),
      );
    } catch (e) {
      final msg = e.toString().replaceFirst('Exception: ', '');
      if (mounted) {
        setState(() {
          _error = msg.isNotEmpty ? msg : tr(widget.language, 'login_error');
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: K.white,
      appBar: AppBar(
        backgroundColor: K.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: K.navy),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Text(
              tr(widget.language, 'login_title'),
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: K.navy,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              tr(widget.language, 'login_subtitle'),
              style: const TextStyle(color: K.gray, fontSize: 14),
            ),
            const SizedBox(height: 32),
            // Champ téléphone
            TextField(
              controller: _phoneCtrl,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: tr(widget.language, 'phone_label'),
                hintText: tr(widget.language, 'phone_hint'),
                prefixIcon: const Icon(Icons.phone_rounded, color: K.orange),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: K.orange, width: 2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Champ mot de passe
            TextField(
              controller: _passCtrl,
              obscureText: true,
              decoration: InputDecoration(
                labelText: tr(widget.language, 'password_label'),
                prefixIcon: const Icon(Icons.lock_rounded, color: K.orange),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: K.orange, width: 2),
                ),
              ),
            ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(_error!, style: const TextStyle(color: K.red, fontSize: 13)),
            ],
            const SizedBox(height: 24),
            // Bouton connexion
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _loading ? null : _login,
                style: ElevatedButton.styleFrom(
                  backgroundColor: K.orange,
                  foregroundColor: K.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 0,
                ),
                child: _loading
                    ? const CircularProgressIndicator(color: K.white)
                    : Text(
                        tr(widget.language, 'login_button'),
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 16),
            // Lien vers register
            Center(
              child: GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => RegisterScreen(language: widget.language),
                  ),
                ),
                child: RichText(
                  text: TextSpan(
                    text: tr(widget.language, 'no_account'),
                    style: const TextStyle(color: K.gray, fontSize: 14),
                    children: [
                      TextSpan(
                        text: tr(widget.language, 'signup_text'),
                        style: const TextStyle(
                          color: K.orange,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RegisterScreen extends StatefulWidget {
  final String language;
  const RegisterScreen({super.key, required this.language});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _specialtyCtrl = TextEditingController();
  final _cnomCtrl = TextEditingController();
  String _role = 'patient';
  final Set<String> _doctorLanguages = {'fr'};
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _passCtrl.dispose();
    _specialtyCtrl.dispose();
    _cnomCtrl.dispose();
    super.dispose();
  }

  Future<void> _register() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    final provider = Provider.of<UserProvider>(context, listen: false);
    try {
      final languageCode = widget.language;
      final ok = await provider.register(
        phone: _phoneCtrl.text.trim(),
        password: _passCtrl.text.trim(),
        fullName: _nameCtrl.text.trim(),
        language: languageCode,
        role: _role,
        specialty: _role == 'doctor' ? _specialtyCtrl.text.trim() : null,
        cnomNumber: _role == 'doctor' ? _cnomCtrl.text.trim() : null,
        languages: _role == 'doctor' ? _doctorLanguages.toList() : null,
      );
      if (!ok) {
        throw Exception(
          provider.error ?? tr(widget.language, 'register_error'),
        );
      }

      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => HomeScreen(
            userName: provider.userName ?? 'Utilisateur',
            token: provider.accessToken!,
            language: languageCode,
          ),
        ),
      );
    } catch (e) {
      final msg = e.toString().replaceFirst('Exception: ', '');
      if (mounted) {
        setState(() {
          _error = msg.isNotEmpty ? msg : tr(widget.language, 'register_error');
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: K.white,
      appBar: AppBar(
        backgroundColor: K.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: K.navy),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Text(
              tr(widget.language, 'register_title'),
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: K.navy,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              tr(widget.language, 'register_subtitle'),
              style: const TextStyle(color: K.gray, fontSize: 14),
            ),
            const SizedBox(height: 32),
            Row(
              children: [
                Expanded(
                  child: _roleChoice(
                    'patient',
                    Icons.person_rounded,
                    'Patient',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _roleChoice(
                    'doctor',
                    Icons.medical_services_rounded,
                    'Medecin',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _nameCtrl,
              decoration: InputDecoration(
                labelText: tr(widget.language, 'name_label'),
                prefixIcon: const Icon(Icons.person_rounded, color: K.orange),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: K.orange, width: 2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _phoneCtrl,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: tr(widget.language, 'phone_label'),
                hintText: tr(widget.language, 'phone_hint'),
                prefixIcon: const Icon(Icons.phone_rounded, color: K.orange),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: K.orange, width: 2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _passCtrl,
              obscureText: true,
              decoration: InputDecoration(
                labelText: tr(widget.language, 'password_label'),
                prefixIcon: const Icon(Icons.lock_rounded, color: K.orange),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: K.orange, width: 2),
                ),
              ),
            ),
            if (_role == 'doctor') ...[
              const SizedBox(height: 16),
              TextField(
                controller: _specialtyCtrl,
                decoration: InputDecoration(
                  labelText: 'Specialite',
                  prefixIcon: const Icon(
                    Icons.local_hospital_rounded,
                    color: K.orange,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: K.orange, width: 2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _cnomCtrl,
                decoration: InputDecoration(
                  labelText: 'Numero CNOM',
                  prefixIcon: const Icon(
                    Icons.badge_rounded,
                    color: K.orange,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: K.orange, width: 2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _languageChip('fr', 'Francais'),
                  _languageChip('wo', 'Wolof'),
                  _languageChip('pu', 'Pulaar'),
                  _languageChip('en', 'Anglais'),
                ],
              ),
            ],
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(_error!, style: const TextStyle(color: K.red, fontSize: 13)),
            ],
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _loading ? null : _register,
                style: ElevatedButton.styleFrom(
                  backgroundColor: K.orange,
                  foregroundColor: K.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 0,
                ),
                child: _loading
                    ? const CircularProgressIndicator(color: K.white)
                    : Text(
                        tr(widget.language, 'register_button'),
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _roleChoice(String value, IconData icon, String label) {
    final selected = _role == value;
    return GestureDetector(
      onTap: () => setState(() => _role = value),
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          color: selected ? K.orangeLight : K.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: selected ? K.orange : K.grayBorder),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: selected ? K.orange : K.gray, size: 20),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                color: selected ? K.orange : K.gray,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _languageChip(String code, String label) {
    final selected = _doctorLanguages.contains(code);
    return FilterChip(
      selected: selected,
      label: Text(label),
      onSelected: (value) {
        setState(() {
          if (value) {
            _doctorLanguages.add(code);
          } else if (_doctorLanguages.length > 1) {
            _doctorLanguages.remove(code);
          }
        });
      },
      selectedColor: K.orangeLight,
      checkmarkColor: K.orange,
      labelStyle: TextStyle(
        color: selected ? K.orange : K.gray,
        fontWeight: FontWeight.w600,
      ),
      side: BorderSide(color: selected ? K.orange : K.grayBorder),
    );
  }
}

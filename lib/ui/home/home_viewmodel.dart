import 'package:flutter/foundation.dart';

class HomeViewModel extends ChangeNotifier {
  // États
  int _currentCarouselIndex = 0;
  int _currentBottomIndex = 0;
  String _selectedActuCategory = 'TOUT';
  bool _loading = false;
  String? _error;

  // Getters
  int get currentCarouselIndex => _currentCarouselIndex;
  int get currentBottomIndex => _currentBottomIndex;
  String get selectedActuCategory => _selectedActuCategory;
  bool get loading => _loading;
  String? get error => _error;

  // Data
  final List<Map<String, String>> slides = [
    {
      'title':
          'Salon International de\nl\'Intelligence Artificielle, de la\nDéfense et de l\'Espace',
      'subtitle': 'PARC DES\nEXPOSITIONS 2026',
      'image': 'assets/images/onb1.png',
    },
    {
      'title': 'Découvrez les innovations\nde demain',
      'subtitle': 'REJOIGNEZ-NOUS',
      'image': 'assets/images/onb2.png',
    },
  ];

  final List<Map<String, String>> exposants = [
    {'name': 'Michel TOGNINI', 'image': 'assets/images/onb1.png'},
    {'name': 'Dusseau', 'image': 'assets/images/onb2.png'},
    {'name': 'Moussa Traoré', 'image': 'assets/images/onb3.png'},
    {'name': 'Ousmane Dia', 'image': 'assets/images/onb1.png'},
  ];

  final List<String> actuCategories = [
    'TOUT',
    'IA et Défence',
    'IA et Spatial',
    'IA et Cyber',
  ];

  final List<Map<String, dynamic>> posts = [
    {
      'author': 'David Morel',
      'location': 'Grenoble',
      'verified': true,
      'image': 'assets/images/onb1.png',
      'likes': '5,2k',
      'comments': '140',
    },
    {
      'author': 'Jessica Smith',
      'location': 'Los Angeles',
      'verified': false,
      'image': 'assets/images/onb2.png',
      'likes': '3,8k',
      'comments': '89',
    },
  ];

  // Actions
  void setCarouselIndex(int index) {
    _currentCarouselIndex = index;
    notifyListeners();
  }

  void setBottomNavIndex(int index) {
    _currentBottomIndex = index;
    notifyListeners();
  }

  void setActuCategory(String category) {
    _selectedActuCategory = category;
    notifyListeners();
  }

  void onMenuPressed() {
    // TODO: Implémenter l'ouverture du menu
    debugPrint('Menu pressed');
  }

  void onVoirPlusPressed(int slideIndex) {
    // TODO: Implémenter la navigation vers le détail
    debugPrint('Voir plus pressed for slide $slideIndex');
  }

  void onExposantPressed(String exposantName) {
    // TODO: Implémenter la navigation vers le profil exposant
    debugPrint('Exposant pressed: $exposantName');
  }

  void onPostLikePressed(String author) {
    // TODO: Implémenter le like
    debugPrint('Like pressed for $author');
  }

  void onPostCommentPressed(String author) {
    // TODO: Implémenter les commentaires
    debugPrint('Comment pressed for $author');
  }

  void onPostSharePressed(String author) {
    // TODO: Implémenter le partage
    debugPrint('Share pressed for $author');
  }

  void onPostBookmarkPressed(String author) {
    // TODO: Implémenter le bookmark
    debugPrint('Bookmark pressed for $author');
  }

  Future<void> loadData() async {
    _loading = true;
    _error = null;
    notifyListeners();

    try {
      // TODO: Charger les données depuis l'API
      await Future.delayed(const Duration(seconds: 1));
      _loading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _loading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    super.dispose();
  }
}

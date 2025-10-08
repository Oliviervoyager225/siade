// Modèle pour la connexion sociale (optionnel)

class SocialLoginRequest {
  final String provider; // 'Facebook', 'Google', 'LinkedIn'
  final String accessToken;

  SocialLoginRequest({required this.provider, required this.accessToken});

  Map<String, dynamic> toJson() {
    return {'provider': provider, 'access_token': accessToken};
  }
}

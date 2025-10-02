class OnboardingPage {
  final String imageAsset;
  final String title;
  final String description;

  const OnboardingPage({
    required this.imageAsset,
    required this.title,
    required this.description,
  });
}

final List<OnboardingPage> onboardingPages = [
  OnboardingPage(
    imageAsset: 'assets/images/onb1.png',
    title: 'Bienvenue sur SIADE',
    description:
        'Le salon qui réunit les acteurs publics et privés autour des enjeux liés à l’intelligence artificielle (IA), la défense et le spatial.',
  ),
  OnboardingPage(
    imageAsset: 'assets/images/onb2.png',
    title: '',
    description:
        "En participant à ce salon, vous avez l'opportunité de dynamiser l'innovation et la recherche pratique dans votre domaine.",
  ),
  OnboardingPage(
    imageAsset: 'assets/images/onb3.png',
    title: '',
    description:
        "Ce salon facilitera la création d'opportunités tant économiques que professionnelles pour les jeunes et les entreprises de la région.",
  ),
];

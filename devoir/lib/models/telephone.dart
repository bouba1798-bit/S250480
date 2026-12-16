class Telephone {
  const Telephone({
    required this.nom,
    required this.marque,
    required this.prix,
    required this.memoire,
    required this.description,
    required this.image,
  });

  final String nom;
  final String marque;
  final int prix;
  final String memoire;
  final String description;
  final String image;
}

const telephones = [
  Telephone(
    nom: 'iPhone 15',
    marque: 'Apple',
    prix: 799000,
    memoire: '128 Go',
    description:
        'Un téléphone élégant avec un bel écran, un appareil photo précis et une grande fluidité.',
    image: 'assets/images/iphone_15.jpg',
  ),
  Telephone(
    nom: 'Galaxy S24',
    marque: 'Samsung',
    prix: 749000,
    memoire: '256 Go',
    description:
        'Un smartphone puissant avec un écran lumineux et beaucoup de place pour vos photos.',
    image: 'assets/images/galaxy_s24.jpg',
  ),
  Telephone(
    nom: 'Redmi Note 13',
    marque: 'Xiaomi',
    prix: 189000,
    memoire: '128 Go',
    description:
        'Un téléphone pratique au quotidien, avec une bonne autonomie et un grand écran.',
    image: 'assets/images/redmi_note_13.jpg',
  ),
  Telephone(
    nom: 'Pixel 8',
    marque: 'Google',
    prix: 529000,
    memoire: '128 Go',
    description:
        'Un smartphone simple à utiliser, connu pour la qualité de ses photos.',
    image: 'assets/images/pixel_8.jpg',
  ),
  Telephone(
    nom: 'Oppo Reno 11',
    marque: 'Oppo',
    prix: 339000,
    memoire: '256 Go',
    description:
        'Un modèle fin et agréable en main, adapté aux appels, aux vidéos et aux réseaux sociaux.',
    image: 'assets/images/oppo_reno_11.jpg',
  ),
  Telephone(
    nom: 'Nokia G42',
    marque: 'Nokia',
    prix: 159000,
    memoire: '128 Go',
    description:
        'Un téléphone fiable pour les usages de tous les jours, avec une batterie durable.',
    image: 'assets/images/nokia_g42.jpg',
  ),
];

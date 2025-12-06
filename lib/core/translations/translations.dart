import 'package:get/get.dart';

class AppTranslations extends Translations {
  @override
  Map<String, Map<String, String>> get keys => {
    // Français
    'fr_FR': {
      // Navigation et écrans principaux
      'app_title': 'Bug Finder',
      'home': 'Accueil',
      'library': 'Bibliothèque',
      'discover': 'Découvrir',
      'settings': 'Paramètres',

      // Écran d'accueil
      'welcome': 'Bienvenue',
      'identify_insect': 'Identifier',
      'take_photo': 'Prendre une photo',
      'choose_from_gallery': 'Choisir depuis la galerie',
      'recent_identifications': 'Identifications récentes',
      'no_recent_identifications': 'Aucune identification récente',

      // Contrôles de caméra
      'gallery': 'Galerie',
      'tips': 'Conseils',
      'flash_on_tooltip': 'Désactiver le flash',
      'flash_off_tooltip': 'Activer le flash',

      // États de chargement et traitement
      'camera_initializing': 'Initialisation de la caméra...',
      'please_wait': 'Veuillez patienter...',
      'analysis_in_progress': 'Analyse en cours...',
      'ai_identifying': 'Notre IA identifie votre insecte',

      // Dialog de conseils
      'expert_tips': 'Conseils d\'expert',
      'optimal_framing': 'Cadrage optimal',
      'optimal_framing_desc': 'Centrez l\'insecte dans le viseur',
      'natural_light': 'Lumière naturelle',
      'natural_light_desc': 'Utilisez la lumière du jour douce',
      'perfect_distance': 'Distance parfaite',
      'perfect_distance_desc': 'Approchez-vous progressivement',
      'maximum_stability': 'Stabilité maximale',
      'maximum_stability_desc': 'Maintenez l\'appareil fermement',
      'understood': 'Compris',

      // Messages d'erreur
      'no_insect_detected_message':
          'Aucun insecte détecté dans cette image. Veuillez prendre une photo claire d\'un insecte.',
      'image_processing_error': 'Erreur lors du traitement de l\'image',
      'camera_init_error': 'Erreur d\'initialisation de la caméra',
      'camera_not_initialized': 'Caméra non initialisée',
      'flash_toggle_error': 'Erreur lors du changement de flash',

      // Bibliothèque
      'history': 'Historique',
      'collections': 'Collections',
      'favorites': 'Favoris',
      'my_collections': 'Mes collections',
      'create_collection': 'Créer une collection',
      'collection_name': 'Nom de la collection',
      'collection_description': 'Description de la collection',

      // Historique
      'search_in_history': 'Rechercher dans l\'historique...',
      'search_insect': 'Rechercher un insecte...',
      'no_results_found': 'Aucun résultat trouvé',
      'no_insect_identified': 'Aucun insecte identifié',
      'try_other_keywords': 'Essayez d\'autres mots-clés',
      'start_identifying': 'Commencez par identifier votre premier insecte !',
      'no_insect_found_for': 'Aucun insecte trouvé pour',
      'try_different_keywords': 'Essayez avec d\'autres mots-clés.',
      'clear_search': 'Effacer la recherche',
      'no_search_results': 'Aucun insecte ne correspond à votre recherche.',
      'deleted': 'Supprimé',
      'insect_deleted_from_history': 'Insecte supprimé de l\'historique',
      'items_deleted_from_history':
          '{count} élément(s) supprimé(s) de l\'historique',
      'add_to_collection_coming_soon': 'Ajout à une collection - À venir',

      // États vides
      'no_insect_identified_title': 'Aucun insecte identifié',
      'no_insect_identified_subtitle':
          'Commencez par identifier votre premier insecte en utilisant l\'appareil photo.',
      'identify_an_insect': 'Identifier un insecte',
      'no_results': 'Aucun résultat',
      'no_collection': 'Aucune collection',
      'create_first_collection':
          'Créez votre première collection pour organiser vos découvertes d\'insectes.',
      'create_collection_action': 'Créer une collection',

      // Barre de recherche
      'search': 'Rechercher...',

      // Sélection
      'item': 'élément',
      'selected': 'sélectionné',

      // Découverte
      'articles': 'Articles',
      'fun_facts': 'Faits amusants',
      'insect_world': 'Le monde des insectes',
      'learn_more': 'En savoir plus',
      'discover_title': 'Découvrir',
      'reading_time': 'Temps de lecture',
      'minutes': 'minutes',
      'read_article': 'Lire l\'article',
      'all_categories': 'Toutes les catégories',

      // Catégories d'articles
      'Écologie': 'Écologie',
      'Comportement': 'Comportement',
      'Évolution': 'Évolution',
      'Anatomie': 'Anatomie',
      'Observation': 'Observation',

      // Paramètres
      'app_settings': 'Paramètres de l\'application',
      'configure_experience':
          'Configurez votre expérience d\'identification d\'insectes',
      'language': 'Langue',
      'privacy': 'Confidentialité',
      'privacy_policy': 'Politique de confidentialité',
      'terms_of_service': 'Conditions d\'utilisation',
      'terms_and_conditions': 'Termes et conditions',
      'contact': 'Contact',
      'contact_us': 'Nous contacter',
      'contact_us_description': 'Besoin d\'aide ? Contactez notre équipe',
      'send_email': 'Envoyer un email',
      'report_bug': 'Signaler un bug',
      'feature_request': 'Demander une fonctionnalité',
      'general_inquiry': 'Question générale',
      'bug_report_description': 'Signalez un problème ou un dysfonctionnement',
      'feature_request_description': 'Proposez une nouvelle fonctionnalité',
      'general_inquiry_description': 'Pour toute autre question',
      'useful_information': 'Informations utiles',
      'response_time': 'Temps de réponse habituel : 24-48h',
      'support_languages':
          'Support disponible en français, anglais et espagnol',
      'app_version_info': 'Version de l\'app : 1.0.0',
      'open_email': 'Ouvrir l\'email',
      'email_error': 'Impossible d\'ouvrir automatiquement votre client email.',
      'email_address': 'Adresse email :',
      'support_assistance': 'Support et assistance',
      'about': 'À propos',
      'app_information': 'Informations sur l\'application',
      'version': 'Version',
      'rate_app': 'Évaluer l\'application',
      'rate_app_description': 'Aidez-nous en évaluant notre application',
      'thank_you': 'Merci !',
      'thank_you_rating':
          'Merci d\'avoir pris le temps d\'évaluer notre application',
      'information': 'Information',
      'rating_error_message':
          'Impossible d\'ouvrir la page de notation. Vous pouvez nous évaluer directement sur l\'App Store ou Google Play.',

      // Sélection de langue
      'select_language': 'Sélectionner la langue',
      'choose_language': 'Choisissez votre langue préférée',
      'language_changed': 'Langue changée avec succès',
      'current_language': 'Langue actuelle',

      // Onboarding
      'onboarding_title_1': 'Identifie instantanément',
      'onboarding_subtitle_1': 'les insectes autour de toi',
      'onboarding_description_1':
          'Utilise l\'intelligence artificielle pour reconnaître n\'importe quel insecte en quelques secondes',
      'onboarding_title_2': 'Découvre des informations',
      'onboarding_subtitle_2': 'détaillées sur chaque espèce',
      'onboarding_description_2':
          'Apprends tout sur l\'habitat, le comportement et les caractéristiques de chaque insecte',
      'onboarding_title_3': 'Sauvegarde et partage',
      'onboarding_subtitle_3': 'tes découvertes facilement',
      'onboarding_description_3':
          'Crée ta collection personnelle et partage tes trouvailles avec tes amis',
      'get_started': 'Commencer',
      'next': 'Suivant',
      'skip': 'Passer',

      // Messages et actions
      'save': 'Enregistrer',
      'cancel': 'Annuler',
      'delete': 'Supprimer',
      'edit': 'Modifier',
      'close': 'Fermer',
      'confirm': 'Confirmer',
      'error': 'Erreur',
      'success': 'Succès',
      'loading': 'Chargement...',
      'retry': 'Réessayer',

      // Article detail screen
      'tags': 'Tags',
      'source': 'Source',

      // Insect detail discover screen
      'overview': 'Aperçu',
      'key_features': 'Caractéristiques clés',
      'common': 'Commun',
      'uncommon': 'Peu commun',
      'rare': 'Rare',
      'unknown': 'Inconnu',
      'caution': 'Attention',

      // No insect detected screen
      'no_insect_detected': 'Aucun insecte détecté',
      'photo_tips': 'Conseils pour une meilleure photo',
      'photo_tip_1':
          'Assurez-vous que l\'insecte occupe une grande partie de l\'image',
      'photo_tip_2': 'Prenez une photo nette et bien éclairée',
      'photo_tip_3': 'L\'insecte doit être clairement visible',
      'photo_tip_4': 'Évitez les photos floues ou trop sombres',
      'photo_tip_5': 'Utilisez le flash si nécessaire',
      'retake_photo': 'Reprendre une photo',
      'force_detection': 'Forcer la détection',
      'forced_detection_in_progress': 'Détection forcée en cours...',
      'force_detection_error': 'Impossible de forcer la détection',

      // History selection bar
      'one_item_selected': '1 élément sélectionné',
      'multiple_items_selected': '{count} éléments sélectionnés',
      'select_all': 'Tout sélectionner',
      'deselect_all': 'Désélectionner',
      'add_to_collection': 'Ajouter à une collection',

      // Safety card
      'safety': 'Sécurité',
      'potentially_dangerous': 'Potentiellement dangereux',
      'harmless': 'Inoffensif',
      'avoid_direct_contact': 'Évitez le contact direct',
      'safe_observation': 'Observation sécurisée',

      // History item card
      'not_specified': 'Non spécifiée',
      'today': 'Aujourd\'hui',
      'yesterday': 'Hier',
      'days_ago': 'Il y a {days} jours',

      // Identification d'insectes
      'identification_result': 'Résultat d\'identification',
      'scientific_name': 'Nom scientifique',
      'common_name': 'Nom commun',
      'family': 'Famille',
      'genus': 'Genre',
      'description': 'Description',
      'characteristics': 'Caractéristiques',
      'classification': 'Classification',
      'taxonomy': 'Taxonomie',
      'habitat': 'Habitat',
      'habitat_distribution': 'Habitat & Distribution',
      'size': 'Taille',
      'distribution': 'Distribution',
      'active_season': 'Saison active',
      'active_seasons': 'Saisons d\'activité',
      'impact': 'Impact',
      'impact_on_organisms': 'Impact sur les organismes',
      'impact_on_humans': 'Impact sur les humains',
      'impact_on_animals': 'Impact sur les animaux',
      'impact_on_insects': 'Impact sur les insectes',
      'size_at_different_ages': 'Taille selon l\'âge',
      'larva_size': 'Taille larvaire',
      'juvenile_size': 'Taille juvénile',
      'adult_size': 'Taille adulte',
      'global_distribution': 'Distribution mondiale',
      'control_methods': 'Méthodes de contrôle',
      'prevention': 'Prévention',
      'safety_advice': 'Conseils de sécurité',
      'interesting_facts': 'Faits intéressants',
      'conservation_status': 'Statut de conservation',
      'ecological_importance': 'Importance écologique',
      'environment': 'Environnement',
      'climate': 'Climat',
      'not_specified_masculine': 'Non spécifié',
      'widely_distributed': 'Largement répandu',
      'temperate_zones': 'Zones tempérées',

      // Extended detail sections
      'larva': 'Larve',
      'juvenile': 'Juvénile',
      'adult': 'Adulte',
      'humans': 'Humains',
      'animals': 'Animaux',
      'insects': 'Insectes',
      'beneficial': 'Bénéfique',
      'harmful': 'Nuisible',
      'neutral': 'Neutre',
      'spring': 'Printemps',
      'summer': 'Été',
      'autumn': 'Automne',
      'winter': 'Hiver',
      'reproduction': 'Reproduction',
      'forest': 'Forêt',
      'garden': 'Jardin',
      'house': 'Maison',
      'water': 'Eau',
      'biological_control': 'Contrôle biologique',
      'mechanical_control': 'Contrôle mécanique',
      'chemical_control': 'Contrôle chimique',
      'habitat_management': 'Gestion de l\'habitat',
      'barriers': 'Barrières',
      'repellents': 'Répulsifs',
      'first_aid': 'Premiers secours',
      'precautions': 'Précautions',
      'when_to_consult': 'Quand consulter',
      'status_common': 'Commun',
      'status_rare': 'Rare',
      'status_threatened': 'Menacé',
      'status_endangered': 'En danger',
      'ecological_pollination': 'Pollinisation',
      'ecological_decomposition': 'Décomposition',
      'ecological_food_chain': 'Chaîne alimentaire',

      // Default interesting facts
      'default_fact_ecosystem':
          'Cet insecte joue un rôle important dans l\'écosystème',
      'default_fact_biodiversity': 'Fait partie de la biodiversité locale',
      'default_fact_balance': 'Contribue à l\'équilibre naturel',

      // Technical terms for characteristics translation
      'term_family': 'Famille',
      'term_genus': 'Genre',
      'term_species': 'Espèce',
      'term_order': 'Ordre',
      'term_class': 'Classe',
      'term_adult_size': 'Taille adulte',
      'term_larval_size': 'Taille larvaire',
      'term_wingspan': 'Envergure',
      'term_length': 'Longueur',
      'term_width': 'Largeur',
      'term_weight': 'Poids',
      'term_color': 'Couleur',
      'term_habitat': 'Habitat',
      'term_diet': 'Régime alimentaire',
      'term_lifespan': 'Durée de vie',
      'term_reproduction': 'Reproduction',
      'term_behavior': 'Comportement',
      'term_distribution': 'Distribution',
      'term_status': 'Statut',

      // Erreurs
      'network_error': 'Erreur de réseau',
      'identification_failed': 'Échec de l\'identification',
      'permission_denied': 'Permission refusée',
      'camera_not_available': 'Caméra non disponible',
      'initialization_error': 'Erreur d\'initialisation',
      'history_loading_error': 'Erreur lors du chargement de l\'historique',
      'delete_insect_error': 'Impossible de supprimer l\'insecte',
      'navigation_error': 'Erreur de navigation',

      // Paywall
      'unlock_premium': 'Débloquez Premium',
      'premium_features': 'Fonctionnalités Premium',
      'unlimited_identifications': 'Identifications illimitées',
      'advanced_details': 'Détails avancés sur les insectes',
      'offline_mode': 'Mode hors ligne',
      'priority_support': 'Support prioritaire',
      'expert_consultations':
          'Consultations gratuites avec des experts en insectes',
      'start_free_trial': 'Commencer l\'essai gratuit',
      'subscribe_now': 'S’abonner maintenant',
      'three_days_free': '3 JOURS GRATUITS',
      'continue_with_premium': 'Continuer avec Premium',
      'restore_purchases': 'Restaurer les achats',
      'terms_and_privacy': 'Conditions d\'utilisation et Confidentialité',
      'weekly': 'Hebdomadaire',
      'monthly': 'Mensuel',
      'yearly': 'Annuel',
      'free_trial_then': '7 jours gratuits, puis',
      'per_week': '/semaine',
      'per_month': '/mois',
      'per_year': '/an',
      'most_popular': 'Le plus populaire',
      'best_value': 'Meilleure valeur',
      'trial_pricing_info': '7 jours gratuits, puis 349,99 MAD/an',
      'no_commitment': 'Aucun engagement. Annulez à tout moment.',
      'subscription_terms':
          'Les abonnements se renouvellent automatiquement sauf annulation au moins 24h avant la fin de la période. Gérez ou annulez à tout moment dans les paramètres Google Play.',

      // Écran Settings
      'general': 'Général',
      'app_version': 'Version de l\'application',
      'privacy_policy_description':
          'Consultez notre politique de confidentialité',
      'terms_description': 'Consultez nos conditions d\'utilisation',

      // Écran Discover
      'mission_of_the_day': 'Mission du jour',
      'find_pollinator': 'Trouve un pollinisateur 🐝 — +10 XP',
      'search_results': 'résultat(s) pour',
      'insects_in_category': 'insecte(s) dans cette catégorie',
      'insects_discovered': 'insecte(s) découvert(s)',

      'camera_permission_denied':
          'Permission caméra refusée. Veuillez autoriser l\'accès à la caméra dans les paramètres.',
      'photos_permission_denied':
          'Permission photos refusée. Veuillez autoriser l\'accès aux photos dans les paramètres.',
      'permission_permanently_denied':
          'Permission refusée de façon permanente. Veuillez aller dans Paramètres > Confidentialité > Photos et activer l\'accès pour cette application.',
      'open_settings': 'Ouvrir les paramètres',
      'camera_permission_required': 'Permission caméra requise',
      'photos_permission_required': 'Permission photos requise',
      'permission_help_ios': 'Instructions iOS',
      'permission_instructions_photos':
          'Allez dans Paramètres iOS > Confidentialité et sécurité > Photos > Insect Id et sélectionnez "Toutes les photos"',
      'permission_instructions_camera':
          'Allez dans Paramètres iOS > Confidentialité et sécurité > Appareil photo > Insect Id et activez l\'accès',
      'no_camera_available': 'Aucune caméra disponible sur cet appareil',
      'camera_init_timeout': 'Timeout lors de l\'initialisation de la caméra',
      'photo_capture_error': 'Erreur lors de la prise de photo',
      'image_selection_error': 'Erreur lors de la sélection d\'image',

      // Écran Discover - Contenu
      'discover_world_insects': 'Découvrez le monde des insectes',
      'explore_biodiversity': 'Explorez la biodiversité fascinante',
      'insects_description':
          'Les insectes représentent plus de 80% de toutes les espèces animales connues. Découvrez leurs secrets, leur importance écologique et apprenez à les identifier.',
      'main_insect_families': 'Principales familles d\'insectes',
      'did_you_know': 'Le saviez-vous ?',
      'biodiversity': 'Biodiversité',
      'biodiversity_fact':
          'Les insectes représentent plus de 80% de toutes les espèces animales connues sur Terre.',
      'pollination': 'Pollinisation',
      'pollination_fact':
          'Plus de 75% des cultures alimentaires mondiales dépendent de la pollinisation par les insectes.',
      'recycling': 'Recyclage',
      'recycling_fact':
          'Les insectes décomposeurs recyclent des millions de tonnes de matière organique chaque année.',
      'evolution': 'Évolution',
      'evolution_fact':
          'Les insectes existent depuis plus de 400 millions d\'années, bien avant les dinosaures.',
      'insect_conservation': 'Conservation des insectes',
      'conservation_description':
          'Les insectes font face à de nombreuses menaces : changement climatique, pesticides, perte d\'habitat. Voici comment vous pouvez aider :',
      'plant_local_flowers': 'Plantez des fleurs locales',
      'avoid_pesticides': 'Évitez les pesticides',
      'create_natural_habitats': 'Créez des habitats naturels',
      'reduce_night_lighting': 'Réduisez l\'éclairage nocturne',
      'observation_tips': 'Conseils d\'observation',
      'photograph': 'Photographier',
      'photograph_tip':
          'Prenez des photos nettes avec un bon éclairage. Capturez plusieurs angles.',
      'best_time': 'Meilleur moment',
      'best_time_tip':
          'Observez tôt le matin ou en fin d\'après-midi quand les insectes sont actifs.',
      'where_to_look': 'Où chercher',
      'where_to_look_tip':
          'Jardins, parcs, près des points d\'eau et sur les fleurs.',
      'observation': 'Observation',
      'observation_tip':
          'Restez immobile et patient. Les insectes reviendront si vous ne bougez pas.',
      'search_articles': 'Rechercher des articles...',
      'recommended_articles': 'Articles recommandés',
      'did_you_know_random': 'Le saviez-vous ? 🎲',
      'feature_coming_soon': 'Fonctionnalité à venir ! 🚀',

      // Familles d'insectes
      'coleoptera': 'Coléoptères',
      'coleoptera_desc': 'Scarabées, coccinelles, charançons',
      'coleoptera_count': '400,000+ espèces',
      'lepidoptera': 'Lépidoptères',
      'lepidoptera_desc': 'Papillons et papillons de nuit',
      'lepidoptera_count': '180,000+ espèces',
      'hymenoptera': 'Hyménoptères',
      'hymenoptera_desc': 'Abeilles, guêpes, fourmis',
      'hymenoptera_count': '150,000+ espèces',
      'diptera': 'Diptères',
      'diptera_desc': 'Mouches et moustiques',
      'diptera_count': '125,000+ espèces',
    },

    // Anglais
    'en_US': {
      // Navigation et écrans principaux
      'app_title': 'Bug Finder',
      'home': 'Home',
      'library': 'Library',
      'discover': 'Discover',
      'settings': 'Settings',

      // Écran d'accueil
      'welcome': 'Welcome',
      'identify_insect': 'Identify',
      'take_photo': 'Take a photo',
      'choose_from_gallery': 'Choose from gallery',
      'recent_identifications': 'Recent identifications',
      'no_recent_identifications': 'No recent identifications',

      // Contrôles de caméra
      'gallery': 'Gallery',
      'tips': 'Tips',
      'flash_on_tooltip': 'Turn off flash',
      'flash_off_tooltip': 'Turn on flash',

      // États de chargement et traitement
      'camera_initializing': 'Initializing camera...',
      'please_wait': 'Please wait...',
      'analysis_in_progress': 'Analysis in progress...',
      'ai_identifying': 'Our AI is identifying your insect',

      // Dialog de conseils
      'expert_tips': 'Expert Tips',
      'optimal_framing': 'Optimal Framing',
      'optimal_framing_desc': 'Center the insect in the viewfinder',
      'natural_light': 'Natural Light',
      'natural_light_desc': 'Use soft daylight',
      'perfect_distance': 'Perfect Distance',
      'perfect_distance_desc': 'Approach gradually',
      'maximum_stability': 'Maximum Stability',
      'maximum_stability_desc': 'Hold the device firmly',
      'understood': 'Got it',

      // Messages d'erreur
      'no_insect_detected_message':
          'No insect detected in this image. Please take a clear photo of an insect.',
      'image_processing_error': 'Image processing error',
      'camera_init_error': 'Camera initialization error',
      'camera_not_initialized': 'Camera not initialized',
      'flash_toggle_error': 'Flash toggle error',

      // Bibliothèque
      'history': 'History',
      'collections': 'Collections',
      'favorites': 'Favorites',
      'my_collections': 'My collections',
      'create_collection': 'Create collection',
      'collection_name': 'Collection name',
      'collection_description': 'Collection description',

      // Historique
      'search_in_history': 'Search in history...',
      'search_insect': 'Search for an insect...',
      'no_results_found': 'No results found',
      'no_insect_identified': 'No insect identified',
      'try_other_keywords': 'Try other keywords',
      'start_identifying': 'Start by identifying your first insect!',
      'no_insect_found_for': 'No insect found for',
      'try_different_keywords': 'Try with different keywords.',
      'clear_search': 'Clear search',
      'no_search_results': 'No insects match your search.',
      'deleted': 'Deleted',
      'insect_deleted_from_history': 'Insect deleted from history',
      'items_deleted_from_history': '{count} item(s) deleted from history',
      'add_to_collection_coming_soon': 'Add to collection - Coming soon',

      // Discover screen specific
      'overview': 'Overview',
      'key_features': 'Key Features',
      'common': 'Common',
      'uncommon': 'Uncommon',
      'rare': 'Rare',
      'unknown': 'Unknown',
      'caution': 'Caution',

      // États vides
      'no_insect_identified_title': 'No insect identified',
      'no_insect_identified_subtitle':
          'Start by identifying your first insect using the camera.',
      'identify_an_insect': 'Identify an insect',
      'no_results': 'No results',
      'no_collection': 'No collection',
      'create_first_collection':
          'Create your first collection to organize your insect discoveries.',
      'create_collection_action': 'Create collection',

      // Barre de recherche
      'search': 'Search...',

      // Sélection
      'item': 'item',
      'selected': 'selected',

      // Découverte
      'articles': 'Articles',
      'fun_facts': 'Fun facts',
      'insect_world': 'The insect world',
      'learn_more': 'Learn more',
      'discover_title': 'Discover',
      'reading_time': 'Reading time',
      'minutes': 'minutes',
      'read_article': 'Read article',
      'all_categories': 'All categories',

      // Catégories d'articles
      'Écologie': 'Ecology',
      'Comportement': 'Behavior',
      'Évolution': 'Evolution',
      'Anatomie': 'Anatomy',
      'Observation': 'Observation',

      // Paramètres
      'app_settings': 'App settings',
      'configure_experience': 'Configure your insect identification experience',
      'language': 'Language',
      'privacy': 'Privacy',
      'privacy_policy': 'Privacy policy',
      'terms_of_service': 'Terms of service',
      'terms_and_conditions': 'Terms and conditions',
      'contact': 'Contact',
      'contact_us': 'Contact us',
      'contact_us_description': 'Need help? Contact our team',
      'send_email': 'Send email',
      'report_bug': 'Report a bug',
      'feature_request': 'Request a feature',
      'general_inquiry': 'General inquiry',
      'bug_report_description': 'Report a problem or malfunction',
      'feature_request_description': 'Suggest a new feature',
      'general_inquiry_description': 'For any other questions',
      'useful_information': 'Useful information',
      'response_time': 'Usual response time: 24-48h',
      'support_languages': 'Support available in French, English and Spanish',
      'app_version_info': 'App version: 1.0.0',
      'open_email': 'Open email',
      'email_error': 'Unable to automatically open your email client.',
      'email_address': 'Email address:',
      'support_assistance': 'Support and assistance',
      'about': 'About',
      'app_information': 'App information',
      'version': 'Version',
      'rate_app': 'Rate the app',
      'rate_app_description': 'Help us by rating our application',
      'thank_you': 'Thank you!',
      'thank_you_rating':
          'Thank you for taking the time to rate our application',
      'information': 'Information',
      'rating_error_message':
          'Unable to open the rating page. You can rate us directly on the App Store or Google Play.',

      // Sélection de langue
      'select_language': 'Select language',
      'choose_language': 'Choose your preferred language',
      'language_changed': 'Language changed successfully',
      'current_language': 'Current language',

      // Onboarding
      'onboarding_title_1': 'Identify instantly',
      'onboarding_subtitle_1': 'insects around you',
      'onboarding_description_1':
          'Use artificial intelligence to recognize any insect in seconds',
      'onboarding_title_2': 'Discover detailed',
      'onboarding_subtitle_2': 'information about each species',
      'onboarding_description_2':
          'Learn everything about habitat, behavior and characteristics of each insect',
      'onboarding_title_3': 'Save and share',
      'onboarding_subtitle_3': 'your discoveries easily',
      'onboarding_description_3':
          'Create your personal collection and share your findings with friends',
      'get_started': 'Get Started',
      'next': 'Next',
      'skip': 'Skip',

      // Messages et actions
      'save': 'Save',
      'cancel': 'Cancel',
      'delete': 'Delete',
      'edit': 'Edit',
      'close': 'Close',
      'confirm': 'Confirm',
      'error': 'Error',
      'success': 'Success',
      'loading': 'Loading...',
      'retry': 'Retry',

      // Article detail screen
      'tags': 'Tags',
      'source': 'Source',

      // No insect detected screen
      'no_insect_detected': 'No insect detected',
      'photo_tips': 'Tips for a better photo',
      'photo_tip_1': 'Make sure the insect takes up a large part of the image',
      'photo_tip_2': 'Take a sharp and well-lit photo',
      'photo_tip_3': 'The insect must be clearly visible',
      'photo_tip_4': 'Avoid blurry or too dark photos',
      'photo_tip_5': 'Use flash if necessary',
      'retake_photo': 'Retake photo',
      'force_detection': 'Force detection',
      'forced_detection_in_progress': 'Forced detection in progress...',
      'force_detection_error': 'Unable to force detection',

      // History selection bar
      'one_item_selected': '1 item selected',
      'multiple_items_selected': '{count} items selected',
      'select_all': 'Select all',
      'deselect_all': 'Deselect all',
      'add_to_collection': 'Add to collection',

      // Safety card
      'safety': 'Safety',
      'potentially_dangerous': 'Potentially dangerous',
      'harmless': 'Harmless',
      'avoid_direct_contact': 'Avoid direct contact',
      'safe_observation': 'Safe observation',

      // History item card
      'not_specified': 'Not specified',
      'today': 'Today',
      'yesterday': 'Yesterday',
      'days_ago': '{days} days ago',

      // Identification d'insectes
      'identification_result': 'Identification result',
      'scientific_name': 'Scientific name',
      'common_name': 'Common name',
      'family': 'Family',
      'genus': 'Genus',
      'description': 'Description',
      'characteristics': 'Characteristics',
      'classification': 'Classification',
      'taxonomy': 'Taxonomy',
      'habitat': 'Habitat',
      'habitat_distribution': 'Habitat & Distribution',
      'size': 'Size',
      'distribution': 'Distribution',
      'active_season': 'Active season',
      'active_seasons': 'Active seasons',
      'impact': 'Impact',
      'impact_on_organisms': 'Impact on organisms',
      'impact_on_humans': 'Impact on humans',
      'impact_on_animals': 'Impact on animals',
      'impact_on_insects': 'Impact on insects',
      'size_at_different_ages': 'Size at different ages',
      'larva_size': 'Larval size',
      'juvenile_size': 'Juvenile size',
      'adult_size': 'Adult size',
      'global_distribution': 'Global distribution',
      'control_methods': 'Control methods',
      'prevention': 'Prevention',
      'safety_advice': 'Safety advice',
      'interesting_facts': 'Interesting facts',
      'conservation_status': 'Conservation status',
      'ecological_importance': 'Ecological importance',
      'environment': 'Environment',
      'climate': 'Climate',
      'not_specified_masculine': 'Not specified',
      'widely_distributed': 'Widely distributed',
      'temperate_zones': 'Temperate zones',

      // Extended detail sections
      'larva': 'Larva',
      'juvenile': 'Juvenile',
      'adult': 'Adult',
      'humans': 'Humans',
      'animals': 'Animals',
      'insects': 'Insects',
      'beneficial': 'Beneficial',
      'harmful': 'Harmful',
      'neutral': 'Neutral',
      'spring': 'Spring',
      'summer': 'Summer',
      'autumn': 'Autumn',
      'winter': 'Winter',
      'reproduction': 'Reproduction',
      'forest': 'Forest',
      'garden': 'Garden',
      'house': 'House',
      'water': 'Water',
      'biological_control': 'Biological control',
      'mechanical_control': 'Mechanical control',
      'chemical_control': 'Chemical control',
      'habitat_management': 'Habitat management',
      'barriers': 'Barriers',
      'repellents': 'Repellents',
      'first_aid': 'First aid',
      'precautions': 'Precautions',
      'when_to_consult': 'When to consult',
      'status_common': 'Common',
      'status_rare': 'Rare',
      'status_threatened': 'Threatened',
      'status_endangered': 'Endangered',
      'ecological_pollination': 'Pollination',
      'ecological_decomposition': 'Decomposition',
      'ecological_food_chain': 'Food chain',

      // Default interesting facts
      'default_fact_ecosystem':
          'This insect plays an important role in the ecosystem',
      'default_fact_biodiversity': 'Part of local biodiversity',
      'default_fact_balance': 'Contributes to natural balance',

      // Technical terms for characteristics translation
      'term_family': 'Family',
      'term_genus': 'Genus',
      'term_species': 'Species',
      'term_order': 'Order',
      'term_class': 'Class',
      'term_adult_size': 'Adult size',
      'term_larval_size': 'Larval size',
      'term_wingspan': 'Wingspan',
      'term_length': 'Length',
      'term_width': 'Width',
      'term_weight': 'Weight',
      'term_color': 'Color',
      'term_habitat': 'Habitat',
      'term_diet': 'Diet',
      'term_lifespan': 'Lifespan',
      'term_reproduction': 'Reproduction',
      'term_behavior': 'Behavior',
      'term_distribution': 'Distribution',
      'term_status': 'Status',

      // Erreurs
      'network_error': 'Network error',
      'identification_failed': 'Identification failed',
      'permission_denied': 'Permission denied',
      'camera_not_available': 'Camera not available',
      'initialization_error': 'Initialization error',
      'history_loading_error': 'Error loading history',
      'delete_insect_error': 'Unable to delete insect',
      'navigation_error': 'Navigation error',

      // Paywall
      'unlock_premium': 'Unlock Premium',
      'premium_features': 'Premium Features',
      'unlimited_identifications': 'Unlimited identifications',
      'advanced_details': 'Advanced insect details',
      'offline_mode': 'Offline mode',
      'priority_support': 'Priority support',
      'expert_consultations': 'Free consultations with insect experts',
      'start_free_trial': 'Start free trial',
      'subscribe_now': 'Subscribe now',
      'three_days_free': '3 DAYS FREE',
      'continue_with_premium': 'Continue with Premium',
      'restore_purchases': 'Restore purchases',
      'terms_and_privacy': 'Terms & Privacy',
      'weekly': 'Weekly',
      'monthly': 'Monthly',
      'yearly': 'Yearly',
      'free_trial_then': '7 days free, then',
      'per_week': '/week',
      'per_month': '/month',
      'per_year': '/year',
      'most_popular': 'Most popular',
      'best_value': 'Best value',
      'trial_pricing_info': '7 days free, then MAD349.99/year',
      'no_commitment': 'No commitment. Cancel anytime.',
      'subscription_terms':
          'Subscriptions renew automatically unless canceled at least 24h before the end of the period. Manage or cancel anytime in settings.',

      // Écran Settings
      'general': 'General',
      'app_version': 'App version',
      'privacy_policy_description': 'View our privacy policy',
      'terms_description': 'View our terms of service',

      // Écran Discover
      'mission_of_the_day': 'Mission of the day',
      'find_pollinator': 'Find a pollinator 🐝 — +10 XP',
      'search_results': 'result(s) for',
      'insects_in_category': 'insect(s) in this category',
      'insects_discovered': 'insect(s) discovered',

      'camera_permission_denied':
          'Camera permission denied. Please allow camera access in settings.',
      'photos_permission_denied':
          'Photos permission denied. Please allow photos access in settings.',
      'permission_permanently_denied':
          'Permission permanently denied. Please go to Settings > Privacy > Photos and enable access for this app.',
      'open_settings': 'Open Settings',
      'camera_permission_required': 'Camera permission required',
      'photos_permission_required': 'Photos permission required',
      'permission_help_ios': 'iOS Instructions',
      'permission_instructions_photos':
          'Go to iOS Settings > Privacy & Security > Photos > Insect Id and select "All Photos"',
      'permission_instructions_camera':
          'Go to iOS Settings > Privacy & Security > Camera > Insect Id and enable access',
      'no_camera_available': 'No camera available on this device',
      'camera_init_timeout': 'Camera initialization timeout',
      'photo_capture_error': 'Photo capture error',
      'image_selection_error': 'Image selection error',

      // Écran Discover - Contenu
      'discover_world_insects': 'Discover the world of insects',
      'explore_biodiversity': 'Explore fascinating biodiversity',
      'insects_description':
          'Insects represent more than 80% of all known animal species. Discover their secrets, their ecological importance and learn to identify them.',
      'main_insect_families': 'Main insect families',
      'did_you_know': 'Did you know?',
      'biodiversity': 'Biodiversity',
      'biodiversity_fact':
          'Insects represent more than 80% of all known animal species on Earth.',
      'pollination': 'Pollination',
      'pollination_fact':
          'More than 75% of global food crops depend on pollination by insects.',
      'recycling': 'Recycling',
      'recycling_fact':
          'Decomposer insects recycle millions of tons of organic matter every year.',
      'evolution': 'Evolution',
      'evolution_fact':
          'Insects have existed for more than 400 million years, long before dinosaurs.',
      'insect_conservation': 'Insect conservation',
      'conservation_description':
          'Insects face many threats: climate change, pesticides, habitat loss. Here\'s how you can help:',
      'plant_local_flowers': 'Plant local flowers',
      'avoid_pesticides': 'Avoid pesticides',
      'create_natural_habitats': 'Create natural habitats',
      'reduce_night_lighting': 'Reduce night lighting',
      'observation_tips': 'Observation tips',
      'photograph': 'Photograph',
      'photograph_tip':
          'Take sharp photos with good lighting. Capture multiple angles.',
      'best_time': 'Best time',
      'best_time_tip':
          'Observe early morning or late afternoon when insects are active.',
      'where_to_look': 'Where to look',
      'where_to_look_tip': 'Gardens, parks, near water sources and on flowers.',
      'observation': 'Observation',
      'observation_tip':
          'Stay still and patient. Insects will return if you don\'t move.',
      'search_articles': 'Search articles...',
      'recommended_articles': 'Recommended articles',
      'did_you_know_random': 'Did you know? 🎲',
      'feature_coming_soon': 'Feature coming soon! 🚀',

      // Familles d'insectes
      'coleoptera': 'Coleoptera',
      'coleoptera_desc': 'Beetles, ladybugs, weevils',
      'coleoptera_count': '400,000+ species',
      'lepidoptera': 'Lepidoptera',
      'lepidoptera_desc': 'Butterflies and moths',
      'lepidoptera_count': '180,000+ species',
      'hymenoptera': 'Hymenoptera',
      'hymenoptera_desc': 'Bees, wasps, ants',
      'hymenoptera_count': '150,000+ species',
      'diptera': 'Diptera',
      'diptera_desc': 'Flies and mosquitoes',
      'diptera_count': '125,000+ species',
    },

    // Espagnol
    'es_ES': {
      // Navigation et écrans principaux
      'app_title': 'Bug Finder',
      'home': 'Inicio',
      'library': 'Biblioteca',
      'discover': 'Descubrir',
      'settings': 'Configuración',

      // Écran d'accueil
      'welcome': 'Bienvenido',
      'identify_insect': 'Identificar',
      'take_photo': 'Tomar una foto',
      'choose_from_gallery': 'Elegir de la galería',
      'recent_identifications': 'Identificaciones recientes',
      'no_recent_identifications': 'No hay identificaciones recientes',

      // Contrôles de caméra
      'gallery': 'Galería',
      'tips': 'Consejos',
      'flash_on_tooltip': 'Desactivar flash',
      'flash_off_tooltip': 'Activar flash',

      // États de chargement et traitement
      'camera_initializing': 'Inicializando cámara...',
      'please_wait': 'Por favor espere...',
      'analysis_in_progress': 'Análisis en progreso...',
      'ai_identifying': 'Nuestra IA está identificando tu insecto',

      // Dialog de conseils
      'expert_tips': 'Consejos de Experto',
      'optimal_framing': 'Encuadre Óptimo',
      'optimal_framing_desc': 'Centra el insecto en el visor',
      'natural_light': 'Luz Natural',
      'natural_light_desc': 'Usa luz del día suave',
      'perfect_distance': 'Distancia Perfecta',
      'perfect_distance_desc': 'Acércate gradualmente',
      'maximum_stability': 'Máxima Estabilidad',
      'maximum_stability_desc': 'Mantén el dispositivo firme',
      'understood': 'Entendido',

      // Messages d'erreur
      'no_insect_detected_message':
          'No se detectó ningún insecto en esta imagen. Por favor toma una foto clara de un insecto.',
      'image_processing_error': 'Error de procesamiento de imagen',
      'camera_init_error': 'Error de inicialización de cámara',
      'camera_not_initialized': 'Cámara no inicializada',
      'flash_toggle_error': 'Error al cambiar flash',

      // Bibliothèque
      'history': 'Historial',
      'collections': 'Colecciones',
      'favorites': 'Favoritos',
      'my_collections': 'Mis colecciones',
      'create_collection': 'Crear colección',
      'collection_name': 'Nombre de la colección',
      'collection_description': 'Descripción de la colección',

      // Historique
      'search_in_history': 'Buscar en historial...',
      'search_insect': 'Buscar un insecto...',
      'no_results_found': 'No se encontraron resultados',
      'no_insect_identified': 'Ningún insecto identificado',
      'try_other_keywords': 'Prueba otras palabras clave',
      'start_identifying': '¡Comienza identificando tu primer insecto!',
      'no_insect_found_for': 'No se encontró insecto para',
      'try_different_keywords': 'Prueba con palabras clave diferentes.',
      'clear_search': 'Limpiar búsqueda',
      'no_search_results': 'Ningún insecto coincide con tu búsqueda.',
      'deleted': 'Eliminado',
      'insect_deleted_from_history': 'Insecto eliminado del historial',
      'items_deleted_from_history':
          '{count} elemento(s) eliminado(s) del historial',
      'add_to_collection_coming_soon': 'Agregar a colección - Próximamente',

      // Discover screen specific
      'overview': 'Resumen',
      'key_features': 'Características Clave',
      'common': 'Común',
      'uncommon': 'Poco común',
      'rare': 'Raro',
      'unknown': 'Desconocido',
      'caution': 'Precaución',

      // États vides
      'no_insect_identified_title': 'Ningún insecto identificado',
      'no_insect_identified_subtitle':
          'Comienza identificando tu primer insecto usando la cámara.',
      'identify_an_insect': 'Identificar un insecto',
      'no_results': 'Sin resultados',
      'no_collection': 'Sin colección',
      'create_first_collection':
          'Crea tu primera colección para organizar tus descubrimientos de insectos.',
      'create_collection_action': 'Crear colección',

      // Barre de recherche
      'search': 'Buscar...',

      // Sélection
      'item': 'elemento',
      'selected': 'seleccionado',

      // Découverte
      'articles': 'Artículos',
      'fun_facts': 'Datos curiosos',
      'insect_world': 'El mundo de los insectos',
      'learn_more': 'Aprender más',
      'discover_title': 'Descubrir',
      'reading_time': 'Tiempo de lectura',
      'minutes': 'minutos',
      'read_article': 'Leer artículo',
      'all_categories': 'Todas las categorías',

      // Catégories d'articles
      'Écologie': 'Ecología',
      'Comportement': 'Comportamiento',
      'Évolution': 'Evolución',
      'Anatomie': 'Anatomía',
      'Observation': 'Observación',

      // Paramètres
      'app_settings': 'Configuración de la aplicación',
      'configure_experience':
          'Configura tu experiencia de identificación de insectos',
      'language': 'Idioma',
      'privacy': 'Privacidad',
      'privacy_policy': 'Política de privacidad',
      'terms_of_service': 'Términos de servicio',
      'terms_and_conditions': 'Términos y condiciones',
      'contact': 'Contacto',
      'contact_us': 'Contáctanos',
      'contact_us_description': '¿Necesitas ayuda? Contacta a nuestro equipo',
      'send_email': 'Enviar email',
      'report_bug': 'Reportar un error',
      'feature_request': 'Solicitar una función',
      'general_inquiry': 'Consulta general',
      'bug_report_description': 'Reporta un problema o mal funcionamiento',
      'feature_request_description': 'Sugiere una nueva función',
      'general_inquiry_description': 'Para cualquier otra pregunta',
      'useful_information': 'Información útil',
      'response_time': 'Tiempo de respuesta habitual: 24-48h',
      'support_languages': 'Soporte disponible en francés, inglés y español',
      'app_version_info': 'Versión de la app: 1.0.0',
      'open_email': 'Abrir email',
      'email_error': 'No se puede abrir automáticamente tu cliente de email.',
      'email_address': 'Dirección de email:',
      'support_assistance': 'Soporte y asistencia',
      'about': 'Acerca de',
      'app_information': 'Información de la aplicación',
      'version': 'Versión',
      'rate_app': 'Calificar la aplicación',
      'rate_app_description': 'Ayúdanos calificando nuestra aplicación',
      'thank_you': '¡Gracias!',
      'thank_you_rating':
          'Gracias por tomarte el tiempo de calificar nuestra aplicación',
      'information': 'Información',
      'rating_error_message':
          'No se puede abrir la página de calificación. Puedes calificarnos directamente en el App Store.',

      // Sélection de langue
      'select_language': 'Seleccionar idioma',
      'choose_language': 'Elige tu idioma preferido',
      'language_changed': 'Idioma cambiado exitosamente',
      'current_language': 'Idioma actual',

      // Onboarding
      'onboarding_title_1': 'Identifica instantáneamente',
      'onboarding_subtitle_1': 'insectos a tu alrededor',
      'onboarding_description_1':
          'Usa inteligencia artificial para reconocer cualquier insecto en segundos',
      'onboarding_title_2': 'Descubre información',
      'onboarding_subtitle_2': 'detallada sobre cada especie',
      'onboarding_description_2':
          'Aprende todo sobre el hábitat, comportamiento y características de cada insecto',
      'onboarding_title_3': 'Guarda y comparte',
      'onboarding_subtitle_3': 'tus descubrimientos fácilmente',
      'onboarding_description_3':
          'Crea tu colección personal y comparte tus hallazgos con amigos',
      'get_started': 'Comenzar',
      'next': 'Siguiente',
      'skip': 'Saltar',

      // Messages et actions
      'save': 'Guardar',
      'cancel': 'Cancelar',
      'delete': 'Eliminar',
      'edit': 'Editar',
      'close': 'Cerrar',
      'confirm': 'Confirmar',
      'error': 'Error',
      'success': 'Éxito',
      'loading': 'Cargando...',
      'retry': 'Reintentar',

      // Article detail screen
      'tags': 'Etiquetas',
      'source': 'Fuente',

      // No insect detected screen
      'no_insect_detected': 'Ningún insecto detectado',
      'photo_tips': 'Consejos para una mejor foto',
      'photo_tip_1':
          'Asegúrate de que el insecto ocupe gran parte de la imagen',
      'photo_tip_2': 'Toma una foto nítida y bien iluminada',
      'photo_tip_3': 'El insecto debe ser claramente visible',
      'photo_tip_4': 'Evita fotos borrosas o muy oscuras',
      'photo_tip_5': 'Usa el flash si es necesario',
      'retake_photo': 'Tomar otra foto',
      'force_detection': 'Forzar detección',
      'forced_detection_in_progress': 'Detección forzada en progreso...',
      'force_detection_error': 'No se pudo forzar la detección',

      // History selection bar
      'one_item_selected': '1 elemento seleccionado',
      'multiple_items_selected': '{count} elementos seleccionados',
      'select_all': 'Seleccionar todo',
      'deselect_all': 'Deseleccionar todo',
      'add_to_collection': 'Agregar a colección',

      // Safety card
      'safety': 'Seguridad',
      'potentially_dangerous': 'Potencialmente peligroso',
      'harmless': 'Inofensivo',
      'avoid_direct_contact': 'Evita el contacto directo',
      'safe_observation': 'Observación segura',

      // History item card
      'not_specified': 'No especificada',
      'today': 'Hoy',
      'yesterday': 'Ayer',
      'days_ago': 'Hace {days} días',

      // Identification d'insectes
      'identification_result': 'Resultado de identificación',
      'scientific_name': 'Nombre científico',
      'common_name': 'Nombre común',
      'family': 'Familia',
      'genus': 'Género',
      'description': 'Descripción',
      'characteristics': 'Características',
      'classification': 'Clasificación',
      'taxonomy': 'Taxonomía',
      'habitat': 'Hábitat',
      'habitat_distribution': 'Hábitat y Distribución',
      'size': 'Tamaño',
      'distribution': 'Distribución',
      'active_season': 'Temporada activa',
      'active_seasons': 'Temporadas activas',
      'impact': 'Impacto',
      'impact_on_organisms': 'Impacto en organismos',
      'impact_on_humans': 'Impacto en humanos',
      'impact_on_animals': 'Impacto en animales',
      'impact_on_insects': 'Impacto en insectos',
      'size_at_different_ages': 'Tamaño en diferentes edades',
      'larva_size': 'Tamaño larval',
      'juvenile_size': 'Tamaño juvenil',
      'adult_size': 'Tamaño adulto',
      'global_distribution': 'Distribución global',
      'control_methods': 'Métodos de control',
      'prevention': 'Prevención',
      'safety_advice': 'Consejos de seguridad',
      'interesting_facts': 'Datos interesantes',
      'conservation_status': 'Estado de conservación',
      'ecological_importance': 'Importancia ecológica',
      'environment': 'Ambiente',
      'climate': 'Clima',
      'not_specified_masculine': 'No especificado',
      'widely_distributed': 'Ampliamente distribuido',
      'temperate_zones': 'Zonas templadas',

      // Extended detail sections
      'larva': 'Larva',
      'juvenile': 'Juvenil',
      'adult': 'Adulto',
      'humans': 'Humanos',
      'animals': 'Animales',
      'insects': 'Insectos',
      'beneficial': 'Beneficioso',
      'harmful': 'Dañino',
      'neutral': 'Neutral',
      'spring': 'Primavera',
      'summer': 'Verano',
      'autumn': 'Otoño',
      'winter': 'Invierno',
      'reproduction': 'Reproducción',
      'forest': 'Bosque',
      'garden': 'Jardín',
      'house': 'Casa',
      'water': 'Agua',
      'biological_control': 'Control biológico',
      'mechanical_control': 'Control mecánico',
      'chemical_control': 'Control químico',
      'habitat_management': 'Gestión del hábitat',
      'barriers': 'Barreras',
      'repellents': 'Repelentes',
      'first_aid': 'Primeros auxilios',
      'precautions': 'Precauciones',
      'when_to_consult': 'Cuándo consultar',
      'status_common': 'Común',
      'status_rare': 'Raro',
      'status_threatened': 'Amenazado',
      'status_endangered': 'En peligro',
      'ecological_pollination': 'Polinización',
      'ecological_decomposition': 'Descomposición',
      'ecological_food_chain': 'Cadena alimentaria',

      // Default interesting facts
      'default_fact_ecosystem':
          'Este insecto juega un papel importante en el ecosistema',
      'default_fact_biodiversity': 'Parte de la biodiversidad local',
      'default_fact_balance': 'Contribuye al equilibrio natural',

      // Technical terms for characteristics translation
      'term_family': 'Familia',
      'term_genus': 'Género',
      'term_species': 'Especie',
      'term_order': 'Orden',
      'term_class': 'Clase',
      'term_adult_size': 'Tamaño adulto',
      'term_larval_size': 'Tamaño larval',
      'term_wingspan': 'Envergadura',
      'term_length': 'Longitud',
      'term_width': 'Ancho',
      'term_weight': 'Peso',
      'term_color': 'Color',
      'term_habitat': 'Hábitat',
      'term_diet': 'Dieta',
      'term_lifespan': 'Esperanza de vida',
      'term_reproduction': 'Reproducción',
      'term_behavior': 'Comportamiento',
      'term_distribution': 'Distribución',
      'term_status': 'Estado',

      // Erreurs
      'network_error': 'Error de red',
      'identification_failed': 'Identificación fallida',
      'permission_denied': 'Permiso denegado',
      'camera_not_available': 'Cámara no disponible',
      'initialization_error': 'Error de inicialización',
      'history_loading_error': 'Error al cargar historial',
      'delete_insect_error': 'No se puede eliminar insecto',
      'navigation_error': 'Error de navegación',

      // Paywall
      'unlock_premium': 'Desbloquear Premium',
      'premium_features': 'Funciones Premium',
      'unlimited_identifications': 'Identificaciones ilimitadas',
      'advanced_details': 'Detalles avanzados de insectos',
      'offline_mode': 'Modo sin conexión',
      'priority_support': 'Soporte prioritario',
      'expert_consultations': 'Consultas gratuitas con expertos en insectos',
      'start_free_trial': 'Iniciar prueba gratuita',
      'subscribe_now': 'Suscribirse ahora',
      'continue_with_premium': 'Continuar con Premium',
      "three_days_free": "3 DÍAS GRATIS",
      'restore_purchases': 'Restaurar compras',
      'terms_and_privacy': 'Términos y Privacidad',
      'weekly': 'Semanal',
      'monthly': 'Mensual',
      'yearly': 'Anual',
      'free_trial_then': '7 días gratis, luego',
      'per_week': '/semana',
      'per_month': '/mes',
      'per_year': '/año',
      'most_popular': 'Más popular',
      'best_value': 'Mejor valor',
      'trial_pricing_info': '7 días gratis, luego 349,99 MAD/año',
      'no_commitment': 'Sin compromiso. Cancela en cualquier momento.',
      'subscription_terms':
          'Las suscripciones se renuevan automáticamente a menos que se cancelen al menos 24h antes del final del período. Gestiona o cancela en cualquier momento en la configuración.',

      // Écran Settings
      'general': 'General',
      'app_version': 'Versión de la aplicación',
      'privacy_policy_description': 'Ver nuestra política de privacidad',
      'terms_description': 'Ver nuestros términos de servicio',

    },
  };
}

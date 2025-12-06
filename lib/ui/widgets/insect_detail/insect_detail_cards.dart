import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui';
import '../../../core/theme/app_theme.dart';
import '../../../data/models/identification_result.dart';

class InsectDetailCards extends StatelessWidget {
  final IdentificationResult result;
  final Animation<double> fadeAnimation;

  const InsectDetailCards({
    super.key,
    required this.result,
    required this.fadeAnimation,
  });

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: fadeAnimation,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),
            _buildQuickInfoGrid(),
            const SizedBox(height: 20),
            _buildDescriptionCard(),
            const SizedBox(height: 16),
            _buildCharacteristicsCard(),
            const SizedBox(height: 16),
            _buildTaxonomyCard(),
            const SizedBox(height: 16),
            _buildHabitatCard(),
            const SizedBox(height: 16),
            if (result.sizeInfo != null) ...[
              _buildSizeInfoCard(),
              const SizedBox(height: 16),
            ],
            if (result.impactOnOrganisms != null) ...[
              _buildImpactCard(),
              const SizedBox(height: 16),
            ],
            if (result.activeSeasons != null) ...[
              _buildActiveSeasonsCard(),
              const SizedBox(height: 16),
            ],
            if (result.controlPrevention != null) ...[
              _buildControlPreventionCard(),
              const SizedBox(height: 16),
            ],
            _buildSafetyCard(),
            const SizedBox(height: 16),
            if (result.conservationStatus != null ||
                result.ecologicalImportance != null) ...[
              _buildConservationCard(),
              const SizedBox(height: 16),
            ],
            _buildInterestingFactsCard(),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickInfoGrid() {
    return IntrinsicHeight(
      child: Row(
        children: [
          Expanded(
            child: _buildQuickInfoCard(
              Icons.home_rounded,
              'habitat'.tr,
              result.habitat,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildQuickInfoCard(
              Icons.straighten_rounded,
              'size'.tr,
              result.size,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildQuickInfoCard(
              Icons.restaurant_rounded,
              'diet'.tr,
              result.diet,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickInfoCard(IconData icon, String title, String value) {
    return _buildGlassCard(
      expand: true,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 24, color: AppTheme.primary),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppTheme.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 12,
              color: AppTheme.textSecondary,
              height: 1.3,
            ),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildDescriptionCard() {
    return _buildGlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCardTitle('description'.tr, Icons.description_rounded),
          const SizedBox(height: 16),
          Text(
            result.description,
            style: TextStyle(
              fontSize: 15,
              color: AppTheme.textPrimary,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCharacteristicsCard() {
    return _buildGlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCardTitle('characteristics'.tr, Icons.list_rounded),
          const SizedBox(height: 16),
          ...result.characteristics.map(
            (characteristic) => _buildCharacteristicItem(characteristic),
          ),
        ],
      ),
    );
  }

  Widget _buildCharacteristicItem(String characteristic) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.primary.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppTheme.primary.withValues(alpha: 0.1),
          width: 1,
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: AppTheme.primary,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              _translateCharacteristic(characteristic),
              style: AppTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.textPrimary,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTaxonomyCard() {
    return _buildGlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCardTitle('classification'.tr, Icons.category_rounded),
          const SizedBox(height: 16),
          _buildTaxonomyRow('scientific_name'.tr, result.scientificName),
          _buildTaxonomyRow('family'.tr, result.family ?? 'not_specified'.tr),
          _buildTaxonomyRow(
            'genus'.tr,
            result.genus ?? 'not_specified_masculine'.tr,
          ),
        ],
      ),
    );
  }

  Widget _buildTaxonomyRow(String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: AppTheme.textSecondary,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: TextStyle(fontSize: 13, color: AppTheme.textPrimary),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHabitatCard() {
    return _buildGlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCardTitle('habitat_distribution'.tr, Icons.public_rounded),
          const SizedBox(height: 16),
          _buildInfoRow('environment'.tr, result.habitat),
          _buildInfoRow('distribution'.tr, 'widely_distributed'.tr),
          _buildInfoRow('climate'.tr, 'temperate_zones'.tr),
        ],
      ),
    );
  }

  Widget _buildCardTitle(String title, IconData icon) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppTheme.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: AppTheme.primary, size: 20),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: AppTheme.textTheme.titleMedium?.copyWith(
            color: AppTheme.textPrimary,
            letterSpacing: -0.3,
          ),
        ),
      ],
    );
  }

  Widget _buildGlassCard({required Widget child, bool expand = false}) {
    return TweenAnimationBuilder<double>(
      duration: const Duration(milliseconds: 600),
      tween: Tween(begin: 0.0, end: 1.0),
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, 20 * (1 - value)),
          child: Opacity(opacity: value, child: child),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 4),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Container(
              padding: const EdgeInsets.all(20),
              height: expand ? double.infinity : null,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.6),
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: child,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xFF6B7280),
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 13, color: Color(0xFF374151)),
            ),
          ),
        ],
      ),
    );
  }

  /// Traduit les termes techniques dans les caractéristiques
  String _translateCharacteristic(String characteristic) {
    // Dictionnaire des termes techniques à traduire
    final Map<String, String> technicalTerms = {
      // Termes en anglais vers clés de traduction
      'Family': 'term_family'.tr,
      'Genus': 'term_genus'.tr,
      'Species': 'term_species'.tr,
      'Order': 'term_order'.tr,
      'Class': 'term_class'.tr,
      'Adult size': 'term_adult_size'.tr,
      'Larval size': 'term_larval_size'.tr,
      'Wingspan': 'term_wingspan'.tr,
      'Length': 'term_length'.tr,
      'Width': 'term_width'.tr,
      'Weight': 'term_weight'.tr,
      'Color': 'term_color'.tr,
      'Habitat': 'term_habitat'.tr,
      'Diet': 'term_diet'.tr,
      'Lifespan': 'term_lifespan'.tr,
      'Reproduction': 'term_reproduction'.tr,
      'Behavior': 'term_behavior'.tr,
      'Distribution': 'term_distribution'.tr,
      'Status': 'term_status'.tr,

      // Termes en français vers clés de traduction
      'Famille': 'term_family'.tr,
      'Genre': 'term_genus'.tr,
      'Espèce': 'term_species'.tr,
      'Ordre': 'term_order'.tr,
      'Classe': 'term_class'.tr,
      'Taille adulte': 'term_adult_size'.tr,
      'Taille larvaire': 'term_larval_size'.tr,
      'Envergure': 'term_wingspan'.tr,
      'Longueur': 'term_length'.tr,
      'Largeur': 'term_width'.tr,
      'Poids': 'term_weight'.tr,
      'Couleur': 'term_color'.tr,
      'Régime alimentaire': 'term_diet'.tr,
      'Durée de vie': 'term_lifespan'.tr,
      'Comportement': 'term_behavior'.tr,

      // Termes en espagnol vers clés de traduction
      'Familia': 'term_family'.tr,
      'Género': 'term_genus'.tr,
      'Especie': 'term_species'.tr,
      'Orden': 'term_order'.tr,
      'Clase': 'term_class'.tr,
      'Tamaño adulto': 'term_adult_size'.tr,
      'Tamaño larval': 'term_larval_size'.tr,
      'Envergadura': 'term_wingspan'.tr,
      'Longitud': 'term_length'.tr,
      'Ancho': 'term_width'.tr,
      'Peso': 'term_weight'.tr,
      'Dieta': 'term_diet'.tr,
      'Esperanza de vida': 'term_lifespan'.tr,
      'Comportamiento': 'term_behavior'.tr,
    };

    String translatedCharacteristic = characteristic;

    // Remplacer chaque terme technique trouvé
    technicalTerms.forEach((originalTerm, translatedTerm) {
      // Remplacer le terme au début de la phrase (avec :)
      if (translatedCharacteristic.startsWith('$originalTerm:')) {
        translatedCharacteristic = translatedCharacteristic.replaceFirst(
          '$originalTerm:',
          '$translatedTerm:',
        );
      }
      // Remplacer le terme au début de la phrase (sans :)
      else if (translatedCharacteristic.startsWith('$originalTerm ')) {
        translatedCharacteristic = translatedCharacteristic.replaceFirst(
          '$originalTerm ',
          '$translatedTerm ',
        );
      }
      // Remplacer le terme exact
      else if (translatedCharacteristic == originalTerm) {
        translatedCharacteristic = translatedTerm;
      }
    });

    return translatedCharacteristic;
  }

  Widget _buildSizeInfoCard() {
    final sizeInfo = result.sizeInfo!;
    return _buildGlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCardTitle(
            'size_at_different_ages'.tr,
            Icons.straighten_rounded,
          ),
          const SizedBox(height: 16),
          if (sizeInfo.larvaSize.isNotEmpty)
            _buildInfoRow('larva'.tr, sizeInfo.larvaSize),
          if (sizeInfo.eggSize.isNotEmpty)
            _buildInfoRow('juvenile'.tr, sizeInfo.eggSize),
          if (sizeInfo.adultSize.isNotEmpty)
            _buildInfoRow('adult'.tr, sizeInfo.adultSize),
        ],
      ),
    );
  }

  Widget _buildImpactCard() {
    final impact = result.impactOnOrganisms!;
    return _buildGlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCardTitle('impact_on_organisms'.tr, Icons.eco_rounded),
          const SizedBox(height: 16),
          if (impact.impactOnHumans.healthImpact.isNotEmpty)
            _buildInfoRow('humans'.tr, impact.impactOnHumans.healthImpact),
          if (impact.impactOnAnimals.ecosystemServices.isNotEmpty)
            _buildInfoRow(
              'animals'.tr,
              impact.impactOnAnimals.ecosystemServices,
            ),
          if (impact.impactOnInsects.competition.isNotEmpty)
            _buildInfoRow('insects'.tr, impact.impactOnInsects.competition),
        ],
      ),
    );
  }

  Widget _buildActiveSeasonsCard() {
    final seasons = result.activeSeasons!;
    return _buildGlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCardTitle('active_seasons'.tr, Icons.calendar_month_rounded),
          const SizedBox(height: 16),
          if (seasons.peakActivity.isNotEmpty)
            _buildInfoRow('Peak Activity', seasons.peakActivity),
          if (seasons.breedingSeason.isNotEmpty)
            _buildInfoRow('Breeding Season', seasons.breedingSeason),
          if (seasons.hibernation.isNotEmpty)
            _buildInfoRow('Hibernation', seasons.hibernation),
        ],
      ),
    );
  }

  Widget _buildControlPreventionCard() {
    final controlPrevention = result.controlPrevention!;
    return _buildGlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCardTitle('control_methods'.tr, Icons.shield_rounded),
          const SizedBox(height: 16),
          if (controlPrevention.controlMethods.isNotEmpty) ...[
            Text(
              'control_methods'.tr,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppTheme.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            ...controlPrevention.controlMethods.map(
              (method) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  '• $method',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppTheme.textPrimary,
                    height: 1.5,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
          if (controlPrevention.preventionMethods.isNotEmpty) ...[
            Text(
              'prevention'.tr,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppTheme.textSecondary,
              ),
            ),
            const SizedBox(height: 8),
            ...controlPrevention.preventionMethods.map(
              (method) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  '• $method',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppTheme.textPrimary,
                    height: 1.5,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSafetyCard() {
    final isDangerous = result.isDangerous;
    return _buildGlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCardTitle(
            'safety'.tr,
            isDangerous ? Icons.warning_rounded : Icons.check_circle_rounded,
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: (isDangerous ? AppTheme.error : AppTheme.primary)
                  .withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: (isDangerous ? AppTheme.error : AppTheme.primary)
                    .withValues(alpha: 0.2),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  isDangerous
                      ? Icons.warning_rounded
                      : Icons.check_circle_rounded,
                  color: isDangerous ? AppTheme.error : AppTheme.primary,
                  size: 24,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isDangerous
                            ? 'potentially_dangerous'.tr
                            : 'harmless'.tr,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: isDangerous
                              ? AppTheme.error
                              : AppTheme.primary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        isDangerous
                            ? 'avoid_direct_contact'.tr
                            : 'safe_observation'.tr,
                        style: TextStyle(
                          fontSize: 13,
                          color: AppTheme.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInterestingFactsCard() {
    final facts =
        result.interestingFacts ??
        [
          'default_fact_ecosystem'.tr,
          'default_fact_biodiversity'.tr,
          'default_fact_balance'.tr,
        ];

    return _buildGlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCardTitle('interesting_facts'.tr, Icons.lightbulb_rounded),
          const SizedBox(height: 16),
          ...facts.map((fact) => _buildFactItem(fact)),
        ],
      ),
    );
  }

  Widget _buildFactItem(String fact) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppTheme.primary.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.auto_awesome_rounded, color: AppTheme.primary, size: 16),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              fact,
              style: AppTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.textPrimary,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildConservationCard() {
    return _buildGlassCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildCardTitle('conservation_status'.tr, Icons.nature_rounded),
          const SizedBox(height: 16),
          if (result.conservationStatus != null)
            _buildInfoRow('conservation_status'.tr, result.conservationStatus!),
          if (result.ecologicalImportance != null)
            _buildInfoRow(
              'ecological_importance'.tr,
              result.ecologicalImportance!,
            ),
        ],
      ),
    );
  }
}

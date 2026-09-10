import 'package:flutter/material.dart';

/// Renders a beautiful botanical illustration offline with lush organic gradients
class BotanicalIllustration extends StatelessWidget {
  final String iconType;
  final double size;
  final bool hasBackground;

  const BotanicalIllustration({
    super.key,
    required this.iconType,
    this.size = 64.0,
    this.hasBackground = true,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final (primaryColor, accentColor, iconData) = switch (iconType) {
      'snake_plant' => (
        const Color(0xFF2D6A4F),
        const Color(0xFF74C69D),
        Icons.vertical_align_top_rounded,
      ),
      'pothos' => (
        const Color(0xFF40916C),
        const Color(0xFFB7E4C7),
        Icons.spa_rounded,
      ),
      'monstera' => (
        const Color(0xFF1B4332),
        const Color(0xFF52B788),
        Icons.filter_vintage_rounded,
      ),
      'zz_plant' => (
        const Color(0xFF081C15),
        const Color(0xFF40916C),
        Icons.park_rounded,
      ),
      'peace_lily' => (
        const Color(0xFF2D6A4F),
        const Color(0xFFF8F9FA),
        Icons.local_florist_rounded,
      ),
      'spider_plant' => (
        const Color(0xFF52B788),
        const Color(0xFFD8F3DC),
        Icons.grass_rounded,
      ),
      'fiddle_fig' => (
        const Color(0xFF1B4332),
        const Color(0xFF74C69D),
        Icons.nature_rounded,
      ),
      'aloe_vera' => (
        const Color(0xFF40916C),
        const Color(0xFF95D5B2),
        Icons.eco_rounded,
      ),
      'rubber_tree' => (
        const Color(0xFF2B2D42),
        const Color(0xFF52B788),
        Icons.nature_people_rounded,
      ),
      'jade_plant' => (
        const Color(0xFF386641),
        const Color(0xFFA7C957),
        Icons.yard_rounded,
      ),
      'boston_fern' => (
        const Color(0xFF2D6A4F),
        const Color(0xFF95D5B2),
        Icons.forest_rounded,
      ),
      'calathea' => (
        const Color(0xFF1B4332),
        const Color(0xFFB7E4C7),
        Icons.palette_rounded,
      ),
      'pilea' => (
        const Color(0xFF40916C),
        const Color(0xFFD8F3DC),
        Icons.circle_outlined,
      ),
      'areca_palm' => (
        const Color(0xFF2D6A4F),
        const Color(0xFF74C69D),
        Icons.beach_access_rounded,
      ),
      'aspidistra' => (
        const Color(0xFF1B4332),
        const Color(0xFF52B788),
        Icons.layers_rounded,
      ),
      'philodendron' => (
        const Color(0xFF40916C),
        const Color(0xFF95D5B2),
        Icons.favorite_rounded,
      ),
      'haworthia' => (
        const Color(0xFF2D6A4F),
        const Color(0xFFE9D8A6),
        Icons.change_history_rounded,
      ),
      'string_of_pearls' => (
        const Color(0xFF40916C),
        const Color(0xFFB7E4C7),
        Icons.grain_rounded,
      ),
      'english_ivy' => (
        const Color(0xFF1B4332),
        const Color(0xFF74C69D),
        Icons.polyline_rounded,
      ),
      'bird_of_paradise' => (
        const Color(0xFFE76F51),
        const Color(0xFFF4A261),
        Icons.wb_sunny_rounded,
      ),
      'anthurium' => (
        const Color(0xFFE63946),
        const Color(0xFFFFB4A2),
        Icons.favorite_rounded,
      ),
      'aglaonema' => (
        const Color(0xFF2D6A4F),
        const Color(0xFFE0E1DD),
        Icons.auto_awesome_rounded,
      ),
      'caladium' => (
        const Color(0xFFD81159),
        const Color(0xFFFFCAD4),
        Icons.filter_vintage_rounded,
      ),
      'peperomia' => (
        const Color(0xFF2D6A4F),
        const Color(0xFF74C69D),
        Icons.radio_button_checked_rounded,
      ),
      'dracaena' => (
        const Color(0xFF9B2226),
        const Color(0xFFE9D8A6),
        Icons.nature_rounded,
      ),
      'croton' => (
        const Color(0xFFCA6702),
        const Color(0xFFEE9B00),
        Icons.local_florist_rounded,
      ),
      'ponytail_palm' => (
        const Color(0xFF588157),
        const Color(0xFFA3B18A),
        Icons.air_rounded,
      ),
      'birds_nest_fern' => (
        const Color(0xFF386641),
        const Color(0xFFB7E4C7),
        Icons.waves_rounded,
      ),
      'alocasia' => (
        const Color(0xFF1B4332),
        const Color(0xFF52B788),
        Icons.shield_rounded,
      ),
      'string_of_hearts' => (
        const Color(0xFFB56576),
        const Color(0xFFE56B6F),
        Icons.favorite_border_rounded,
      ),
      'money_tree' => (
        const Color(0xFF2D6A4F),
        const Color(0xFF52B788),
        Icons.park_rounded,
      ),
      'begonia' => (
        const Color(0xFF6B2D5C),
        const Color(0xFFF08080),
        Icons.grain_rounded,
      ),
      'syngonium' => (
        const Color(0xFF40916C),
        const Color(0xFFB7E4C7),
        Icons.navigation_rounded,
      ),
      'orchid' => (
        const Color(0xFF8338EC),
        const Color(0xFFFFCAD4),
        Icons.local_florist_rounded,
      ),
      'maranta' => (
        const Color(0xFFD62828),
        const Color(0xFF52B788),
        Icons.wb_twilight_rounded,
      ),
      'african_violet' => (
        const Color(0xFF7209B7),
        const Color(0xFFC77DFF),
        Icons.circle_rounded,
      ),
      'ficus_tree' => (
        const Color(0xFF1B4332),
        const Color(0xFF74C69D),
        Icons.nature_rounded,
      ),
      'schefflera' => (
        const Color(0xFF2D6A4F),
        const Color(0xFF95D5B2),
        Icons.umbrella_rounded,
      ),
      'succulent_hanging' => (
        const Color(0xFF52B788),
        const Color(0xFFD8F3DC),
        Icons.format_line_spacing_rounded,
      ),
      'hoya_heart' => (
        const Color(0xFF2D6A4F),
        const Color(0xFF95D5B2),
        Icons.favorite_rounded,
      ),
      'tradescantia' => (
        const Color(0xFF7209B7),
        const Color(0xFFD8F3DC),
        Icons.view_headline_rounded,
      ),
      'bromeliad' => (
        const Color(0xFFE63946),
        const Color(0xFFFFD166),
        Icons.whatshot_rounded,
      ),
      'cactus_flower' => (
        const Color(0xFFF72585),
        const Color(0xFF74C69D),
        Icons.flare_rounded,
      ),
      'fishbone_cactus' => (
        const Color(0xFF2D6A4F),
        const Color(0xFF74C69D),
        Icons.timeline_rounded,
      ),
      'parlor_palm' => (
        const Color(0xFF2D6A4F),
        const Color(0xFF52B788),
        Icons.grass_rounded,
      ),
      _ => (
        const Color(0xFF2D6A4F),
        const Color(0xFF74C69D),
        Icons.eco_rounded,
      ),
    };

    final content = Center(
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background soft leaf glow
          Icon(
            Icons.eco_rounded,
            size: size * 0.75,
            color: accentColor.withValues(alpha: isDark ? 0.25 : 0.4),
          ),
          // Main botanical glyph
          Icon(
            iconData,
            size: size * 0.48,
            color: isDark ? accentColor : primaryColor,
          ),
        ],
      ),
    );

    if (!hasBackground) {
      return SizedBox(width: size, height: size, child: content);
    }

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [const Color(0xFF16251D), const Color(0xFF0F1A14)]
              : [const Color(0xFFE8F5EE), const Color(0xFFD8EFE2)],
        ),
        border: Border.all(
          color: isDark ? const Color(0xFF263D30) : const Color(0xFFC3E4D0),
          width: 1.5,
        ),
      ),
      child: content,
    );
  }
}

import 'package:material_ui/material_ui.dart';

class HeritageTopic {
  const HeritageTopic({
    required this.category,
    required this.title,
    required this.summary,
    required this.details,
    required this.keyFacts,
    required this.icon,
    required this.duration,
  });

  final String category;
  final String title;
  final String summary;
  final String details;
  final List<String> keyFacts;
  final IconData icon;
  final String duration;
}

abstract final class HeritageContent {
  static const List<HeritageTopic> topics = [
    HeritageTopic(
      category: 'Ancient Marketplaces',
      title: 'The Birth of Ancient Bazaars',
      summary: 'How town squares and crossroads evolved into thriving trade centers.',
      details:
          'Ancient marketplaces emerged along fertile river valleys, caravan crossroads, and coastal ports. '
          'Beyond buying and selling, they served as civic centers where travelers exchanged news, languages, '
          'crafts, and cultural traditions. Covered arcades and courtyards sheltered merchants and shoppers '
          'from harsh sun and monsoon rains.',
      keyFacts: [
        'Agoras, souks, and bazaars anchored city life for millennia.',
        'Markets often clustered stalls by craft—spices, textiles, pottery, and metalwork.',
        'Weights and measures were supervised by local market officials for fairness.',
      ],
      icon: Icons.account_balance_rounded,
      duration: '5 min',
    ),
    HeritageTopic(
      category: 'Traditional Indian Markets',
      title: 'Haats, Mandis & Heritage Bazaars',
      summary: 'From weekly village haats to centuries-old royal city bazaars.',
      details:
          'India’s traditional market network spans weekly rural haats, wholesale agricultural mandis, '
          'and iconic urban bazaars such as Chandni Chowk, Johari Bazaar, and Laad Bazaar. Each region '
          'developed its own rhythm, architecture, and specialty goods shaped by climate, festivals, and '
          'local guilds.',
      keyFacts: [
        'Haats rotate weekly across neighboring villages for farm produce and essentials.',
        'Johari Bazaar in Jaipur is famed for gemstones and traditional kundan jewelry.',
        'Seasonal festival fairs turned regional markets into major cultural gatherings.',
      ],
      icon: Icons.temple_hindu_rounded,
      duration: '6 min',
    ),
    HeritageTopic(
      category: 'Traders',
      title: 'Caravans, Guilds & Merchant Communities',
      summary: 'The skilled merchants and shrenis who connected distant regions.',
      details:
          'Historically, traders organized themselves into guilds (shrenis) that set quality standards, '
          'shared risk on long journeys, and maintained rest houses (sarais) along major roads. '
          'Both overland caravans and monsoon-powered maritime fleets linked Indian ports to Central Asia, '
          'the Middle East, East Africa, and Southeast Asia.',
      keyFacts: [
        'Shrenis acted as craft associations, training centers, and credit networks.',
        'Sarais provided water, shelter, and safe storage for traveling caravans.',
        'Coastal traders timed voyages with seasonal southwest and northeast monsoon winds.',
      ],
      icon: Icons.groups_rounded,
      duration: '5 min',
    ),
    HeritageTopic(
      category: 'Products',
      title: 'Spices, Silks & Artisan Treasures',
      summary: 'The prized goods that traveled across ancient land and sea routes.',
      details:
          'Historic Indian markets were celebrated worldwide for black pepper, cardamom, saffron, and indigo, '
          'alongside finely woven muslin, Banarasi and Kanchipuram silks, sandalwood, brassware, and precious stones. '
          'Every product carried the skill of regional farmers, weavers, dyers, and metalsmiths.',
      keyFacts: [
        'Black pepper was once so valuable it was nicknamed "black gold".',
        'Cotton muslin and natural indigo dyes were among India’s most sought-after exports.',
        'Handcrafted brass lamps, bangles, and terracotta pottery supplied everyday households.',
      ],
      icon: Icons.inventory_2_rounded,
      duration: '6 min',
    ),
    HeritageTopic(
      category: 'Historical Trading Methods',
      title: 'Barter, Hundis & Early Coinage',
      summary: 'How merchants traded before modern banking and digital payments.',
      details:
          'Early exchange relied on direct barter of grain, salt, cloth, and livestock. Over time, '
          'standardized punch-marked coins simplified long-distance pricing, and Indian merchants pioneered '
          'the hundi—a written credit instrument allowing travelers to deposit money in one city and '
          'safely withdraw it in another.',
      keyFacts: [
        'Barter thrived in local haats where goods were traded by mutual need.',
        'Cowrie shells and punch-marked silver coins helped bridge regional trade.',
        'Hundis worked as trusted bills of exchange across distant trading cities.',
      ],
      icon: Icons.handshake_rounded,
      duration: '7 min',
    ),
  ];
}

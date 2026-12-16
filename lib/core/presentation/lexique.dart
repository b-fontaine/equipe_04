/// Libellés du monde proposés pour CendrePass, à valider par l'équipe.
/// Les règles métier utilisent les codes, jamais ces textes.
abstract final class Lexique {
  static const nomComptoir = 'CendrePass – Le Comptoir des Trois Lunes';
  static const devise = 'Trois lunes, une seule justice.';

  static const nomsRangs = {
    1: 'Veilleur de gué',
    2: 'Porte-brume',
    3: 'Trace-cendre',
    4: 'Vigie des marches',
    5: 'Gardien des trois lunes',
  };

  static const nomsVoies = {
    'veneur': 'Veneur',
    'pisteur': 'Pisteur',
    'lanternier': 'Lanternier',
    'heraut': 'Héraut',
  };

  static const nomsNatures = {
    'bete': 'Bête',
    'terrain': 'Terrain',
    'mirage': 'Mirage',
    'faction': 'Faction',
  };

  static const nomsIssues = {
    'tenue': 'Passage tenu',
    'rompue': 'Passage rompu',
    'tenue_pleine_lune': 'Passage tenu — pleine cendrelune',
    'rompue_lune_noire': 'Passage rompu — lune noire',
  };

  static const syllabesDebut = [
    'Vey',
    'Sor',
    'Tal',
    'Orve',
    'Nacre',
    'Brume',
    'Cend',
    'Drel',
  ];
  static const syllabesFin = [
    'ran',
    'nel',
    'van',
    'dre',
    'combe',
    'lune',
    'vail',
    'siel',
  ];

  static const titresRoutes = [
    'Gué de Veyrande',
    'Corniche des Griffe-Suie',
    'Sentier des Lanternes Éteintes',
    'Péage des Bornes',
    'Dalles de Sornel',
    'Col du Souffle Court',
    'Bourbier de Verre',
    'Pont des Veilleurs',
    'Écho de Brumecol',
    'Chemin des Passe-Cordes',
    'Haute Piste de Talvendre',
    'Vallée des Reflets',
    'Tunnel de Suie',
    'Gué des Trois Croissants',
    'Marais de Nacrecombe',
    'Passage de la Lanterne Basse',
    'Côte des Roches Fendues',
    'Falaise de Veyrande',
    'Porte de Sornel',
    'Lisière des Griffe-Suie',
    'Relais des Bornes',
    'Piste de la Cendre Fine',
    'Pont de Talvendre',
    'Bassin des Fausses Lumières',
    'Lacets de Brumecol',
    'Sentier de la Pierre Noyée',
    'Traverse d’Orvecendre',
    'Porte des Veilleurs d’Ardoise',
    'Chemin de Nacrecombe',
    'Dernier Gué des Marches',
  ];
}

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) =>
      Localizations.of<FFLocalizations>(context, FFLocalizations)!;

  static List<String> languages() => ['fr', 'sw', 'ln'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.toString();
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) =>
      (kTranslationsMap[key] ?? {})[locale.toString()] ?? '';

  String getVariableText({
    String? frText = '',
    String? swText = '',
    String? lnText = '',
  }) =>
      [frText, swText, lnText][languageIndex] ?? '';

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) => language.contains('_')
    ? Locale.fromSubtags(
        languageCode: language.split('_').first,
        scriptCode: language.split('_').last,
      )
    : Locale(language);

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // HomePage
  {
    'an03398l': {
      'fr': 'Kivu Weza Agri',
      'ln': 'Weza bilanga',
      'sw': 'Weza kilimo',
    },
    '4bukw1ln': {
      'fr': '🟡 Scanner une Plante',
      'ln': 'Scan ya Molona moko',
      'sw': 'Changanua Kiwanda',
    },
    '3dh1v7f4': {
      'fr':
          'Prendre une photo 🌱 pour recevoir : ✏️ la maladie de la plante, 🎯des suggestions de traitement pratique, écologique et disponible localement ',
      'ln':
          'Kanga foto 🌱 mpo na kozwa :\n✏️ maladi ya elona,\n🎯 makanisi ya lisalisi ya malamu, oyo ebebisaka te zinga-zinga mpe ezwamaka na pete na esika na yo',
      'sw':
          'Piga picha 🌱 ili upokee :\n✏️ ugonjwa wa mmea,\n🎯 mapendekezo ya matibabu ya vitendo, rafiki kwa mazingira na yanayopatikana kwa urahisi katika eneo lako.',
    },
    '2rbp80yi': {
      'fr': '🟢 Diagnostic Éco (Déchets)',
      'ln': 'Botali bosoto',
      'sw': 'Uchunguzi wa Mazingira (Taka)',
    },
    'ltevs0nr': {
      'fr':
          'Prendre une photo pour recevoir : 👉 la nature du déchet, 👉 comment le valoriser économiquement, 👉 risque qu’il représente sur l’environnement 👉 potentiels lieux de reproduction des moustiques et 👉 plusieurs autres conseils.',
      'ln':
          'Kanga foto mpo na kozwa :\n📦 lolenge ya bosoto ya bilanga,\n💡 ndenge ya kosalela yango mpo na kozwa litomba ya mbongo,\n✨ mpe batoli mosusu ebele',
      'sw':
          'Piga picha ili upokee :\n📦 aina ya taka,\n💡 jinsi ya kuitumia kwa manufaa ya kiuchumi,\n✨ pamoja na ushauri mwingine mbalimbali.',
    },
    'pk0s6jic': {
      'fr': 'Ajouter une parcelle',
      'ln': '',
      'sw': '',
    },
    '2y0jp5l6': {
      'fr': 'Suivi satellite. Suivez vos cultures',
      'ln': '',
      'sw': '',
    },
    'nvls33mh': {
      'fr': 'Scanner',
      'ln': 'Scan na yango',
      'sw': 'Skana',
    },
  },
  // PlanificateurClimatique
  {
    '34tuoa1h': {
      'fr': 'Planificateur Climatique',
      'ln': 'Kalandriye ya mimeseno',
      'sw': 'Kalenda ya Utamaduni',
    },
    'unlnr0q5': {
      'fr': '🌡️Recommandations de travail',
      'ln': '',
      'sw': '',
    },
    '4swsv1i6': {
      'fr': 'Boire au moins 250 ml d\'eau toutes les 30 min',
      'ln': '',
      'sw': '',
    },
    '442omw6q': {
      'fr': 'Consignes de Santé & Sécurité',
      'ln': '',
      'sw': '',
    },
    '04oaf066': {
      'fr': 'Hydratation régulière',
      'ln': '',
      'sw': '',
    },
    'zin5ccr2': {
      'fr':
          'Boire au moins 250 ml d\'eau toutes les 30 min, même sans sensation de soif',
      'ln': '',
      'sw': '',
    },
    'fvsxnbry': {
      'fr': 'Pauses à l\'ombre',
      'ln': '',
      'sw': '',
    },
    'uil9jlhc': {
      'fr':
          'Faites des pauses de 10 min à l\'ombre toutes les heures en cas de forte chaleur',
      'ln': '',
      'sw': '',
    },
    'jozbowzi': {
      'fr': 'Signes d\'alerte',
      'ln': '',
      'sw': '',
    },
    '6467gby1': {
      'fr':
          'Vertiges, maux de tête ou nausées ? Arrêtez immédiatement le travail et buvez de l\'eau à l\'ombre',
      'ln': '',
      'sw': '',
    },
    'kruugqyj': {
      'fr': 'Planification des cultures',
      'ln': '',
      'sw': '',
    },
    'xixrdo7t': {
      'fr': '🥔 Pomme de terre',
      'ln': '🥔 Lititi ya mabele',
      'sw': '🥔 Biazi',
    },
    'bty5jbuw': {
      'fr':
          'Saison A : Semis de mi-septembre à octobre. Récolte après 3 à 4 mois',
      'ln':
          'Eleko A : Kolona kobanda na katikati ya sanza ya libwa kino sanza ya zomi. Buka mbuma sima ya sanza misato kino minei',
      'sw':
          'Msimu A: Kupanda kutoka katikati ya mwezi wa tisa hadi mwezi ya kumi. Vuna baada ya miezi tatu hadi ine.',
    },
    'z6f70vg8': {
      'fr': '🌱 Semis',
      'ln': '🌱 Kolona',
      'sw': '🌱 Kupanda',
    },
    '9e6elfn6': {
      'fr': '🧼 Sarclage',
      'ln': '🧼 Kokata matiti mabe',
      'sw': '🧼 Kupalilia',
    },
    'cbvtwqvo': {
      'fr': '🧺 Récolte',
      'ln': '🧺 Kobuka mbuma',
      'sw': '🧺 Kuvuna',
    },
    'vg64ey4x': {
      'fr': '🌱 Haricot',
      'ln': '🌱 Madesu',
      'sw': '🌱 Maharage',
    },
    'laly7s3g': {
      'fr':
          'Saison A : Semis en septembre. Désherbage après 2 semaines. Récolte en décembre',
      'ln':
          'Eleko A : Kolona na sanza ya libwa Longola matiti mabe sima ya baposo mibale. Buka mbuma na sanza ya zomi na mibale\n',
      'sw':
          'Msimu A: Panda mwezi wa tisa. Palilia baada ya wiki mbili. Mavuno mnamo mwezi ya kumi na mbili',
    },
    'ooi9pduw': {
      'fr': '🌱 Semis',
      'ln': '🌱 Kolona',
      'sw': '🌱 Kupanda',
    },
    '39o186d7': {
      'fr': '🧼 Sarclage',
      'ln': '🧼 Kokata matiti mabe',
      'sw': '🧼 Kupalilia',
    },
    'o0ndm43v': {
      'fr': '🧺 Récolte',
      'ln': '🧺 Kobuka mbuma',
      'sw': '🧺 Kuvuna',
    },
    'fygvjq3e': {
      'fr': '🌽 Maïs',
      'ln': '🌽 Masangu',
      'sw': '🌽 Muhindi',
    },
    'zspvdkue': {
      'fr':
          'Saison A : Semis de mi-septembre à octobre. Premier sarclage après 3 semaines. Récolte en février',
      'ln':
          'Eleko A : Kolona kobanda na katikati ya sanza ya libwa kino sanza ya zomi. Longola matiti mabe mpo na mbala ya liboso sima ya baposo misato. Buka mbuma na sanza ya mibale',
      'sw':
          'Msimu A : Kupanda katikati ya mwezi wa tisa hadi mwezi wa kumi. Palizi ya kwanza baada ya wiki tatu. Kuvuna mwezi wa pili',
    },
    '00hhtklq': {
      'fr': '🌱 Semis',
      'ln': '🌱 Kolona',
      'sw': '🌱 Kupanda',
    },
    '1q9i3fyb': {
      'fr': '🧼 Sarclage',
      'ln': '🧼 Kokata matiti mabe',
      'sw': '🧼 Kupalilia',
    },
    'n0ldzc6j': {
      'fr': '🧺 Récolte',
      'ln': '🧺 Kobuka mbuma',
      'sw': '🧺 Kuvuna',
    },
    'kmgcysl3': {
      'fr': 'Calendrier',
      'ln': 'Kalandriye',
      'sw': 'kalenda',
    },
  },
  // weather_page
  {
    '0t3hyvef': {
      'fr': 'Météo Agricole et Sanitaire',
      'ln': 'Météo ya Bilanga',
      'sw': 'Hali ya hewa ya Kilimo',
    },
    '45ptnxn5': {
      'fr': 'Nord-Kivu, Goma',
      'ln': 'Nord-Kivu, Goma',
      'sw': 'Nord-Kivu, Goma',
    },
    '68svseuq': {
      'fr':
          '✅ Pour le moment les conditions météo sont favorables à Goma et ses environs. Il n’y a pas d’alerte météo aujourd’hui',
      'ln': '',
      'sw': '',
    },
    'o50vlbfs': {
      'fr': 'Risque Paludisme & Moustiques',
      'ln': '',
      'sw': '',
    },
    'vt0tgt8m': {
      'fr':
          'Humidité moyenne et températures favorables : dormez sous moustiquaire et évitez les eaux stagnantes autour du domicile',
      'ln': '',
      'sw': '',
    },
    'rbokmd9v': {
      'fr': 'Demain',
      'ln': 'Mwa yambo',
      'sw': 'Jumatatu',
    },
    'gbkm50dv': {
      'fr': '16°',
      'ln': '16°',
      'sw': '16°',
    },
    '8pe5ccft': {
      'fr': 'Humidité idéale pour les semis',
      'ln': 'Moyi ya mabele oyo ebongi mpo na boloni',
      'sw': 'Unyevu bora kwa kupanda mbegu',
    },
    '84hmjloe': {
      'fr': 'Bon moment pour pulvériser',
      'ln': 'Mipepe ya pete. Tango malamu ya ko pulvériser.',
      'sw': 'Upepo mwepesi. Wakati mzuri wa kunyunyizia dawa.',
    },
    '9nnwxobi': {
      'fr': 'Moyen',
      'ln': 'Likolo',
      'sw': 'Yulu',
    },
    'f0d7j49r': {
      'fr': 'Protégez les jeunes pousses',
      'ln': 'Mwanga wa jua wenye nguvu. Kulinda shina vijana.',
      'sw': 'Mwanga wa jua wenye nguvu. Kulinda shina vijana.',
    },
    'x78axzos': {
      'fr': 'Météo',
      'ln': 'Météo',
      'sw': 'Hali ya hewa',
    },
  },
  // page_leons
  {
    '8wmj6ewu': {
      'fr': 'Leçons Agricoles et Sanitaire',
      'ln': 'Sango ya Bilanga',
      'sw': 'Ilani za Kilimo',
    },
    '0casqsyw': {
      'fr': ' 📜 Leçon 1 : Réussir la culture de la pomme de terre',
      'ln':
          'Mbula ya makasi ekonoka lobi na mpokwa. Batela bilona na bino mpe bofungola banzela ya mai',
      'sw':
          'Mvula kubwa inatarajiwa kesho alasiri. Linda mimea yako na usafishe mifereji ya maji',
    },
    'iuc0zwku': {
      'fr': ' 📜 Leçon 2 : Réussir la culture du maïs ',
      'ln':
          'Bamonisi banyama mabe (ngalanga) na bilanga ya pembeni. Botala nse ya nkasa ya masangu mikolo nionso na tongo',
      'sw':
          'Viwavi wameripotiwa kwenye mashamba ya jirani. Kagua chini ya majani ya mahindi kila asubuhi',
    },
    'sux3petv': {
      'fr': ' 📜 Leçon 3 : Réussir la culture des haricots ',
      'ln':
          'Bamonisi banyama mabe (ngalanga) na bilanga ya pembeni. Botala nse ya nkasa ya masangu mikolo nionso na tongo',
      'sw':
          'Viwavi wameripotiwa kwenye mashamba ya jirani. Kagua chini ya majani ya mahindi kila asubuhi',
    },
    'zcdcm259': {
      'fr': ' 📜 Leçon 4 : Réussir la culture du Manioc ',
      'ln':
          'Bamonisi banyama mabe (ngalanga) na bilanga ya pembeni. Botala nse ya nkasa ya masangu mikolo nionso na tongo',
      'sw':
          'Viwavi wameripotiwa kwenye mashamba ya jirani. Kagua chini ya majani ya mahindi kila asubuhi',
    },
    '1s1tww3d': {
      'fr': ' 📜 Leçon 4 : Réussir la culture du Manioc ',
      'ln':
          'Bamonisi banyama mabe (ngalanga) na bilanga ya pembeni. Botala nse ya nkasa ya masangu mikolo nionso na tongo',
      'sw':
          'Viwavi wameripotiwa kwenye mashamba ya jirani. Kagua chini ya majani ya mahindi kila asubuhi',
    },
    'rlw2nubu': {
      'fr': 'Experts',
      'ln': 'Moto ya mayele',
      'sw': 'Mtaalam',
    },
  },
  // ProfilePage
  {
    'umb1cthn': {
      'fr': 'Producteur agricole',
      'ln': '',
      'sw': '',
    },
    'hxpop992': {
      'fr': 'Modifier le profil',
      'ln': '',
      'sw': '',
    },
    'fht77orw': {
      'fr': 'Mes parcelles enregistrées',
      'ln': '',
      'sw': '',
    },
    'rnbmpzdk': {
      'fr': 'Retour à l\'accueil',
      'ln': '',
      'sw': '',
    },
    'if5gxawt': {
      'fr': 'Se déconnecter',
      'ln': '',
      'sw': '',
    },
    'nmqll3p2': {
      'fr': 'Mon profil',
      'ln': '',
      'sw': '',
    },
    'pxov6wvx': {
      'fr': 'Home',
      'ln': '',
      'sw': '',
    },
  },
  // ResultPlanPage
  {
    'dfn3tlyt': {
      'fr': 'Voici le Diagnostic',
      'ln': '',
      'sw': '',
    },
    '7oymnxao': {
      'fr': 'Contacter un expert pour soigner votre plante',
      'ln': '',
      'sw': '',
    },
    '37j0wfnm': {
      'fr': 'Mettre les suggestions de traitement pratique',
      'ln': '',
      'sw': '',
    },
    'jm6f52k8': {
      'fr': 'Retour à la page d’accueil',
      'ln': '',
      'sw': '',
    },
    'rhx51k5e': {
      'fr': 'ResultPlanPage',
      'ln': '',
      'sw': '',
    },
    'ssgz0qip': {
      'fr': 'Home',
      'ln': '',
      'sw': '',
    },
  },
  // ResultEconPage
  {
    'qylm7wh6': {
      'fr': 'Voici le Diagnostic',
      'ln': '',
      'sw': '',
    },
    'q8n7ay74': {
      'fr': 'Trouver un acheteur ou un centre de recyclage',
      'ln': '',
      'sw': '',
    },
    'bnutfgz4': {
      'fr': 'Découvrir des astuces de compostage',
      'ln': '',
      'sw': '',
    },
    'qp6c2qy6': {
      'fr': 'Signaler un flaque d\'eau dans votre quartier',
      'ln': '',
      'sw': '',
    },
    'ovt3k22d': {
      'fr': 'Retour à la page d’accueil',
      'ln': '',
      'sw': '',
    },
    'xalfvcs0': {
      'fr': 'ResultEconPage',
      'ln': '',
      'sw': '',
    },
    'qka85k0q': {
      'fr': 'Home',
      'ln': '',
      'sw': '',
    },
  },
  // ContactPage
  {
    'we93owsf': {
      'fr': 'Laisser nous un message',
      'ln': '',
      'sw': '',
    },
    'e50j2xqg': {
      'fr': 'Nom complet',
      'ln': '',
      'sw': '',
    },
    'zdwimeli': {
      'fr': 'E-mail',
      'ln': '',
      'sw': '',
    },
    'mbrfbnrh': {
      'fr': 'Votre message....',
      'ln': '',
      'sw': '',
    },
    '8lir7pqg': {
      'fr': 'Envoyer le message',
      'ln': '',
      'sw': '',
    },
    '5rk214j6': {
      'fr': 'Discuter sur WhatsApp',
      'ln': '',
      'sw': '',
    },
    'm7cwez4k': {
      'fr': 'Contactez-nous',
      'ln': '',
      'sw': '',
    },
    'pws3nfso': {
      'fr': 'Home',
      'ln': '',
      'sw': '',
    },
  },
  // AboutPage
  {
    'smroyidh': {
      'fr': 'Scanner de Plantes',
      'ln': '',
      'sw': '',
    },
    'lg87x72d': {
      'fr':
          '​Cette fonctionnalité utilise la caméra du phone pour analyser l\'état de santé de vos cultures. C\'est un véritable médecin des plantes de poche. Face à une feuille jaunie, des taches suspectes ou une présence d\'insectes, l\'agriculteur prend une photo. L\'application identifie immédiatement la maladie et fournit un résultat clair.',
      'ln': '',
      'sw': '',
    },
    '5ivkiiuh': {
      'fr': 'Diagnostic Éco (Gestion des Déchets)',
      'ln': '',
      'sw': '',
    },
    'jnuxp2du': {
      'fr':
          'Cette fonctionnalité s\'inscrit dans un modèle d\'économie circulaire en connectant la gestion des déchets aux ressources de recyclage. Cette fonctionnalité permet d\'évaluer, de trier et de valoriser les déchets ménagers ou agricoles. L\'utilisateur prend une photo des déchets dont il dispose l\'application réalise un diagnostic pour lui dire le danger de ce déchet sur l\'environnement ce qui peut être recyclé, composté ou revendu.',
      'ln': '',
      'sw': '',
    },
    'qi90glj4': {
      'fr': 'L\'IA contre le Palu',
      'ln': '',
      'sw': '',
    },
    '3ezixlnh': {
      'fr':
          'Notre IA détecte les lieux de reproduction des moustiques et vous dit comment agir ! Le palu commence souvent dans une flaque d\'eau. Avec notre nouvelle fonctionnalité, votre téléphone devient votre allié. Photographiez un point d\'eau stagnant et laissez l\'IA vous guider : détection instantanée et actions immédiates pour vous protéger, vous et votre famille.',
      'ln': '',
      'sw': '',
    },
    'krfy7tr5': {
      'fr': 'Chaque parcelle agricole avec sa propre identité numérique',
      'ln': '',
      'sw': '',
    },
    '4dei5ks0': {
      'fr':
          '​Grace à Kivu Weza Agri vous avez accès à plusieurs leçons audios via votre phone directement sur le terrain, pour vous accompagner quotidiennement dans vos travaux agricoles. Notre app vous parle. Écoutez-la partout. Retrouvez le bouton audio sur toutes les fonctionnalités principales : consignes de santé, conseils cultures, alertes.',
      'ln': '',
      'sw': '',
    },
    'zsl2ezcw': {
      'fr': 'Météo Agricole et Calendrier Cultural',
      'ln': '',
      'sw': '',
    },
    '8z35m5go': {
      'fr':
          'Nous vous permettons de consulter les prévisions météo précises directement sur l\'application. Des données météo en langues locales, permettant de planifier les travaux en fonction du temps. Le Calendrier cultural agit comme un guide pas-à-pas pour chaque culture. Elle indique les étapes clés de la plantation, de l\'entretien et de la récolte, en fonction de la région et de la saison.',
      'ln': '',
      'sw': '',
    },
    'tjcmawgp': {
      'fr': 'Planificateur Climatique',
      'ln': '',
      'sw': '',
    },
    'tsq1dlz8': {
      'fr':
          'Trop chaud pour cultiver ? L\'app vous alerte (Horaires protégés, santé préservée. Buvez de l\'eau, évitez le soleil aux heures critiques.) Notre \'Planificateur Climatique\' vous envoie une alerte canicule en direct, découvrez les horaires conseillés pour travailler au frais et les rappels pour l\'hydratation et la protection des enfants et des aînés.',
      'ln': '',
      'sw': '',
    },
    '1jpevskw': {
      'fr': 'Comment ça marche ?',
      'ln': '',
      'sw': '',
    },
    'qrnqzv7n': {
      'fr': 'Home',
      'ln': '',
      'sw': '',
    },
  },
  // AjoutParcellePage
  {
    '2mphstwn': {
      'fr': 'Ajouter une parcelle',
      'ln': '',
      'sw': '',
    },
    'lh60jx4x': {
      'fr': 'Nom de la parcelle',
      'ln': '',
      'sw': '',
    },
    '2bbw78zg': {
      'fr': 'ex: Champ de pommes de terre - Karuba',
      'ln': '',
      'sw': '',
    },
    'wjzrggk5': {
      'fr': 'Choisir une culture',
      'ln': '',
      'sw': '',
    },
    'x5j6l7ko': {
      'fr': 'Culture',
      'ln': '',
      'sw': '',
    },
    'eyl659dw': {
      'fr': 'Pomme de terre',
      'ln': '',
      'sw': '',
    },
    'uaes8jaq': {
      'fr': 'Maïs',
      'ln': '',
      'sw': '',
    },
    '4xslvuxs': {
      'fr': 'Haricot',
      'ln': '',
      'sw': '',
    },
    '3h1ljeiq': {
      'fr': 'Légumes',
      'ln': '',
      'sw': '',
    },
    'gk8n45bd': {
      'fr': 'Superficie (en Ha)',
      'ln': '',
      'sw': '',
    },
    'p4s0td3k': {
      'fr': 'ex: 1,5',
      'ln': '',
      'sw': '',
    },
    '58pmt3v1': {
      'fr': 'Date de semis',
      'ln': '',
      'sw': '',
    },
    'bwk3tpr7': {
      'fr': 'ex: 12/11/2026',
      'ln': '',
      'sw': '',
    },
    'va3mt2el': {
      'fr': 'Géolocalisation',
      'ln': '',
      'sw': '',
    },
    'ltot31kn': {
      'fr': 'Ajoutez la position de votre parcelle.',
      'ln': '',
      'sw': '',
    },
    'fcu61v3m': {
      'fr': 'Capturer la position GPS',
      'ln': '',
      'sw': '',
    },
    '2rcutz6z': {
      'fr':
          'Ou tapez l\'adresse complète (ex: Karuba, Quartier Virunga, Avenue - Masisi)',
      'ln': '',
      'sw': '',
    },
    '95v0mpgk': {
      'fr': 'Enregistrer la parcelle',
      'ln': '',
      'sw': '',
    },
  },
  // AuthPage
  {
    '5j3q045c': {
      'fr': 'Bienvenue sur Weza Agri',
      'ln': '',
      'sw': '',
    },
    'lusonuyd': {
      'fr': 'Nom et post-nom',
      'ln': '',
      'sw': '',
    },
    '60edkmzz': {
      'fr': 'Région',
      'ln': '',
      'sw': '',
    },
    'logvfiah': {
      'fr': 'Ex. Masisi, Nord-Kivu',
      'ln': '',
      'sw': '',
    },
    'ig6ywu98': {
      'fr': 'Numéro de téléphone',
      'ln': '',
      'sw': '',
    },
    'kadlpj9n': {
      'fr': 'E-mail',
      'ln': '',
      'sw': '',
    },
    '2oklz1pa': {
      'fr': 'nom@exemple.com',
      'ln': '',
      'sw': '',
    },
    'cnbtm0xy': {
      'fr': 'Mot de passe',
      'ln': '',
      'sw': '',
    },
    'ms8g5cyb': {
      'fr': 'Créer mon compte par e-mail',
      'ln': '',
      'sw': '',
    },
    'pg1vlwrd': {
      'fr': 'Se connecter par e-mail',
      'ln': '',
      'sw': '',
    },
    'yno1zcrj': {
      'fr': 'Entrez un mot de passe',
      'ln': '',
      'sw': '',
    },
  },
  // VerifyCodePage
  {
    'd4j3v3ma': {
      'fr': 'Vérifier le numéro',
      'ln': '',
      'sw': '',
    },
    'n6iwtq29': {
      'fr': 'Saisissez le code reçu par SMS pour sécuriser votre compte.',
      'ln': '',
      'sw': '',
    },
    'oidumcfz': {
      'fr': 'Code SMS',
      'ln': '',
      'sw': '',
    },
    '0kgkblcm': {
      'fr': 'Vérifier et continuer',
      'ln': '',
      'sw': '',
    },
    '6nl6jinq': {
      'fr': 'Entrez le code reçu',
      'ln': '',
      'sw': '',
    },
  },
  // MenuOptions
  {
    'qjzkzlcm': {
      'fr': 'Contact',
      'ln': '',
      'sw': '',
    },
    '6j7cejmi': {
      'fr': 'À propos',
      'ln': '',
      'sw': '',
    },
  },
  // Miscellaneous
  {
    'qvdlvadb': {
      'fr': '',
      'ln': '',
      'sw': '',
    },
    'tt1862zi': {
      'fr': '',
      'ln': '',
      'sw': '',
    },
    'cum0efa0': {
      'fr':
          'Permission requise pour enregistrer la position de votre parcelle agricole',
      'ln': '',
      'sw': '',
    },
    'p9569m2r': {
      'fr': 'Permission requise pour contact',
      'ln': '',
      'sw': '',
    },
    'sg1cnod0': {
      'fr': '',
      'ln': '',
      'sw': '',
    },
    'khgur9ib': {
      'fr': '',
      'ln': '',
      'sw': '',
    },
    'zevafq3t': {
      'fr': '',
      'ln': '',
      'sw': '',
    },
    'wci1abur': {
      'fr': '',
      'ln': '',
      'sw': '',
    },
    '2t0jfl0j': {
      'fr': '',
      'ln': '',
      'sw': '',
    },
    'prfel9bp': {
      'fr': '',
      'ln': '',
      'sw': '',
    },
    'acww8g0x': {
      'fr': '',
      'ln': '',
      'sw': '',
    },
    'epntlbxq': {
      'fr': '',
      'ln': '',
      'sw': '',
    },
    'ly2m7gcg': {
      'fr': '',
      'ln': '',
      'sw': '',
    },
    '7f76ly9u': {
      'fr': '',
      'ln': '',
      'sw': '',
    },
    '0kwk6v48': {
      'fr': '',
      'ln': '',
      'sw': '',
    },
    's6wx5nq5': {
      'fr': '',
      'ln': '',
      'sw': '',
    },
    'ohv5yo26': {
      'fr': '',
      'ln': '',
      'sw': '',
    },
    'v2cmi6u9': {
      'fr': '',
      'ln': '',
      'sw': '',
    },
    'z5bjurnt': {
      'fr': '',
      'ln': '',
      'sw': '',
    },
    'eu2qgjd6': {
      'fr': '',
      'ln': '',
      'sw': '',
    },
    'ixwcx7q8': {
      'fr': '',
      'ln': '',
      'sw': '',
    },
    'nf63gecy': {
      'fr': '',
      'ln': '',
      'sw': '',
    },
    'q3m8b7cu': {
      'fr': '',
      'ln': '',
      'sw': '',
    },
    'krn3kj1f': {
      'fr': '',
      'ln': '',
      'sw': '',
    },
    'm2p0etba': {
      'fr': '',
      'ln': '',
      'sw': '',
    },
    'orztim3q': {
      'fr': '',
      'ln': '',
      'sw': '',
    },
    't2p0pay8': {
      'fr': '',
      'ln': '',
      'sw': '',
    },
    '284i4dh9': {
      'fr': '',
      'ln': '',
      'sw': '',
    },
    '8u13m5f3': {
      'fr': '',
      'ln': '',
      'sw': '',
    },
  },
].reduce((a, b) => a..addAll(b));

import 'package:flutter/material.dart'
    show ChangeNotifier, Color, Colors, VoidCallback;
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:csv/csv.dart';
import 'package:synchronized/synchronized.dart';
import 'flutter_flow/flutter_flow_util.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    secureStorage = FlutterSecureStorage();
    await _safeInitAsync(() async {
      _userName = await secureStorage.getString('ff_userName') ?? _userName;
    });
    await _safeInitAsync(() async {
      _userRegion =
          await secureStorage.getString('ff_userRegion') ?? _userRegion;
    });
    await _safeInitAsync(() async {
      _userPhone = await secureStorage.getString('ff_userPhone') ?? _userPhone;
    });
    await _safeInitAsync(() async {
      _listeParcelles =
          (await secureStorage.getStringList('ff_listeParcelles'))?.map((x) {
                try {
                  return jsonDecode(x);
                } catch (e) {
                  print("Can't decode persisted json. Error: $e.");
                  return {};
                }
              }).toList() ??
              _listeParcelles;
    });
    await _safeInitAsync(() async {
      _listeNomsParcelles =
          await secureStorage.getStringList('ff_listeNomsParcelles') ??
              _listeNomsParcelles;
    });
    await _safeInitAsync(() async {
      _listeCultures = await secureStorage.getStringList('ff_listeCultures') ??
          _listeCultures;
    });
    await _safeInitAsync(() async {
      _listeSuperficies =
          await secureStorage.getStringList('ff_listeSuperficies') ??
              _listeSuperficies;
    });
    await _safeInitAsync(() async {
      _listeDatesSemis =
          await secureStorage.getStringList('ff_listeDatesSemis') ??
              _listeDatesSemis;
    });
    await _safeInitAsync(() async {
      _listeAdressesCompletes =
          await secureStorage.getStringList('ff_listeAdressesCompletes') ??
              _listeAdressesCompletes;
    });
    await _safeInitAsync(() async {
      _listeIdsParcelles =
          await secureStorage.getStringList('ff_listeIdsParcelles') ??
              _listeIdsParcelles;
    });
    await _safeInitAsync(() async {
      _listeEtatsSatellite =
          await secureStorage.getStringList('ff_listeEtatsSatellite') ??
              _listeEtatsSatellite;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late FlutterSecureStorage secureStorage;

  /// Alerte : Risque de fortes précipitations d'ici 14 heures.
  String _alerteMeteoDuJour =
      'Alerte : Risque de fortes précipitations d\'ici 14h';
  String get alerteMeteoDuJour => _alerteMeteoDuJour;
  set alerteMeteoDuJour(String value) {
    _alerteMeteoDuJour = value;
  }

  /// Vent faible.
  ///
  /// Bon moment pour pulvériser
  String _conseilVent = 'Vent faible. Bon moment pour pulvériser';
  String get conseilVent => _conseilVent;
  set conseilVent(String value) {
    _conseilVent = value;
  }

  String _conseilSoleil = 'Fort ensoleillement. Protégez les jeunes pousses.';
  String get conseilSoleil => _conseilSoleil;
  set conseilSoleil(String value) {
    _conseilSoleil = value;
  }

  String _conseilHumidite = 'Humidité idéale pour les semis';
  String get conseilHumidite => _conseilHumidite;
  set conseilHumidite(String value) {
    _conseilHumidite = value;
  }

  String _calendrierPommeDeTerre =
      'Pomme de terre. Saison A : Semis de mi-septembre à octobre. Récolte en janvier.';
  String get calendrierPommeDeTerre => _calendrierPommeDeTerre;
  set calendrierPommeDeTerre(String value) {
    _calendrierPommeDeTerre = value;
  }

  String _calendrierHaricot =
      'Haricot. Saison A : Semis en septembre. Désherbage après deux semaines.';
  String get calendrierHaricot => _calendrierHaricot;
  set calendrierHaricot(String value) {
    _calendrierHaricot = value;
  }

  String _calendrierMais =
      'Maïs. Saison A : Semis de mi-septembre à octobre. Premier sarclage après 3 semaines. Récolte en février';
  String get calendrierMais => _calendrierMais;
  set calendrierMais(String value) {
    _calendrierMais = value;
  }

  String _calendrierManioc =
      'Manioc. Semis au début de la saison des pluies en septembre. Sarclage régulier les 3 premiers mois. Récolte après 10 à 12 mois';
  String get calendrierManioc => _calendrierManioc;
  set calendrierManioc(String value) {
    _calendrierManioc = value;
  }

  String _userName = '';
  String get userName => _userName;
  set userName(String value) {
    _userName = value;
    secureStorage.setString('ff_userName', value);
  }

  void deleteUserName({bool resetState = false}) {
    if (resetState) {
      _userName = '';
    }
    secureStorage.delete(key: 'ff_userName');
  }

  String _userRegion = '';
  String get userRegion => _userRegion;
  set userRegion(String value) {
    _userRegion = value;
    secureStorage.setString('ff_userRegion', value);
  }

  void deleteUserRegion({bool resetState = false}) {
    if (resetState) {
      _userRegion = '';
    }
    secureStorage.delete(key: 'ff_userRegion');
  }

  String _messageMeteo = '✅ Conditions météo favorables aujourd\'hui à Goma';
  String get messageMeteo => _messageMeteo;
  set messageMeteo(String value) {
    _messageMeteo = value;
  }

  String _userPhone = '';
  String get userPhone => _userPhone;
  set userPhone(String value) {
    _userPhone = value;
    secureStorage.setString('ff_userPhone', value);
  }

  void deleteUserPhone({bool resetState = false}) {
    if (resetState) {
      _userPhone = '';
    }
    secureStorage.delete(key: 'ff_userPhone');
  }

  List<dynamic> _listeParcelles = [];
  List<dynamic> get listeParcelles => _listeParcelles;
  set listeParcelles(List<dynamic> value) {
    _listeParcelles = value;
    secureStorage.setStringList(
        'ff_listeParcelles', value.map((x) => jsonEncode(x)).toList());
  }

  void deleteListeParcelles({bool resetState = false}) {
    if (resetState) {
      _listeParcelles = [];
    }
    secureStorage.delete(key: 'ff_listeParcelles');
  }

  void addToListeParcelles(dynamic value) {
    listeParcelles.add(value);
    secureStorage.setStringList('ff_listeParcelles',
        _listeParcelles.map((x) => jsonEncode(x)).toList());
  }

  void removeFromListeParcelles(dynamic value) {
    listeParcelles.remove(value);
    secureStorage.setStringList('ff_listeParcelles',
        _listeParcelles.map((x) => jsonEncode(x)).toList());
  }

  void removeAtIndexFromListeParcelles(int index) {
    listeParcelles.removeAt(index);
    secureStorage.setStringList('ff_listeParcelles',
        _listeParcelles.map((x) => jsonEncode(x)).toList());
  }

  void updateListeParcellesAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    listeParcelles[index] = updateFn(_listeParcelles[index]);
    secureStorage.setStringList('ff_listeParcelles',
        _listeParcelles.map((x) => jsonEncode(x)).toList());
  }

  void insertAtIndexInListeParcelles(int index, dynamic value) {
    listeParcelles.insert(index, value);
    secureStorage.setStringList('ff_listeParcelles',
        _listeParcelles.map((x) => jsonEncode(x)).toList());
  }

  List<String> _listeNomsParcelles = [];
  List<String> get listeNomsParcelles => _listeNomsParcelles;
  set listeNomsParcelles(List<String> value) {
    _listeNomsParcelles = value;
    secureStorage.setStringList('ff_listeNomsParcelles', value);
  }

  void deleteListeNomsParcelles({bool resetState = false}) {
    if (resetState) {
      _listeNomsParcelles = [];
    }
    secureStorage.delete(key: 'ff_listeNomsParcelles');
  }

  void addToListeNomsParcelles(String value) {
    listeNomsParcelles.add(value);
    secureStorage.setStringList('ff_listeNomsParcelles', _listeNomsParcelles);
  }

  void removeFromListeNomsParcelles(String value) {
    listeNomsParcelles.remove(value);
    secureStorage.setStringList('ff_listeNomsParcelles', _listeNomsParcelles);
  }

  void removeAtIndexFromListeNomsParcelles(int index) {
    listeNomsParcelles.removeAt(index);
    secureStorage.setStringList('ff_listeNomsParcelles', _listeNomsParcelles);
  }

  void updateListeNomsParcellesAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    listeNomsParcelles[index] = updateFn(_listeNomsParcelles[index]);
    secureStorage.setStringList('ff_listeNomsParcelles', _listeNomsParcelles);
  }

  void insertAtIndexInListeNomsParcelles(int index, String value) {
    listeNomsParcelles.insert(index, value);
    secureStorage.setStringList('ff_listeNomsParcelles', _listeNomsParcelles);
  }

  List<String> _listeCultures = [];
  List<String> get listeCultures => _listeCultures;
  set listeCultures(List<String> value) {
    _listeCultures = value;
    secureStorage.setStringList('ff_listeCultures', value);
  }

  void deleteListeCultures({bool resetState = false}) {
    if (resetState) {
      _listeCultures = [];
    }
    secureStorage.delete(key: 'ff_listeCultures');
  }

  void addToListeCultures(String value) {
    listeCultures.add(value);
    secureStorage.setStringList('ff_listeCultures', _listeCultures);
  }

  void removeFromListeCultures(String value) {
    listeCultures.remove(value);
    secureStorage.setStringList('ff_listeCultures', _listeCultures);
  }

  void removeAtIndexFromListeCultures(int index) {
    listeCultures.removeAt(index);
    secureStorage.setStringList('ff_listeCultures', _listeCultures);
  }

  void updateListeCulturesAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    listeCultures[index] = updateFn(_listeCultures[index]);
    secureStorage.setStringList('ff_listeCultures', _listeCultures);
  }

  void insertAtIndexInListeCultures(int index, String value) {
    listeCultures.insert(index, value);
    secureStorage.setStringList('ff_listeCultures', _listeCultures);
  }

  List<String> _listeSuperficies = [];
  List<String> get listeSuperficies => _listeSuperficies;
  set listeSuperficies(List<String> value) {
    _listeSuperficies = value;
    secureStorage.setStringList('ff_listeSuperficies', value);
  }

  void deleteListeSuperficies({bool resetState = false}) {
    if (resetState) {
      _listeSuperficies = [];
    }
    secureStorage.delete(key: 'ff_listeSuperficies');
  }

  void addToListeSuperficies(String value) {
    listeSuperficies.add(value);
    secureStorage.setStringList('ff_listeSuperficies', _listeSuperficies);
  }

  void removeFromListeSuperficies(String value) {
    listeSuperficies.remove(value);
    secureStorage.setStringList('ff_listeSuperficies', _listeSuperficies);
  }

  void removeAtIndexFromListeSuperficies(int index) {
    listeSuperficies.removeAt(index);
    secureStorage.setStringList('ff_listeSuperficies', _listeSuperficies);
  }

  void updateListeSuperficiesAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    listeSuperficies[index] = updateFn(_listeSuperficies[index]);
    secureStorage.setStringList('ff_listeSuperficies', _listeSuperficies);
  }

  void insertAtIndexInListeSuperficies(int index, String value) {
    listeSuperficies.insert(index, value);
    secureStorage.setStringList('ff_listeSuperficies', _listeSuperficies);
  }

  List<String> _listeDatesSemis = [];
  List<String> get listeDatesSemis => _listeDatesSemis;
  set listeDatesSemis(List<String> value) {
    _listeDatesSemis = value;
    secureStorage.setStringList('ff_listeDatesSemis', value);
  }

  void deleteListeDatesSemis({bool resetState = false}) {
    if (resetState) {
      _listeDatesSemis = [];
    }
    secureStorage.delete(key: 'ff_listeDatesSemis');
  }

  void addToListeDatesSemis(String value) {
    listeDatesSemis.add(value);
    secureStorage.setStringList('ff_listeDatesSemis', _listeDatesSemis);
  }

  void removeFromListeDatesSemis(String value) {
    listeDatesSemis.remove(value);
    secureStorage.setStringList('ff_listeDatesSemis', _listeDatesSemis);
  }

  void removeAtIndexFromListeDatesSemis(int index) {
    listeDatesSemis.removeAt(index);
    secureStorage.setStringList('ff_listeDatesSemis', _listeDatesSemis);
  }

  void updateListeDatesSemisAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    listeDatesSemis[index] = updateFn(_listeDatesSemis[index]);
    secureStorage.setStringList('ff_listeDatesSemis', _listeDatesSemis);
  }

  void insertAtIndexInListeDatesSemis(int index, String value) {
    listeDatesSemis.insert(index, value);
    secureStorage.setStringList('ff_listeDatesSemis', _listeDatesSemis);
  }

  List<String> _listeAdressesCompletes = [];
  List<String> get listeAdressesCompletes => _listeAdressesCompletes;
  set listeAdressesCompletes(List<String> value) {
    _listeAdressesCompletes = value;
    secureStorage.setStringList('ff_listeAdressesCompletes', value);
  }

  void deleteListeAdressesCompletes({bool resetState = false}) {
    if (resetState) {
      _listeAdressesCompletes = [];
    }
    secureStorage.delete(key: 'ff_listeAdressesCompletes');
  }

  void addToListeAdressesCompletes(String value) {
    listeAdressesCompletes.add(value);
    secureStorage.setStringList(
        'ff_listeAdressesCompletes', _listeAdressesCompletes);
  }

  void removeFromListeAdressesCompletes(String value) {
    listeAdressesCompletes.remove(value);
    secureStorage.setStringList(
        'ff_listeAdressesCompletes', _listeAdressesCompletes);
  }

  void removeAtIndexFromListeAdressesCompletes(int index) {
    listeAdressesCompletes.removeAt(index);
    secureStorage.setStringList(
        'ff_listeAdressesCompletes', _listeAdressesCompletes);
  }

  void updateListeAdressesCompletesAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    listeAdressesCompletes[index] = updateFn(_listeAdressesCompletes[index]);
    secureStorage.setStringList(
        'ff_listeAdressesCompletes', _listeAdressesCompletes);
  }

  void insertAtIndexInListeAdressesCompletes(int index, String value) {
    listeAdressesCompletes.insert(index, value);
    secureStorage.setStringList(
        'ff_listeAdressesCompletes', _listeAdressesCompletes);
  }

  List<String> _listeIdsParcelles = [];
  List<String> get listeIdsParcelles => _listeIdsParcelles;
  set listeIdsParcelles(List<String> value) {
    _listeIdsParcelles = value;
    secureStorage.setStringList('ff_listeIdsParcelles', value);
  }

  void deleteListeIdsParcelles({bool resetState = false}) {
    if (resetState) {
      _listeIdsParcelles = [];
    }
    secureStorage.delete(key: 'ff_listeIdsParcelles');
  }

  void addToListeIdsParcelles(String value) {
    listeIdsParcelles.add(value);
    secureStorage.setStringList('ff_listeIdsParcelles', _listeIdsParcelles);
  }

  void removeFromListeIdsParcelles(String value) {
    listeIdsParcelles.remove(value);
    secureStorage.setStringList('ff_listeIdsParcelles', _listeIdsParcelles);
  }

  void removeAtIndexFromListeIdsParcelles(int index) {
    listeIdsParcelles.removeAt(index);
    secureStorage.setStringList('ff_listeIdsParcelles', _listeIdsParcelles);
  }

  void updateListeIdsParcellesAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    listeIdsParcelles[index] = updateFn(_listeIdsParcelles[index]);
    secureStorage.setStringList('ff_listeIdsParcelles', _listeIdsParcelles);
  }

  void insertAtIndexInListeIdsParcelles(int index, String value) {
    listeIdsParcelles.insert(index, value);
    secureStorage.setStringList('ff_listeIdsParcelles', _listeIdsParcelles);
  }

  List<String> _listeEtatsSatellite = [];
  List<String> get listeEtatsSatellite => _listeEtatsSatellite;
  set listeEtatsSatellite(List<String> value) {
    _listeEtatsSatellite = value;
    secureStorage.setStringList('ff_listeEtatsSatellite', value);
  }

  void deleteListeEtatsSatellite({bool resetState = false}) {
    if (resetState) {
      _listeEtatsSatellite = [];
    }
    secureStorage.delete(key: 'ff_listeEtatsSatellite');
  }

  void addToListeEtatsSatellite(String value) {
    listeEtatsSatellite.add(value);
    secureStorage.setStringList('ff_listeEtatsSatellite', _listeEtatsSatellite);
  }

  void removeFromListeEtatsSatellite(String value) {
    listeEtatsSatellite.remove(value);
    secureStorage.setStringList('ff_listeEtatsSatellite', _listeEtatsSatellite);
  }

  void removeAtIndexFromListeEtatsSatellite(int index) {
    listeEtatsSatellite.removeAt(index);
    secureStorage.setStringList('ff_listeEtatsSatellite', _listeEtatsSatellite);
  }

  void updateListeEtatsSatelliteAtIndex(
    int index,
    String Function(String) updateFn,
  ) {
    listeEtatsSatellite[index] = updateFn(_listeEtatsSatellite[index]);
    secureStorage.setStringList('ff_listeEtatsSatellite', _listeEtatsSatellite);
  }

  void insertAtIndexInListeEtatsSatellite(int index, String value) {
    listeEtatsSatellite.insert(index, value);
    secureStorage.setStringList('ff_listeEtatsSatellite', _listeEtatsSatellite);
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}

extension FlutterSecureStorageExtensions on FlutterSecureStorage {
  static final _lock = Lock();

  Future<void> writeSync({required String key, String? value}) async =>
      await _lock.synchronized(() async {
        await write(key: key, value: value);
      });

  void remove(String key) => delete(key: key);

  Future<String?> getString(String key) async => await read(key: key);
  Future<void> setString(String key, String value) async =>
      await writeSync(key: key, value: value);

  Future<bool?> getBool(String key) async {
    final value = await read(key: key);
    return value == null ? null : value == 'true';
  }

  Future<void> setBool(String key, bool value) async =>
      await writeSync(key: key, value: value.toString());

  Future<int?> getInt(String key) async =>
      int.tryParse(await read(key: key) ?? '');
  Future<void> setInt(String key, int value) async =>
      await writeSync(key: key, value: value.toString());

  Future<double?> getDouble(String key) async =>
      double.tryParse(await read(key: key) ?? '');
  Future<void> setDouble(String key, double value) async =>
      await writeSync(key: key, value: value.toString());

  Future<List<String>?> getStringList(String key) async =>
      await read(key: key).then((result) {
        if (result == null || result.isEmpty) {
          return null;
        }
        // Lists are stored as JSON. Older versions stored CSV, which never
        // starts with `["` because CSV quotes any field containing a quote.
        if (result == '[]' || result.startsWith('["')) {
          return (jsonDecode(result) as List).map((e) => e.toString()).toList();
        }
        return const CsvToListConverter(shouldParseNumbers: false)
            .convert(result)
            .first
            .map((e) => e.toString())
            .toList();
      });
  Future<void> setStringList(String key, List<String> value) async =>
      await writeSync(key: key, value: jsonEncode(value));
}

// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';

import '/flutter_flow/flutter_flow_util.dart';

/// Struct ParcelleRecord
class ParcelleRecordStruct extends FFFirebaseStruct {
  ParcelleRecordStruct({
    /// ParcelleRecord.parcelleId
    String? parcelleId,

    /// ParcelleRecord.nom
    String? nom,

    /// ParcelleRecord.nom_parcelle
    String? nomParcelle,

    /// ParcelleRecord.culture
    String? culture,

    /// ParcelleRecord.superficie
    double? superficie,

    /// ParcelleRecord.etatSatellite
    String? etatSatellite,

    /// ParcelleRecord.date_semis
    String? dateSemis,

    /// ParcelleRecord.adresse
    String? adresse,

    /// ParcelleRecord.adresse_complete
    String? adresseComplete,

    /// ParcelleRecord.userId
    String? userId,

    /// ParcelleRecord.createdBy
    String? createdBy,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _parcelleId = parcelleId,
        _nom = nom,
        _nomParcelle = nomParcelle,
        _culture = culture,
        _superficie = superficie,
        _etatSatellite = etatSatellite,
        _dateSemis = dateSemis,
        _adresse = adresse,
        _adresseComplete = adresseComplete,
        _userId = userId,
        _createdBy = createdBy,
        super(firestoreUtilData);

  // "parcelleId" field.
  String? _parcelleId;
  String get parcelleId => _parcelleId ?? '';
  set parcelleId(String? val) => _parcelleId = val;

  bool hasParcelleId() => _parcelleId != null;

  // "nom" field.
  String? _nom;
  String get nom => _nom ?? '';
  set nom(String? val) => _nom = val;

  bool hasNom() => _nom != null;

  // "nom_parcelle" field.
  String? _nomParcelle;
  String get nomParcelle => _nomParcelle ?? '';
  set nomParcelle(String? val) => _nomParcelle = val;

  bool hasNomParcelle() => _nomParcelle != null;

  // "culture" field.
  String? _culture;
  String get culture => _culture ?? '';
  set culture(String? val) => _culture = val;

  bool hasCulture() => _culture != null;

  // "superficie" field.
  double? _superficie;
  double get superficie => _superficie ?? 0.0;
  set superficie(double? val) => _superficie = val;

  void incrementSuperficie(double amount) => superficie = superficie + amount;

  bool hasSuperficie() => _superficie != null;

  // "etatSatellite" field.
  String? _etatSatellite;
  String get etatSatellite => _etatSatellite ?? '';
  set etatSatellite(String? val) => _etatSatellite = val;

  bool hasEtatSatellite() => _etatSatellite != null;

  // "date_semis" field.
  String? _dateSemis;
  String get dateSemis => _dateSemis ?? '';
  set dateSemis(String? val) => _dateSemis = val;

  bool hasDateSemis() => _dateSemis != null;

  // "adresse" field.
  String? _adresse;
  String get adresse => _adresse ?? '';
  set adresse(String? val) => _adresse = val;

  bool hasAdresse() => _adresse != null;

  // "adresse_complete" field.
  String? _adresseComplete;
  String get adresseComplete => _adresseComplete ?? '';
  set adresseComplete(String? val) => _adresseComplete = val;

  bool hasAdresseComplete() => _adresseComplete != null;

  // "userId" field.
  String? _userId;
  String get userId => _userId ?? '';
  set userId(String? val) => _userId = val;

  bool hasUserId() => _userId != null;

  // "createdBy" field.
  String? _createdBy;
  String get createdBy => _createdBy ?? '';
  set createdBy(String? val) => _createdBy = val;

  bool hasCreatedBy() => _createdBy != null;

  static ParcelleRecordStruct fromMap(Map<String, dynamic> data) =>
      ParcelleRecordStruct(
        parcelleId: data['parcelleId'] as String?,
        nom: data['nom'] as String?,
        nomParcelle: data['nom_parcelle'] as String?,
        culture: data['culture'] as String?,
        superficie: castToType<double>(data['superficie']),
        etatSatellite: data['etatSatellite'] as String?,
        dateSemis: data['date_semis'] as String?,
        adresse: data['adresse'] as String?,
        adresseComplete: data['adresse_complete'] as String?,
        userId: data['userId'] as String?,
        createdBy: data['createdBy'] as String?,
      );

  static ParcelleRecordStruct? maybeFromMap(dynamic data) => data is Map
      ? ParcelleRecordStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'parcelleId': _parcelleId,
        'nom': _nom,
        'nom_parcelle': _nomParcelle,
        'culture': _culture,
        'superficie': _superficie,
        'etatSatellite': _etatSatellite,
        'date_semis': _dateSemis,
        'adresse': _adresse,
        'adresse_complete': _adresseComplete,
        'userId': _userId,
        'createdBy': _createdBy,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'parcelleId': serializeParam(
          _parcelleId,
          ParamType.String,
        ),
        'nom': serializeParam(
          _nom,
          ParamType.String,
        ),
        'nom_parcelle': serializeParam(
          _nomParcelle,
          ParamType.String,
        ),
        'culture': serializeParam(
          _culture,
          ParamType.String,
        ),
        'superficie': serializeParam(
          _superficie,
          ParamType.double,
        ),
        'etatSatellite': serializeParam(
          _etatSatellite,
          ParamType.String,
        ),
        'date_semis': serializeParam(
          _dateSemis,
          ParamType.String,
        ),
        'adresse': serializeParam(
          _adresse,
          ParamType.String,
        ),
        'adresse_complete': serializeParam(
          _adresseComplete,
          ParamType.String,
        ),
        'userId': serializeParam(
          _userId,
          ParamType.String,
        ),
        'createdBy': serializeParam(
          _createdBy,
          ParamType.String,
        ),
      }.withoutNulls;

  static ParcelleRecordStruct fromSerializableMap(Map<String, dynamic> data) =>
      ParcelleRecordStruct(
        parcelleId: deserializeParam(
          data['parcelleId'],
          ParamType.String,
          false,
        ),
        nom: deserializeParam(
          data['nom'],
          ParamType.String,
          false,
        ),
        nomParcelle: deserializeParam(
          data['nom_parcelle'],
          ParamType.String,
          false,
        ),
        culture: deserializeParam(
          data['culture'],
          ParamType.String,
          false,
        ),
        superficie: deserializeParam(
          data['superficie'],
          ParamType.double,
          false,
        ),
        etatSatellite: deserializeParam(
          data['etatSatellite'],
          ParamType.String,
          false,
        ),
        dateSemis: deserializeParam(
          data['date_semis'],
          ParamType.String,
          false,
        ),
        adresse: deserializeParam(
          data['adresse'],
          ParamType.String,
          false,
        ),
        adresseComplete: deserializeParam(
          data['adresse_complete'],
          ParamType.String,
          false,
        ),
        userId: deserializeParam(
          data['userId'],
          ParamType.String,
          false,
        ),
        createdBy: deserializeParam(
          data['createdBy'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'ParcelleRecordStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ParcelleRecordStruct &&
        parcelleId == other.parcelleId &&
        nom == other.nom &&
        nomParcelle == other.nomParcelle &&
        culture == other.culture &&
        superficie == other.superficie &&
        etatSatellite == other.etatSatellite &&
        dateSemis == other.dateSemis &&
        adresse == other.adresse &&
        adresseComplete == other.adresseComplete &&
        userId == other.userId &&
        createdBy == other.createdBy;
  }

  @override
  int get hashCode => const ListEquality().hash([
        parcelleId,
        nom,
        nomParcelle,
        culture,
        superficie,
        etatSatellite,
        dateSemis,
        adresse,
        adresseComplete,
        userId,
        createdBy
      ]);
}

ParcelleRecordStruct createParcelleRecordStruct({
  String? parcelleId,
  String? nom,
  String? nomParcelle,
  String? culture,
  double? superficie,
  String? etatSatellite,
  String? dateSemis,
  String? adresse,
  String? adresseComplete,
  String? userId,
  String? createdBy,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ParcelleRecordStruct(
      parcelleId: parcelleId,
      nom: nom,
      nomParcelle: nomParcelle,
      culture: culture,
      superficie: superficie,
      etatSatellite: etatSatellite,
      dateSemis: dateSemis,
      adresse: adresse,
      adresseComplete: adresseComplete,
      userId: userId,
      createdBy: createdBy,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ParcelleRecordStruct? updateParcelleRecordStruct(
  ParcelleRecordStruct? parcelleRecord, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    parcelleRecord
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addParcelleRecordStructData(
  Map<String, dynamic> firestoreData,
  ParcelleRecordStruct? parcelleRecord,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (parcelleRecord == null) {
    return;
  }
  if (parcelleRecord.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && parcelleRecord.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final parcelleRecordData =
      getParcelleRecordFirestoreData(parcelleRecord, forFieldValue);
  final nestedData =
      parcelleRecordData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = parcelleRecord.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getParcelleRecordFirestoreData(
  ParcelleRecordStruct? parcelleRecord, [
  bool forFieldValue = false,
]) {
  if (parcelleRecord == null) {
    return {};
  }
  final firestoreData = mapToFirestore(parcelleRecord.toMap());

  // Add any Firestore field values
  mapToFirestore(parcelleRecord.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getParcelleRecordListFirestoreData(
  List<ParcelleRecordStruct>? parcelleRecords,
) =>
    parcelleRecords
        ?.map((e) => getParcelleRecordFirestoreData(e, true))
        .toList() ??
    [];

import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Details des parcelles
class ParcellesRecord extends FirestoreRecord {
  ParcellesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "nom_parcelle" field.
  String? _nomParcelle;
  String get nomParcelle => _nomParcelle ?? '';
  bool hasNomParcelle() => _nomParcelle != null;

  // "culture" field.
  String? _culture;
  String get culture => _culture ?? '';
  bool hasCulture() => _culture != null;

  // "superficie" field.
  double? _superficie;
  double get superficie => _superficie ?? 0.0;
  bool hasSuperficie() => _superficie != null;

  // "stade_croissance" field.
  String? _stadeCroissance;
  String get stadeCroissance => _stadeCroissance ?? '';
  bool hasStadeCroissance() => _stadeCroissance != null;

  // "localisation" field.
  LatLng? _localisation;
  LatLng? get localisation => _localisation;
  bool hasLocalisation() => _localisation != null;

  // "user_ref" field.
  DocumentReference? _userRef;
  DocumentReference? get userRef => _userRef;
  bool hasUserRef() => _userRef != null;

  // "created_at" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "date_semis" field.
  String? _dateSemis;
  String get dateSemis => _dateSemis ?? '';
  bool hasDateSemis() => _dateSemis != null;

  // "adresse_complete" field.
  String? _adresseComplete;
  String get adresseComplete => _adresseComplete ?? '';
  bool hasAdresseComplete() => _adresseComplete != null;

  // "telephone" field.
  String? _telephone;
  String get telephone => _telephone ?? '';
  bool hasTelephone() => _telephone != null;

  // "parcelleId" field.
  String? _parcelleId;
  String get parcelleId => _parcelleId ?? '';
  bool hasParcelleId() => _parcelleId != null;

  // "nom" field.
  String? _nom;
  String get nom => _nom ?? '';
  bool hasNom() => _nom != null;

  // "etatSatellite" field.
  String? _etatSatellite;
  String get etatSatellite => _etatSatellite ?? '';
  bool hasEtatSatellite() => _etatSatellite != null;

  // "adresse" field.
  String? _adresse;
  String get adresse => _adresse ?? '';
  bool hasAdresse() => _adresse != null;

  // "createdBy" field.
  String? _createdBy;
  String get createdBy => _createdBy ?? '';
  bool hasCreatedBy() => _createdBy != null;

  // "userId" field.
  String? _userId;
  String get userId => _userId ?? '';
  bool hasUserId() => _userId != null;

  void _initializeFields() {
    _nomParcelle = snapshotData['nom_parcelle'] as String?;
    _culture = snapshotData['culture'] as String?;
    _superficie = castToType<double>(snapshotData['superficie']);
    _stadeCroissance = snapshotData['stade_croissance'] as String?;
    _localisation = snapshotData['localisation'] as LatLng?;
    _userRef = snapshotData['user_ref'] as DocumentReference?;
    _createdAt = snapshotData['created_at'] as DateTime?;
    _dateSemis = snapshotData['date_semis'] as String?;
    _adresseComplete = snapshotData['adresse_complete'] as String?;
    _telephone = snapshotData['telephone'] as String?;
    _parcelleId = snapshotData['parcelleId'] as String?;
    _nom = snapshotData['nom'] as String?;
    _etatSatellite = snapshotData['etatSatellite'] as String?;
    _adresse = snapshotData['adresse'] as String?;
    _createdBy = snapshotData['createdBy'] as String?;
    _userId = snapshotData['userId'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('parcelles');

  static Stream<ParcellesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ParcellesRecord.fromSnapshot(s));

  static Future<ParcellesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ParcellesRecord.fromSnapshot(s));

  static ParcellesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ParcellesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ParcellesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ParcellesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ParcellesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ParcellesRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createParcellesRecordData({
  String? nomParcelle,
  String? culture,
  double? superficie,
  String? stadeCroissance,
  LatLng? localisation,
  DocumentReference? userRef,
  DateTime? createdAt,
  String? dateSemis,
  String? adresseComplete,
  String? telephone,
  String? parcelleId,
  String? nom,
  String? etatSatellite,
  String? adresse,
  String? createdBy,
  String? userId,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'nom_parcelle': nomParcelle,
      'culture': culture,
      'superficie': superficie,
      'stade_croissance': stadeCroissance,
      'localisation': localisation,
      'user_ref': userRef,
      'created_at': createdAt,
      'date_semis': dateSemis,
      'adresse_complete': adresseComplete,
      'telephone': telephone,
      'parcelleId': parcelleId,
      'nom': nom,
      'etatSatellite': etatSatellite,
      'adresse': adresse,
      'createdBy': createdBy,
      'userId': userId,
    }.withoutNulls,
  );

  return firestoreData;
}

class ParcellesRecordDocumentEquality implements Equality<ParcellesRecord> {
  const ParcellesRecordDocumentEquality();

  @override
  bool equals(ParcellesRecord? e1, ParcellesRecord? e2) {
    return e1?.nomParcelle == e2?.nomParcelle &&
        e1?.culture == e2?.culture &&
        e1?.superficie == e2?.superficie &&
        e1?.stadeCroissance == e2?.stadeCroissance &&
        e1?.localisation == e2?.localisation &&
        e1?.userRef == e2?.userRef &&
        e1?.createdAt == e2?.createdAt &&
        e1?.dateSemis == e2?.dateSemis &&
        e1?.adresseComplete == e2?.adresseComplete &&
        e1?.telephone == e2?.telephone &&
        e1?.parcelleId == e2?.parcelleId &&
        e1?.nom == e2?.nom &&
        e1?.etatSatellite == e2?.etatSatellite &&
        e1?.adresse == e2?.adresse &&
        e1?.createdBy == e2?.createdBy &&
        e1?.userId == e2?.userId;
  }

  @override
  int hash(ParcellesRecord? e) => const ListEquality().hash([
        e?.nomParcelle,
        e?.culture,
        e?.superficie,
        e?.stadeCroissance,
        e?.localisation,
        e?.userRef,
        e?.createdAt,
        e?.dateSemis,
        e?.adresseComplete,
        e?.telephone,
        e?.parcelleId,
        e?.nom,
        e?.etatSatellite,
        e?.adresse,
        e?.createdBy,
        e?.userId
      ]);

  @override
  bool isValidKey(Object? o) => o is ParcellesRecord;
}

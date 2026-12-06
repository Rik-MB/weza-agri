import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// diagnostics des plantes et fruits
class DiagnosticsRecord extends FirestoreRecord {
  DiagnosticsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "plante" field.
  String? _plante;
  String get plante => _plante ?? '';
  bool hasPlante() => _plante != null;

  // "maladie" field.
  String? _maladie;
  String get maladie => _maladie ?? '';
  bool hasMaladie() => _maladie != null;

  // "date_scan" field.
  DateTime? _dateScan;
  DateTime? get dateScan => _dateScan;
  bool hasDateScan() => _dateScan != null;

  // "photo" field.
  String? _photo;
  String get photo => _photo ?? '';
  bool hasPhoto() => _photo != null;

  // "user_ref" field.
  DocumentReference? _userRef;
  DocumentReference? get userRef => _userRef;
  bool hasUserRef() => _userRef != null;

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  void _initializeFields() {
    _plante = snapshotData['plante'] as String?;
    _maladie = snapshotData['maladie'] as String?;
    _dateScan = snapshotData['date_scan'] as DateTime?;
    _photo = snapshotData['photo'] as String?;
    _userRef = snapshotData['user_ref'] as DocumentReference?;
    _email = snapshotData['email'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _uid = snapshotData['uid'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _phoneNumber = snapshotData['phone_number'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('diagnostics');

  static Stream<DiagnosticsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => DiagnosticsRecord.fromSnapshot(s));

  static Future<DiagnosticsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => DiagnosticsRecord.fromSnapshot(s));

  static DiagnosticsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      DiagnosticsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static DiagnosticsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      DiagnosticsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'DiagnosticsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is DiagnosticsRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createDiagnosticsRecordData({
  String? plante,
  String? maladie,
  DateTime? dateScan,
  String? photo,
  DocumentReference? userRef,
  String? email,
  String? displayName,
  String? photoUrl,
  String? uid,
  DateTime? createdTime,
  String? phoneNumber,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'plante': plante,
      'maladie': maladie,
      'date_scan': dateScan,
      'photo': photo,
      'user_ref': userRef,
      'email': email,
      'display_name': displayName,
      'photo_url': photoUrl,
      'uid': uid,
      'created_time': createdTime,
      'phone_number': phoneNumber,
    }.withoutNulls,
  );

  return firestoreData;
}

class DiagnosticsRecordDocumentEquality implements Equality<DiagnosticsRecord> {
  const DiagnosticsRecordDocumentEquality();

  @override
  bool equals(DiagnosticsRecord? e1, DiagnosticsRecord? e2) {
    return e1?.plante == e2?.plante &&
        e1?.maladie == e2?.maladie &&
        e1?.dateScan == e2?.dateScan &&
        e1?.photo == e2?.photo &&
        e1?.userRef == e2?.userRef &&
        e1?.email == e2?.email &&
        e1?.displayName == e2?.displayName &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.uid == e2?.uid &&
        e1?.createdTime == e2?.createdTime &&
        e1?.phoneNumber == e2?.phoneNumber;
  }

  @override
  int hash(DiagnosticsRecord? e) => const ListEquality().hash([
        e?.plante,
        e?.maladie,
        e?.dateScan,
        e?.photo,
        e?.userRef,
        e?.email,
        e?.displayName,
        e?.photoUrl,
        e?.uid,
        e?.createdTime,
        e?.phoneNumber
      ]);

  @override
  bool isValidKey(Object? o) => o is DiagnosticsRecord;
}

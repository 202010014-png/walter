import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FarmaciasRecord extends FirestoreRecord {
  FarmaciasRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "fecha_creacion" field.
  DateTime? _fechaCreacion;
  DateTime? get fechaCreacion => _fechaCreacion;
  bool hasFechaCreacion() => _fechaCreacion != null;

  // "logourl" field.
  String? _logourl;
  String get logourl => _logourl ?? '';
  bool hasLogourl() => _logourl != null;

  // "nombre_comercial" field.
  String? _nombreComercial;
  String get nombreComercial => _nombreComercial ?? '';
  bool hasNombreComercial() => _nombreComercial != null;

  void _initializeFields() {
    _fechaCreacion = snapshotData['fecha_creacion'] as DateTime?;
    _logourl = snapshotData['logourl'] as String?;
    _nombreComercial = snapshotData['nombre_comercial'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('farmacias');

  static Stream<FarmaciasRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => FarmaciasRecord.fromSnapshot(s));

  static Future<FarmaciasRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => FarmaciasRecord.fromSnapshot(s));

  static FarmaciasRecord fromSnapshot(DocumentSnapshot snapshot) =>
      FarmaciasRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static FarmaciasRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      FarmaciasRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'FarmaciasRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is FarmaciasRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createFarmaciasRecordData({
  DateTime? fechaCreacion,
  String? logourl,
  String? nombreComercial,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'fecha_creacion': fechaCreacion,
      'logourl': logourl,
      'nombre_comercial': nombreComercial,
    }.withoutNulls,
  );

  return firestoreData;
}

class FarmaciasRecordDocumentEquality implements Equality<FarmaciasRecord> {
  const FarmaciasRecordDocumentEquality();

  @override
  bool equals(FarmaciasRecord? e1, FarmaciasRecord? e2) {
    return e1?.fechaCreacion == e2?.fechaCreacion &&
        e1?.logourl == e2?.logourl &&
        e1?.nombreComercial == e2?.nombreComercial;
  }

  @override
  int hash(FarmaciasRecord? e) => const ListEquality()
      .hash([e?.fechaCreacion, e?.logourl, e?.nombreComercial]);

  @override
  bool isValidKey(Object? o) => o is FarmaciasRecord;
}

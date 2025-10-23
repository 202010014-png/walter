import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ProductsRecord extends FirestoreRecord {
  ProductsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "imagen_url" field.
  String? _imagenUrl;
  String get imagenUrl => _imagenUrl ?? '';
  bool hasImagenUrl() => _imagenUrl != null;

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  // "precio_actual" field.
  double? _precioActual;
  double get precioActual => _precioActual ?? 0.0;
  bool hasPrecioActual() => _precioActual != null;

  // "updateAt" field.
  DateTime? _updateAt;
  DateTime? get updateAt => _updateAt;
  bool hasUpdateAt() => _updateAt != null;

  // "url_producto" field.
  String? _urlProducto;
  String get urlProducto => _urlProducto ?? '';
  bool hasUrlProducto() => _urlProducto != null;

  void _initializeFields() {
    _imagenUrl = snapshotData['imagen_url'] as String?;
    _nombre = snapshotData['nombre'] as String?;
    _precioActual = castToType<double>(snapshotData['precio_actual']);
    _updateAt = snapshotData['updateAt'] as DateTime?;
    _urlProducto = snapshotData['url_producto'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('products');

  static Stream<ProductsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ProductsRecord.fromSnapshot(s));

  static Future<ProductsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ProductsRecord.fromSnapshot(s));

  static ProductsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ProductsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ProductsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ProductsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ProductsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ProductsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createProductsRecordData({
  String? imagenUrl,
  String? nombre,
  double? precioActual,
  DateTime? updateAt,
  String? urlProducto,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'imagen_url': imagenUrl,
      'nombre': nombre,
      'precio_actual': precioActual,
      'updateAt': updateAt,
      'url_producto': urlProducto,
    }.withoutNulls,
  );

  return firestoreData;
}

class ProductsRecordDocumentEquality implements Equality<ProductsRecord> {
  const ProductsRecordDocumentEquality();

  @override
  bool equals(ProductsRecord? e1, ProductsRecord? e2) {
    return e1?.imagenUrl == e2?.imagenUrl &&
        e1?.nombre == e2?.nombre &&
        e1?.precioActual == e2?.precioActual &&
        e1?.updateAt == e2?.updateAt &&
        e1?.urlProducto == e2?.urlProducto;
  }

  @override
  int hash(ProductsRecord? e) => const ListEquality().hash(
      [e?.imagenUrl, e?.nombre, e?.precioActual, e?.updateAt, e?.urlProducto]);

  @override
  bool isValidKey(Object? o) => o is ProductsRecord;
}

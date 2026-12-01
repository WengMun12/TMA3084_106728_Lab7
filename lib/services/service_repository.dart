import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:servio/models/service_item.dart';

class ServiceRepository {
  ServiceRepository({FirebaseFirestore? firestore}) : _collection = (firestore ?? FirebaseFirestore.instance).collection('services');

  final CollectionReference<Map<String, dynamic>> _collection;

  Stream<List<ServiceItem>> watchServices(String uid) {
    return _collection.where('uid', isEqualTo: uid).snapshots().map((snapshot) {
      final items = snapshot.docs.map(ServiceItem.fromDoc).toList();
      items.sort((a, b) {
        final aTime = a.createdAt ?? DateTime.now();
        final bTime = b.createdAt ?? DateTime.now();
        return bTime.compareTo(aTime);
      });
      return items;
    });
  }

  Future<void> addService({
    required String uid,
    required String title,
    required String description,
    required String iconKey,
  }) {
    return _collection.add({
      'uid': uid,
      'title': title,
      'description': description,
      'iconKey': iconKey,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> updateService(String id, {
    required String title,
    required String description,
    required String iconKey,
  }) {
    return _collection.doc(id).update({
      'title': title,
      'description': description,
      'iconKey': iconKey,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> deleteService(String id) => _collection.doc(id).delete();
}
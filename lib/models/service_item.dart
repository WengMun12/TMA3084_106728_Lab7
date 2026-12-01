import 'package:cloud_firestore/cloud_firestore.dart';

import 'service_icons.dart';

class ServiceItem {
  const ServiceItem({
    required this.id,
    required this.uid,
    required this.title,
    required this.description,
    required this.iconKey,
    this.createdAt,
  });
  
  final String id;
  final String uid;
  final String title;
  final String description;
  final String iconKey;
  final DateTime? createdAt;
  
  factory ServiceItem.fromDoc(DocumentSnapshot<Map<String, dynamic>> doc) {
    final data = doc.data() ?? <String, dynamic>{};
    return ServiceItem(
      id: doc.id,
      uid: data['uid'] as String? ?? '',
      title: data['title'] as String? ?? '',
      description: data['description'] as String? ?? '',
      iconKey: data['iconKey'] as String? ?? kDefaultIconKey,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
    );
  }
}
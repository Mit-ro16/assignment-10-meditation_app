import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/category_entity.dart';
import '../../domain/repositories/category_repository.dart';
import '../models/category_model.dart';

class CategoryRepositoryImpl implements CategoryRepository {
  final FirebaseFirestore firestore;

  CategoryRepositoryImpl(this.firestore);

  @override
  Future<List<CategoryEntity>> getCategories() async {
    final snapshot = await firestore.collection('categories').get();
    return snapshot.docs
        .map((doc) => CategoryModel.fromJson(doc.data(), doc.id))
        .toList();
  }
}

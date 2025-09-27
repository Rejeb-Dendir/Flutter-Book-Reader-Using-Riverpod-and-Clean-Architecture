import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../reader/data/content_repository_impl.dart';
import '../../../reader/domain/repositories/content_repository.dart';

final contentRepositoryProvider = Provider<ContentRepository>((ref) {
  return AssetContentRepository();
});

final bookTextProvider = FutureProvider<String>((ref) async {
  final repo = ref.read(contentRepositoryProvider);
  return repo.loadBookText();
});

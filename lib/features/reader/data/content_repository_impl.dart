import 'package:flutter/services.dart' show rootBundle;
import '../../reader/domain/repositories/content_repository.dart';

class AssetContentRepository implements ContentRepository {
  static const String assetPath = 'assets/texts/alice_in_wonderland.txt';

  @override
  Future<String> loadBookText() async {
    return rootBundle.loadString(assetPath);
  }
}

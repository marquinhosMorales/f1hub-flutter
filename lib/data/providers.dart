import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/utils/face_alignment_service.dart';
import 'repositories/f1_repository.dart';
import 'repositories/wikipedia_repository.dart';

final f1RepositoryProvider = Provider<F1Repository>((ref) {
  return F1RepositoryImpl();
});

final wikipediaRepositoryProvider = Provider<WikipediaRepository>((ref) {
  return WikipediaRepositoryImpl();
});

final driverPhotoProvider = FutureProvider.family<DriverPhoto?, String>((ref, imageUrl) {
  return loadDriverPhoto(imageUrl);
});

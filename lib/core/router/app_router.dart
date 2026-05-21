import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../presentation/screens/home/home_screen.dart';
import '../../presentation/screens/animal_select/animal_select_screen.dart';
import '../../presentation/screens/animal_list/animal_list_screen.dart';
import '../../presentation/screens/animal_form/animal_form_screen.dart';
import '../../presentation/screens/image_upload/image_upload_screen.dart';
import '../../presentation/screens/paint_editor/paint_editor_screen.dart';
import '../../presentation/screens/review_save/review_save_args.dart';
import '../../presentation/screens/review_save/review_save_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      name: 'home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/animal-select',
      name: 'animal-select',
      builder: (context, state) => const AnimalSelectScreen(),
    ),
    GoRoute(
      path: '/animals',
      name: 'animal-list',
      builder: (context, state) {
        final args = state.extra as Map<String, dynamic>? ?? {};
        return AnimalListScreen(
          species: args['species'] as String? ?? 'all',
          selectMode: args['selectMode'] as bool? ?? false,
        );
      },
    ),
    GoRoute(
      path: '/animal-form',
      name: 'animal-form',
      builder: (context, state) {
        final args = state.extra as Map<String, dynamic>? ?? {};
        return AnimalFormScreen(
          animalId: args['animalId'] as String?,
          species: args['species'] as String? ?? 'pig',
          selectMode: args['selectMode'] as bool? ?? false,
        );
      },
    ),
    GoRoute(
      path: '/image-upload',
      name: 'image-upload',
      builder: (context, state) {
        final args = state.extra as Map<String, dynamic>? ?? {};
        return ImageUploadScreen(
          animalId: args['animalId'] as String? ?? '',
          species: args['species'] as String? ?? 'pig',
          tagId: args['tagId'] as String?,
        );
      },
    ),
    GoRoute(
      path: '/paint-editor',
      name: 'paint-editor',
      builder: (context, state) {
        final args = state.extra as Map<String, dynamic>;
        return PaintEditorScreen(
          animalId: args['animalId'] as String,
          species: args['species'] as String,
          imagePath: args['imagePath'] as String?,
          sessionId: args['sessionId'] as String?,
          csvPath: args['csvPath'] as String?,
        );
      },
    ),
    GoRoute(
      path: '/review-save',
      name: 'review-save',
      builder: (context, state) {
        final args = state.extra as ReviewSaveArgs;
        return ReviewSaveScreen(args: args);
      },
    ),
  ],
  errorBuilder: (context, state) => Scaffold(
    body: Center(child: Text('Page not found: ${state.uri}')),
  ),
);

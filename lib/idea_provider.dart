import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'generative_ai_service.dart';

// 1. A simple provider for our service class
final generativeAiServiceProvider = Provider<GenerativeAiService>((ref) {
  return GenerativeAiService();
});

// 2. An AsyncNotifierProvider to manage the state of the generated idea
final ideaProvider = AsyncNotifierProvider<IdeaNotifier, String>(() {
  return IdeaNotifier();
});


class IdeaNotifier extends AsyncNotifier<String> {
  // The initial state of our provider
  @override
  String build() {
    return 'Your brilliant idea will appear here...';
  }

  // A method to trigger the idea generation
  Future<void> generateNewIdea({required String topic}) async {
    // Set the state to loading
    state = const AsyncValue.loading();

    // Get the AI service from our simple provider
    final aiService = ref.read(generativeAiServiceProvider);

    // Update the state with the result of the API call
    state = await AsyncValue.guard(() async {
      final idea = await aiService.generateIdea(topic: topic);
      return idea ?? 'No idea generated.';
    });
  }
}

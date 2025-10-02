// lib/generative_ai_service.dart
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

class GenerativeAiService {
  final String? apiKey = dotenv.env['API_KEY'];

  Future<String?> generateIdea({required String topic}) async {
    if (apiKey == null || apiKey!.isEmpty) {
      throw 'API_KEY is not set in the .env file.';
    }

    final model = GenerativeModel(
      // We use gemini-2.5-flash here. It's fast and powerful.
      model: 'gemini-2.5-flash',
      apiKey: apiKey!,
    );

    final prompt =
        'Generate a novel and interesting hackathon project idea related to the topic of "$topic". '
        'If the topic is empty, generate an idea on any interesting tech topic. '
        'Provide a short, catchy name for the project and a 2-3 sentence description of what it does. '
        'Format the response as: **Project Name:** [Name] \n\n**Description:** [Description]';

    final content = [Content.text(prompt)];

    try {
      final response = await model.generateContent(content);
      return response.text;
    } catch (e) {
      print('Error generating content: $e');
      return 'Failed to generate idea. Please try again.';
    }
  }
}
import 'dart:convert';
import 'package:firebase_ai/firebase_ai.dart';

class AIService {

  final model = FirebaseAI.googleAI().generativeModel(
    model: 'gemini-2.5-flash',
  );

  Future<Map<String, dynamic>> generateTravelPlan(
      String destination,
      double days,
      double budget,
      int people,
      String type) async {

    final prompt = """
Plan a ${days.toInt()}-day trip to $destination with RM${budget.toInt()}
for $people people in $type style.
Suggest a detailed itinerary, food recommendations, and a budget breakdown.
Return ONLY JSON:
{
 "itinerary": "...",
 "food": "...",
 "budget": "..."
}
""";

    try {
      final response = await model.generateContent([
        Content.text(prompt),
      ]);

      String text = response.text ?? "{}";

      text = extractJson(text);

      return Map<String, dynamic>.from(jsonDecode(text));

    } catch (e) {
      print("AI ERROR: $e");

      return {
        "itinerary": "Unable to generate itinerary",
        "food": "Unavailable",
        "budget": "Unavailable"
      };
    }
  }

  String extractJson(String text) {
    text = text.replaceAll("```json", "").replaceAll("```", "");

    final start = text.indexOf("{");
    final end = text.lastIndexOf("}");

    if (start != -1 && end != -1) {
      return text.substring(start, end + 1);
    }

    return "{}";
  }
}
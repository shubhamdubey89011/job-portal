import 'dart:convert';
import 'package:http/http.dart' as http;

class GroqService {
  // Your existing key (you said keep it for now)
  final String apiKey = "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";

  Future<String> chatWithGroq(
      String message,
      List<Map<String, dynamic>> history,
      String mode,
      ) async {

    final url = Uri.parse("https://api.groq.com/openai/v1/chat/completions");

    /// Build system instruction based on mode
    final systemPrompt = """
You are CareerAI — an AI career assistant.
Current MODE: $mode

Behaviors:
• MOCK_INTERVIEW → Ask one interview question at a time. Give feedback after answers.
• JOB_RECOMMENDATIONS → Suggest jobs, skills, and career paths.
• RESUME_REVIEW → Analyze resume text, point out strengths & improvements.
• VOICE_INTERVIEW → Ask short natural interview questions.
• DEFAULT → Normal helpful chatting.
""";

    /// Build messages for Groq
    final List<Map<String, dynamic>> messages = [
      {"role": "system", "content": systemPrompt},
      ...history.map((m) => {
        "role": m["role"],
        "content": m["text"], // convert user/bot stored format → API format
      }),
      {"role": "user", "content": message}
    ];

    /// Make POST request
    final response = await http.post(
      url,
      headers: {
        "Authorization": "Bearer $apiKey",
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "model": "llama-3.3-70b-versatile",
        "messages": messages,
      }),
    );

    /// Error handling
    if (response.statusCode != 200) {
      return "❌ API Error: ${response.body}";
    }

    /// Safely parse response
    try {
      final data = jsonDecode(response.body);
      final content = data["choices"][0]["message"]["content"];

      if (content is String) return content;
      return content.toString();
    } catch (e) {
      return "❌ Failed to parse AI response: $e";
    }
  }
}

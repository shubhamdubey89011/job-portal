import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:new_learning_project/utils/widget_utils.dart';
import '../viewmodel/chatbot_controller.dart';

class ChatbotView extends StatelessWidget {
  final ChatbotController controller = Get.put(ChatbotController());
  final TextEditingController input = TextEditingController();
  final ScrollController scrollController = ScrollController();

  ChatbotView({super.key});



  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FE),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: Row(
          children: [
            Obx(
                  () => AnimatedScale(
                scale: controller.isBotAnimating.value ? 1.1 : 1.0,
                duration: const Duration(milliseconds: 250),
                child: SizedBox(
                  height: 40,
                  width: 40,
                  child: controller.isBotAnimating.value
                      ? Lottie.asset("assets/json/typing_bot.json")
                      : Lottie.asset("assets/json/idle_bot.json"),
                ),
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'Career Assistant AI',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),


      body: Column(
        children: [
          _modeSelector(),

          Expanded(
            child: Obx(() {
              return SingleChildScrollView(
                controller: scrollController,
                reverse: true,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 12,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ...controller.messages.map((m) {
                      final isUser = m["role"] == "user";

                      return Align(
                        alignment: isUser
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 6),
                          padding: const EdgeInsets.all(14),
                          constraints: const BoxConstraints(maxWidth: 300),
                          decoration: BoxDecoration(
                            color: isUser ? Colors.blue.shade600 : Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 4,
                                offset: Offset(1, 2),
                              ),
                            ],
                          ),
                          child: Text(
                            m["text"],
                            style: TextStyle(
                              color: isUser ? Colors.white : Colors.black87,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      );
                    }).toList(),

                    if (controller.isLoading.value)
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Row(
                          children: const [
                            _ThreeDotsTyping(),
                            SizedBox(width: 10),
                            Text(
                              "CareerAI is typing...",
                              style: TextStyle(color: Colors.black54),
                            ),
                          ],
                        ),
                      ),

                    if (controller.jobCards.isNotEmpty)
                      Column(
                        children: controller.jobCards
                            .map((job) => _jobCard(job))
                            .toList(),
                      ),

                    const SizedBox(height: 40),
                  ],
                ),
              );
            }),
          ),
          WidgetUtils.buildSuggestionChips((query) {
            controller.sendMessage(query);
            controller.scrollToBottom();
          }),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Row(
                children: [
                  const SizedBox(width: 0),

                  Expanded(
                    child: TextField(
                      controller: input,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (value) async {
                        final text = value.trim();
                        if (text.isEmpty) return;
                        await controller.sendMessage(text);
                        controller.scrollToBottom();
                        input.clear();
                      },
                      decoration: InputDecoration(
                        hintText: "Ask about jobs, interviews…",
                        fillColor: Colors.white,
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 8),

                  Container(
                    decoration: BoxDecoration(
                      color: Colors.blue.shade600,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.send, color: Colors.white),
                      onPressed: () async {
                        final text = input.text.trim();
                        if (text.isEmpty) return;
                        await controller.sendMessage(text);
                        controller.scrollToBottom();

                        input.clear();
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // MODE SELECTOR UI
  Widget _modeSelector() {
    return Container(
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 6)],
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _modeChip("Mock Interview", "MOCK_INTERVIEW", Colors.deepPurple),
            WidgetUtils.horizontalSpacing(10),
            _modeChip("Job Suggestions", "JOB_RECOMMENDATIONS", Colors.blue),
            WidgetUtils.horizontalSpacing(10),
            _modeChip("Resume Review", "RESUME_REVIEW", Colors.green),
            WidgetUtils.horizontalSpacing(10),
            // _modeChip("Voice Interview", "VOICE_INTERVIEW", Colors.orange),
          ],
        ),
      ),
    );
  }

  Widget _modeChip(String title, String value, Color color) {
    return Obx(() {
      final selected = controller.mode.value == value;
      return GestureDetector(
        onTap: () => controller.setMode(value),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: selected ? color : Colors.grey.shade200,
            borderRadius: BorderRadius.circular(12),
            boxShadow: selected
                ? [
                    BoxShadow(
                      color: color.withOpacity(0.3),
                      blurRadius: 8,
                      offset: Offset(0, 4),
                    ),
                  ]
                : [],
          ),
          child: Text(
            title,
            style: TextStyle(color: selected ? Colors.white : Colors.black87),
          ),
        ),
      );
    });
  }

  Widget _jobCard(Map<String, dynamic> job) {
    final title = job["title"] ?? job["jobTitle"] ?? "Unknown Role";
    final company = job["company"] ?? "";
    final summary = job["summary"] ?? job["description"] ?? "";
    final score = job["score"]?.toString() ?? "";

    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: Colors.blue.shade50,
              child: const Icon(Icons.work, color: Colors.blue),
            ),
            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 4),
                  Text(company, style: const TextStyle(color: Colors.black54)),
                  const SizedBox(height: 6),
                  Text(
                    summary,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 13),
                  ),
                ],
              ),
            ),

            if (score.isNotEmpty)
              Column(
                children: [
                  Text(
                    score,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const Text("Match", style: TextStyle(fontSize: 12)),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _ThreeDotsTyping extends StatelessWidget {
  const _ThreeDotsTyping();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _Dot(),
        const SizedBox(width: 4),
        _Dot(delay: 150),
        const SizedBox(width: 4),
        _Dot(delay: 300),
      ],
    );
  }
}

class _Dot extends StatefulWidget {
  final int delay;

  const _Dot({this.delay = 0});

  @override
  State<_Dot> createState() => _DotState();
}

class _DotState extends State<_Dot> with SingleTickerProviderStateMixin {
  late AnimationController c;

  @override
  void initState() {
    super.initState();
    c = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    Future.delayed(
      Duration(milliseconds: widget.delay),
      () => c.repeat(reverse: true),
    );
  }

  @override
  void dispose() {
    c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: c,
      child: Container(
        width: 6,
        height: 6,
        decoration: const BoxDecoration(
          color: Colors.black45,
          shape: BoxShape.circle,
        ),
      ),
    );
  }
}

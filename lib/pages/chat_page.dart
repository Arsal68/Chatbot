import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:perplexity_clone/widgets/answer_section.dart';
import 'package:perplexity_clone/widgets/side_bar.dart';
import 'package:perplexity_clone/widgets/sources_section.dart';

class ChatPage extends StatelessWidget {
  final String question;

  const ChatPage({
    super.key,
    required this.question,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF0A0014), // deep purple-black
              Color(0xFF2A0040), // richer purple
              Color(0xFF43006F), // vibrant purple
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isMobile = constraints.maxWidth < 430;

            return Row(
              children: [
                // Sidebar only on web AND only if width > 430px
                if (kIsWeb && !isMobile) const SideBar(),

                if (kIsWeb && !isMobile) const SizedBox(width: 40),

                // MAIN CONTENT
                Expanded(
                  child: SingleChildScrollView(
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: isMobile ? 16 : 40,
                        vertical: 20,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // QUESTION TITLE
                          Text(
                            question,
                            style: const TextStyle(
                              fontSize: 34,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFFF7F2FF),
                              height: 1.3,
                            ),
                          ),

                          const SizedBox(height: 32),

                          // SOURCES SECTION
                          Container(
                            padding: const EdgeInsets.all(22),
                            decoration: BoxDecoration(
                              color: const Color(0xFF150028),
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                color: Color(0xFF3F2A66),
                                width: 1.2,
                              ),
                            ),
                            child: const SourcesSection(),
                          ),

                          const SizedBox(height: 32),

                          // ANSWER SECTION
                          Container(
                            padding: const EdgeInsets.all(22),
                            decoration: BoxDecoration(
                              color: const Color(0xFF150028),
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                color: Color(0xFF3F2A66),
                                width: 1.2,
                              ),
                            ),
                            child: const AnswerSection(),
                          ),

                          const SizedBox(height: 40),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

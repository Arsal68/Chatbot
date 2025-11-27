import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:perplexity_clone/pages/chat_page.dart';
import 'package:perplexity_clone/services/chat_web_service.dart';
import 'package:perplexity_clone/widgets/search_bar_button.dart';

class SearchSection extends StatefulWidget {
  const SearchSection({super.key});

  @override
  State<SearchSection> createState() => _SearchSectionState();
}

class _SearchSectionState extends State<SearchSection> {
  final queryController = TextEditingController();

  @override
  void dispose() {
    super.dispose();
    queryController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isNarrow = screenWidth < 420;

    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: isNarrow ? 16 : 0,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Start typing...',
              textAlign: TextAlign.center,
              style: GoogleFonts.ibmPlexMono(
                fontSize: isNarrow ? 28 : 40,
                fontWeight: FontWeight.w400,
                height: 1.2,
                letterSpacing: -0.5,
                color: Colors.deepPurple[900],
              ),
            ),
            SizedBox(height: isNarrow ? 24 : 32),
            Container(
              width: isNarrow ? screenWidth * 0.9 : 700,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: Colors.deepPurple.shade200,
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.deepPurple.withOpacity(0.1),
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 14),
                    child: TextField(
                      controller: queryController,
                      style: TextStyle(
                        color: Colors.black87,
                        fontSize: isNarrow ? 14 : 16,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Search anything...',
                        hintStyle: TextStyle(
                          color: Colors.deepPurple[200],
                          fontSize: isNarrow ? 14 : 16,
                        ),
                        border: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: Row(
                      children: [
                        SearchBarButton(
                          icon: Icons.auto_awesome_outlined,
                          text: 'Focus',
                          textColor: Colors.deepPurple[700],
                          iconColor: Colors.deepPurple[700],
                        ),
                        SizedBox(width: 12),
                        SearchBarButton(
                          icon: Icons.add_circle_outline_outlined,
                          text: 'Attach',
                          textColor: Colors.deepPurple[700],
                          iconColor: Colors.deepPurple[700],
                        ),
                        Spacer(),
                        GestureDetector(
                          onTap: () {
                            final query = queryController.text.trim();
                            if (query.isNotEmpty) {
                              ChatWebService().chat(query);
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) =>
                                      ChatPage(question: query),
                                ),
                              );
                            }
                          },
                          child: Container(
                            padding: EdgeInsets.all(9),
                            decoration: BoxDecoration(
                              color: Colors.deepPurple[700],
                              borderRadius: BorderRadius.circular(40),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.deepPurple.withOpacity(0.5),
                                  blurRadius: 6,
                                  offset: Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.arrow_forward,
                              color: Colors.white,
                              size: 16,
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

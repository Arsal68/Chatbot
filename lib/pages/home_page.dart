import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:perplexity_clone/services/chat_web_service.dart';
import 'package:perplexity_clone/widgets/search_section.dart';
import 'package:perplexity_clone/widgets/side_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    ChatWebService().connect();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isNarrow = screenWidth < 420;

    return Scaffold(
      backgroundColor:
          const Color.fromARGB(255, 250, 250, 250), // Off-white background
      body: Row(
        children: [
          if (!isNarrow && kIsWeb) ...[
            // Sidebar visible only on wide screens
            SideBar(),
          ],
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: isNarrow ? 12 : 32,
                vertical: isNarrow ? 12 : 24,
              ),
              child: Column(
                children: [
                  Expanded(
                    child: SearchSection(),
                  ),
                  // Footer
                  Container(
                    padding: EdgeInsets.symmetric(
                      vertical: isNarrow ? 12 : 24,
                      horizontal: isNarrow ? 12 : 24,
                    ),
                    color: const Color.fromARGB(
                        49, 69, 5, 180), // subtle purple bg
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      spacing: isNarrow ? 8 : 20,
                      runSpacing: isNarrow ? 8 : 0,
                      children: [
                        _footerText("Pro", isNarrow),
                        _footerText("Enterprise", isNarrow),
                        _footerText("Store", isNarrow),
                        _footerText("Blog", isNarrow),
                        _footerText("Careers", isNarrow),
                        _footerText("English (English)", isNarrow),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _footerText(String text, bool isNarrow) {
    return Text(
      text,
      style: TextStyle(
        fontSize: isNarrow ? 12 : 14,
        color: Colors.deepPurple[800], // dark purple text
        fontWeight: FontWeight.w600,
        letterSpacing: 0.3,
      ),
    );
  }
}

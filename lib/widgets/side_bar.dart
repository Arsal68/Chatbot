import 'package:flutter/material.dart';
import 'package:perplexity_clone/widgets/side_bar_button.dart';

class SideBar extends StatefulWidget {
  const SideBar({super.key});

  @override
  State<SideBar> createState() => _SideBarState();
}

class _SideBarState extends State<SideBar> {
  bool isCollapsed = true;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: isCollapsed ? 64 : 180,
      decoration: const BoxDecoration(
        color: Color(0xFF0A0014), // deep purple-black
      ),
      child: Column(
        children: [
          const SizedBox(height: 16),

          // logo
          Icon(
            Icons.auto_awesome_mosaic,
            color: const Color(0xFFE9D7FF),
            size: isCollapsed ? 32 : 48,
          ),

          const SizedBox(height: 24),

          Expanded(
            child: Column(
              children: [
                SideBarButton(
                  isCollapsed: isCollapsed,
                  icon: Icons.home_outlined,
                  text: "Home",
                ),
                SideBarButton(
                  isCollapsed: isCollapsed,
                  icon: Icons.search,
                  text: "Search",
                ),
                SideBarButton(
                  isCollapsed: isCollapsed,
                  icon: Icons.explore_outlined,
                  text: "Discover",
                ),
                SideBarButton(
                  isCollapsed: isCollapsed,
                  icon: Icons.cloud_outlined,
                  text: "Library",
                ),
              ],
            ),
          ),

          GestureDetector(
            onTap: () {
              setState(() {
                isCollapsed = !isCollapsed;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              padding: const EdgeInsets.all(12),
              child: Icon(
                isCollapsed
                    ? Icons.keyboard_arrow_right
                    : Icons.keyboard_arrow_left,
                color: Colors.white,
                size: 26,
              ),
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}

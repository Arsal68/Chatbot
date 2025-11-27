import 'package:flutter/material.dart';

class SideBarButton extends StatefulWidget {
  final bool isCollapsed;
  final IconData icon;
  final String text;

  // new optional colors
  final Color iconColor;
  final Color textColor;

  const SideBarButton({
    super.key,
    required this.isCollapsed,
    required this.icon,
    required this.text,
    this.iconColor = const Color(0xFFD1C4E9), // default light purple
    this.textColor = const Color(0xFFF3EFFE), // soft white
  });

  @override
  State<SideBarButton> createState() => _SideBarButtonState();
}

class _SideBarButtonState extends State<SideBarButton> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: EdgeInsets.symmetric(
          vertical: 12,
          horizontal: widget.isCollapsed ? 0 : 14,
        ),
        margin: const EdgeInsets.symmetric(vertical: 4),
        decoration: BoxDecoration(
          color:
              isHovered ? Colors.white.withOpacity(0.08) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisAlignment: widget.isCollapsed
              ? MainAxisAlignment.center
              : MainAxisAlignment.start,
          children: [
            Icon(
              widget.icon,
              color: widget.iconColor,
              size: 22,
            ),
            if (!widget.isCollapsed) ...[
              const SizedBox(width: 12),
              Text(
                widget.text,
                style: TextStyle(
                  fontSize: 17,
                  color: widget.textColor,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }
}

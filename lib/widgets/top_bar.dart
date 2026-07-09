import 'package:flutter/material.dart';
import '../models/dashboard_models.dart';
import '../theme/app_theme.dart';
import '../theme/breakpoints.dart';
import '../theme/theme_controller.dart';

class DashboardTopBar extends StatefulWidget {
  final VoidCallback? onMenuTap;
  const DashboardTopBar({super.key, this.onMenuTap});

  @override
  State<DashboardTopBar> createState() => _DashboardTopBarState();
}

class _DashboardTopBarState extends State<DashboardTopBar> {
  final GlobalKey _messageKey = GlobalKey();
  final GlobalKey _notificationKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final isMobile = Breakpoints.isMobile(context);
    return Row(
      children: [
        if (isMobile)
          IconButton(
            onPressed: widget.onMenuTap,
            icon: Icon(Icons.menu_rounded, color: AppColors.textDark),
          ),
        Text('Home',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.textGrey)),
        const SizedBox(width: 24),
        if (!isMobile)
          Expanded(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 420),
              decoration: BoxDecoration(
                color: AppColors.cardBg,
                borderRadius: BorderRadius.circular(AppRadii.pill),
                border: Border.all(color: AppColors.borderGrey),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      style: TextStyle(color: AppColors.textDark),
                      decoration: InputDecoration(
                        hintText: 'Search',
                        border: InputBorder.none,
                        hintStyle: TextStyle(color: AppColors.textGrey),
                      ),
                    ),
                  ),
                  Icon(Icons.search_rounded, color: AppColors.textGrey),
                ],
              ),
            ),
          )
        else
          const Spacer(),
        const SizedBox(width: 16),
        _iconButton(
          key: _messageKey,
          icon: Icons.mail_outline_rounded,
          badgeCount: sampleMessages.where((m) => m.unread).length,
          onTap: () => _showDropdown(context, _messageKey, _MessagesPanel()),
        ),
        _iconButton(
          key: _notificationKey,
          icon: Icons.notifications_none_rounded,
          badgeCount: sampleNotifications.length,
          onTap: () => _showDropdown(context, _notificationKey, _NotificationsPanel()),
        ),
        _iconButton(
          icon: ThemeController.instance.isDark
              ? Icons.light_mode_outlined
              : Icons.dark_mode_outlined,
          onTap: () => setState(() => ThemeController.instance.toggle()),
        ),
        const SizedBox(width: 8),
        const CircleAvatar(
          radius: 18,
          backgroundColor: Color(0xFFE9E4FF),
          child: Icon(Icons.person, color: AppColors.primaryPurple, size: 20),
        ),
      ],
    );
  }

  void _showDropdown(BuildContext context, GlobalKey anchorKey, Widget panel) {
    final renderBox = anchorKey.currentContext?.findRenderObject() as RenderBox?;
    if (renderBox == null) return;
    final offset = renderBox.localToGlobal(Offset.zero);
    final size = renderBox.size;

    final overlay = Overlay.of(context);
    late OverlayEntry entry;
    entry = OverlayEntry(
      builder: (ctx) => Stack(
        children: [
          // Tap outside to dismiss
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: () => entry.remove(),
            ),
          ),
          Positioned(
            top: offset.dy + size.height + 8,
            left: offset.dx + size.width - 320 < 12 ? 12 : offset.dx + size.width - 320,
            child: Material(
              color: Colors.transparent,
              child: panel,
            ),
          ),
        ],
      ),
    );
    overlay.insert(entry);
  }

  Widget _iconButton({Key? key, required IconData icon, int badgeCount = 0, VoidCallback? onTap}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: InkWell(
        key: key,
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: 40,
          height: 40,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.cardBg,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.borderGrey),
                ),
                child: Icon(icon, size: 18, color: AppColors.textDark),
              ),
              if (badgeCount > 0)
                Positioned(
                  right: -2,
                  top: -2,
                  child: Container(
                    padding: const EdgeInsets.all(3),
                    decoration: const BoxDecoration(
                      color: Color(0xFFE8536B),
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
                    child: Text(
                      '$badgeCount',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DropdownPanel extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const _DropdownPanel({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      constraints: const BoxConstraints(maxHeight: 380),
      decoration: BoxDecoration(
        color: AppColors.cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.borderGrey),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.12), blurRadius: 24, offset: const Offset(0, 8)),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
            child: Text(title,
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14, color: AppColors.textDark)),
          ),
          Divider(height: 1, color: AppColors.borderGrey),
          Flexible(
            child: SingleChildScrollView(
              child: Column(children: children),
            ),
          ),
        ],
      ),
    );
  }
}

class _MessagesPanel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _DropdownPanel(
      title: 'Messages',
      children: sampleMessages
          .map((m) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: const Color(0xFFE9E4FF),
              child: Text(
                m.sender.split(' ').map((s) => s[0]).take(2).join(),
                style: const TextStyle(color: AppColors.primaryPurple, fontSize: 11, fontWeight: FontWeight.w700),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(m.sender,
                            style: TextStyle(
                                fontWeight: FontWeight.w700, fontSize: 12.5, color: AppColors.textDark)),
                      ),
                      if (m.unread)
                        Container(
                          width: 7,
                          height: 7,
                          decoration: const BoxDecoration(
                              color: Color(0xFFE8536B), shape: BoxShape.circle),
                        ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(m.preview,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 11.5, color: AppColors.textGrey)),
                  const SizedBox(height: 2),
                  Text(m.time, style: TextStyle(fontSize: 10.5, color: AppColors.textGrey)),
                ],
              ),
            ),
          ],
        ),
      ))
          .toList(),
    );
  }
}

class _NotificationsPanel extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return _DropdownPanel(
      title: 'Notifications',
      children: sampleNotifications
          .map((n) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: AppColors.primaryPurple.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(n.icon, size: 16, color: AppColors.primaryPurple),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(n.title,
                      style: TextStyle(
                          fontWeight: FontWeight.w700, fontSize: 12.5, color: AppColors.textDark)),
                  const SizedBox(height: 2),
                  Text(n.subtitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 11.5, color: AppColors.textGrey)),
                  const SizedBox(height: 2),
                  Text(n.time, style: TextStyle(fontSize: 10.5, color: AppColors.textGrey)),
                ],
              ),
            ),
          ],
        ),
      ))
          .toList(),
    );
  }
}
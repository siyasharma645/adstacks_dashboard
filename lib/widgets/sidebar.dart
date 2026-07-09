import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SidebarItem {
  final IconData icon;
  final String label;
  const SidebarItem(this.icon, this.label);
}

const _navItems = [
  SidebarItem(Icons.home_rounded, 'Home'),
  SidebarItem(Icons.groups_rounded, 'Employees'),
  SidebarItem(Icons.event_available_rounded, 'Attendance'),
  SidebarItem(Icons.summarize_rounded, 'Summary'),
  SidebarItem(Icons.info_outline_rounded, 'Information'),
];

class Sidebar extends StatefulWidget {
  final bool isDrawer;
  const Sidebar({super.key, this.isDrawer = false});

  @override
  State<Sidebar> createState() => _SidebarState();
}

class _SidebarState extends State<Sidebar> {
  int selected = 0;
  bool workspacesOpen = true;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.isDrawer ? null : 250,
      color: AppColors.sidebarBg,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [AppColors.bannerGradientStart, AppColors.bannerGradientEnd],
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(Icons.bolt_rounded, color: Colors.white, size: 20),
                ),
                const SizedBox(width: 10),
                Text('Adstacks',
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18, color: AppColors.textDark)),
              ],
            ),
            const SizedBox(height: 28),
            Center(
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 34,
                    backgroundColor: Color(0xFFE9E4FF),
                    child: Icon(Icons.person, size: 36, color: AppColors.primaryPurple),
                  ),
                  const SizedBox(height: 10),
                  Text('Pooja Mishra',
                      style: TextStyle(fontWeight: FontWeight.w700, color: AppColors.textDark)),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.bg,
                      borderRadius: BorderRadius.circular(AppRadii.pill),
                    ),
                    child: Text('Admin',
                        style: TextStyle(fontSize: 12, color: AppColors.textGrey, fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            ...List.generate(_navItems.length, (i) {
              final item = _navItems[i];
              final isSelected = selected == i;
              return Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Material(
                  color: isSelected ? AppColors.primaryPurple.withOpacity(0.08) : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => setState(() => selected = i),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                      child: Row(
                        children: [
                          Icon(item.icon,
                              size: 20,
                              color: isSelected ? AppColors.primaryPurple : AppColors.textGrey),
                          const SizedBox(width: 14),
                          Text(
                            item.label,
                            style: TextStyle(
                              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                              color: isSelected ? AppColors.primaryPurple : AppColors.textDark,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: 16),
            InkWell(
              onTap: () => setState(() => workspacesOpen = !workspacesOpen),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('WORKSPACES',
                      style: TextStyle(
                          fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.textGrey, letterSpacing: 0.5)),
                  Icon(workspacesOpen ? Icons.remove : Icons.add, size: 18, color: AppColors.textGrey),
                ],
              ),
            ),
            if (workspacesOpen) ...[
              const SizedBox(height: 12),
              _workspaceTile('Adstacks'),
              _workspaceTile('Finance'),
            ],
            const SizedBox(height: 28),
            _bottomTile(Icons.settings_outlined, 'Setting'),
            _bottomTile(Icons.logout_rounded, 'Logout'),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }

  Widget _workspaceTile(String name) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Row(
      children: [
        Icon(Icons.folder_outlined, size: 18, color: AppColors.textGrey),
        const SizedBox(width: 12),
        Text(name, style: TextStyle(color: AppColors.textDark, fontWeight: FontWeight.w500)),
        const Spacer(),
        Icon(Icons.keyboard_arrow_down_rounded, size: 18, color: AppColors.textGrey),
      ],
    ),
  );

  Widget _bottomTile(IconData icon, String label) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 8),
    child: Row(
      children: [
        Icon(icon, size: 20, color: AppColors.textGrey),
        const SizedBox(width: 14),
        Text(label, style: TextStyle(color: AppColors.textDark, fontWeight: FontWeight.w500)),
      ],
    ),
  );
}
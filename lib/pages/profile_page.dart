import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final box = GetStorage();
    final String username = box.read('username') ?? 'Fenti Ariyani';
    final String email = (box.read('email') ?? '').toString();
    final parts = username.trim().split(RegExp(r'\s+')).where((e) => e.isNotEmpty).take(2);
    final String initials = parts.isNotEmpty ? parts.map((e) => e[0].toUpperCase()).join() : 'FA';
    const bubbles = [
      (null, -28.0, -35.0, null, 155.0, Color(0xFF38BDF8), 0.16),
      (null, 68.0, -22.0, null, 92.0, Color(0xFFA5B4FC), 0.14),
      (null, 18.0, null, -32.0, 118.0, Color(0xFF22D3EE), 0.13),
      (null, 115.0, null, 18.0, 52.0, Colors.white, 0.08),
      (-25.0, null, null, -35.0, 135.0, Color(0xFF60A5FA), 0.15),
      (55.0, null, -18.0, null, 78.0, Color(0xFF818CF8), 0.13),
      (16.0, null, 78.0, null, 46.0, Color(0xFF67E8F9), 0.12),
      (92.0, null, null, 20.0, 36.0, Colors.white, 0.07),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FC),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 650),
            curve: Curves.easeOutCubic,
            builder: (_, v, child) => Opacity(opacity: v, child: Transform.translate(offset: Offset(0, 14 * (1 - v)), child: child)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Profil', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Color(0xFF0F172A), letterSpacing: -0.5)),
                    _iconBtn(Icons.settings_outlined, () {}),
                  ],
                ),
                const SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Color(0xFF1E1B4B), Color(0xFF4338CA), Color(0xFF3B82F6)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                    borderRadius: BorderRadius.circular(26),
                    boxShadow: [BoxShadow(color: const Color(0xFF4338CA).withValues(alpha: 0.26), blurRadius: 24, offset: const Offset(0, 10))],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(26),
                    child: Stack(
                      children: [
                        ...bubbles.map((b) => Positioned(
                          left: b.$1, right: b.$2, top: b.$3, bottom: b.$4,
                          child: Container(width: b.$5, height: b.$5, decoration: BoxDecoration(shape: BoxShape.circle, color: b.$6.withValues(alpha: b.$7))),
                        )),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 26),
                          child: Center(
                            child: Column(
                              children: [
                                Stack(
                                  alignment: Alignment.bottomRight,
                                  children: [
                                    Container(
                                      width: 88, height: 88, padding: const EdgeInsets.all(3),
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.white.withValues(alpha: 0.25),
                                        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.14), blurRadius: 14, offset: const Offset(0, 5))],
                                      ),
                                      child: Container(
                                        decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                                        alignment: Alignment.center,
                                        child: Text(initials, style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w900, color: Color(0xFF4338CA), letterSpacing: -0.5)),
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.all(5),
                                      decoration: BoxDecoration(color: const Color(0xFF10B981), shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 2.5)),
                                      child: const Icon(Icons.check_rounded, color: Colors.white, size: 12),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 15),
                                Text(username, textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 20.5, fontWeight: FontWeight.w800, color: Colors.white, letterSpacing: -0.3)),
                                const SizedBox(height: 5),
                                Text(email, textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Colors.white.withValues(alpha: 0.85))),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const Padding(
                  padding: EdgeInsets.only(left: 4, bottom: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Detail Informasi Akun', style: TextStyle(fontSize: 17.5, fontWeight: FontWeight.w800, color: Color(0xFF0F172A), letterSpacing: -0.3)),
                      SizedBox(height: 2),
                      Text('Identitas dan status akses pengguna', style: TextStyle(fontSize: 12, color: Color(0xFF64748B))),
                    ],
                  ),
                ),
                _HoverInfoTile(Icons.person_outline_rounded, const [Color(0xFF2563EB), Color(0xFF60A5FA)], const Color(0xFF3B82F6), const Color(0xFF1D4ED8), 'Username', username),
                const SizedBox(height: 14),
                _HoverInfoTile(Icons.email_outlined, const [Color(0xFF4F46E5), Color(0xFF818CF8)], const Color(0xFF6366F1), const Color(0xFF4338CA), 'Email', email),
                const SizedBox(height: 14),
                _HoverInfoTile(Icons.verified_user_outlined, const [Color(0xFF059669), Color(0xFF34D399)], const Color(0xFF10B981), const Color(0xFF047857), 'Status Akun', 'Pengguna', badge: 'Aktif'),
                const SizedBox(height: 30),
                Container(
                  width: double.infinity, height: 54,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [BoxShadow(color: const Color(0xFFEF4444).withValues(alpha: 0.22), blurRadius: 18, offset: const Offset(0, 7))],
                  ),
                  child: ElevatedButton.icon(
                    onPressed: () => _showLogoutDialog(context),
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFEF4444), elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18))),
                    icon: const Icon(Icons.logout_rounded, color: Colors.white, size: 20),
                    label: const Text('Logout', style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w700, color: Colors.white, letterSpacing: 0.3)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _iconBtn(IconData icon, VoidCallback onTap) => Material(
    color: Colors.white,
    borderRadius: BorderRadius.circular(13),
    child: InkWell(
      borderRadius: BorderRadius.circular(13),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(9),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(13),
          border: Border.all(color: const Color(0xFFE2E8F0)),
          boxShadow: [BoxShadow(color: const Color(0xFF0F172A).withValues(alpha: 0.03), blurRadius: 8, offset: const Offset(0, 2))],
        ),
        child: Icon(icon, size: 19, color: const Color(0xFF334155)),
      ),
    ),
  );

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        backgroundColor: Colors.transparent,
        elevation: 0,
        insetPadding: const EdgeInsets.symmetric(horizontal: 24),
        child: Center(
          child: Container(
            width: 420, padding: const EdgeInsets.all(26),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [BoxShadow(color: const Color(0xFF0F172A).withValues(alpha: 0.15), blurRadius: 30, offset: const Offset(0, 10))],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(width: 56, height: 56, decoration: const BoxDecoration(color: Color(0xFFFEE2E2), shape: BoxShape.circle), child: const Icon(Icons.logout_rounded, color: Color(0xFFEF4444), size: 26)),
                const SizedBox(height: 16),
                const Text('Keluar Akun', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF0F172A))),
                const SizedBox(height: 8),
                const Text('Apakah Anda yakin ingin keluar dari aplikasi SIMARU?', textAlign: TextAlign.center, style: TextStyle(fontSize: 13.5, color: Color(0xFF64748B), height: 1.4)),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 44,
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          style: OutlinedButton.styleFrom(side: const BorderSide(color: Color(0xFFCBD5E1)), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                          child: const Text('Batal', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF475569))),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SizedBox(
                        height: 44,
                        child: ElevatedButton(
                          onPressed: () { GetStorage().erase(); Navigator.pop(context); Get.offAllNamed('/login'); },
                          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFEF4444), elevation: 0, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                          child: const Text('Ya, Keluar', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white)),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _HoverInfoTile extends StatefulWidget {
  final IconData icon;
  final List<Color> grad;
  final Color hoverBorder, accent;
  final String label, value;
  final String? badge;
  const _HoverInfoTile(this.icon, this.grad, this.hoverBorder, this.accent, this.label, this.value, {this.badge});

  @override
  State<_HoverInfoTile> createState() => _HoverInfoTileState();
}

class _HoverInfoTileState extends State<_HoverInfoTile> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(0, _hover ? -2 : 0, 0),
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: _hover ? widget.hoverBorder : const Color(0xFFE2E8F0), width: _hover ? 1.7 : 1.2),
          boxShadow: [BoxShadow(color: widget.accent.withValues(alpha: _hover ? 0.12 : 0.04), blurRadius: _hover ? 20 : 14, offset: Offset(0, _hover ? 8 : 4))],
        ),
        child: Row(
          children: [
            Container(
              width: 46, height: 46,
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: widget.grad, begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(14),
                boxShadow: [BoxShadow(color: widget.accent.withValues(alpha: _hover ? 0.32 : 0.22), blurRadius: 10, offset: const Offset(0, 4))],
              ),
              child: Icon(widget.icon, color: Colors.white, size: 22),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.label, style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w600, color: Color(0xFF64748B))),
                  const SizedBox(height: 2),
                  Text(widget.value, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w800, color: Color(0xFF0F172A), letterSpacing: -0.2)),
                ],
              ),
            ),
            if (widget.badge != null) ...[
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: widget.accent.withValues(alpha: 0.10), borderRadius: BorderRadius.circular(20)),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircleAvatar(radius: 3, backgroundColor: widget.accent),
                    const SizedBox(width: 5),
                    Text(widget.badge!, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: widget.accent)),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
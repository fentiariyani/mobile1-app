import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mobile1/controllers/dashboard_controller.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final c = Get.put(DashboardController());

    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 120),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Dashboard', style: TextStyle(fontSize: 25, fontWeight: FontWeight.w900, color: Color(0xFF0F172A), letterSpacing: -0.6)),
                  Row(
                    children: [
                      _iconBtn(Icons.refresh_rounded, () => c.onInit()),
                      const SizedBox(width: 10),
                      Stack(
                        children: [
                          _iconBtn(Icons.notifications_none_rounded, () {}),
                          Positioned(right: 9, top: 9, child: Container(width: 7.5, height: 7.5, decoration: BoxDecoration(color: const Color(0xFF4F46E5), shape: BoxShape.circle, border: Border.all(color: Colors.white, width: 1.3)))),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              TweenAnimationBuilder<double>(
                tween: Tween(begin: 0.0, end: 1.0),
                duration: const Duration(milliseconds: 650),
                curve: Curves.easeOutCubic,
                builder: (_, v, child) => Opacity(opacity: v, child: Transform.translate(offset: Offset(0, 16 * (1 - v)), child: child)),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [Color(0xFF1E1B4B), Color(0xFF3730A3), Color(0xFF4F46E5), Color(0xFF0284C7)], stops: [0.0, 0.36, 0.72, 1.0], begin: Alignment.topLeft, end: Alignment.bottomRight),
                    borderRadius: BorderRadius.circular(26),
                    boxShadow: [BoxShadow(color: const Color(0xFF3730A3).withValues(alpha: 0.28), blurRadius: 26, offset: const Offset(0, 11))],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(26),
                    child: Stack(
                      children: [
                        Positioned(right: -35, top: -45, child: Container(width: 180, height: 180, decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [const Color(0xFF38BDF8).withValues(alpha: 0.34), Colors.transparent])))),
                        Positioned(right: 68, top: -22, child: Container(width: 86, height: 86, decoration: BoxDecoration(shape: BoxShape.circle, color: const Color(0xFFA5B4FC).withValues(alpha: 0.14)))),
                        Positioned(right: 45, bottom: -60, child: Container(width: 145, height: 145, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.09)))),
                        Positioned(right: -20, bottom: -50, child: Container(width: 125, height: 125, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.white.withValues(alpha: 0.14), width: 14)))),
                        Positioned(right: 118, bottom: 18, child: Container(width: 44, height: 44, decoration: BoxDecoration(shape: BoxShape.circle, color: const Color(0xFF67E8F9).withValues(alpha: 0.14)))),
                        Positioned(left: -24, bottom: -32, child: Container(width: 105, height: 105, decoration: BoxDecoration(shape: BoxShape.circle, color: const Color(0xFF60A5FA).withValues(alpha: 0.13)))),
                        Positioned(left: 56, top: -22, child: Container(width: 68, height: 68, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.07)))),
                        Positioned(left: 22, top: 68, child: Container(width: 34, height: 34, decoration: BoxDecoration(shape: BoxShape.circle, color: const Color(0xFF38BDF8).withValues(alpha: 0.14)))),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
                          child: Row(
                            children: [
                              Container(
                                width: 66,
                                height: 66,
                                padding: const EdgeInsets.all(3),
                                decoration: BoxDecoration(shape: BoxShape.circle, gradient: LinearGradient(colors: [Colors.white.withValues(alpha: 0.75), Colors.white.withValues(alpha: 0.2)], begin: Alignment.topLeft, end: Alignment.bottomRight)),
                                child: Container(decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle), child: const Icon(Icons.person_rounded, size: 36, color: Color(0xFF3730A3))),
                              ),
                              const SizedBox(width: 18),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text('Selamat Datang,', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Colors.white.withValues(alpha: 0.88))),
                                        const SizedBox(width: 8),
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 2.5),
                                          decoration: BoxDecoration(color: const Color(0xFF10B981).withValues(alpha: 0.24), borderRadius: BorderRadius.circular(20), border: Border.all(color: const Color(0xFF6EE7B7).withValues(alpha: 0.55))),
                                          child: const Row(mainAxisSize: MainAxisSize.min, children: [CircleAvatar(radius: 2.5, backgroundColor: Color(0xFF6EE7B7)), SizedBox(width: 4), Text('Online', style: TextStyle(fontSize: 9.5, fontWeight: FontWeight.w700, color: Colors.white))]),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    Obx(() => Text(c.username.value.isNotEmpty ? c.username.value : 'Fenti Ariyani', maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.white, letterSpacing: -0.4))),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 26),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Ringkasan Informasi', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF0F172A), letterSpacing: -0.35)),
                      SizedBox(height: 2),
                      Text('Statistik real-time sistem SIMARU', style: TextStyle(fontSize: 12, color: Color(0xFF64748B))),
                    ],
                  ),
                  _iconBtn(Icons.tune_rounded, () => c.onInit()),
                ],
              ),
              const SizedBox(height: 16),
              _BentoDockedCard('Total User', 'Jumlah pengguna aktif terdaftar', c.totalUser, Icons.people_alt_rounded, const Color(0xFF3B82F6), const [Color(0xFF2563EB), Color(0xFF60A5FA)], const Color(0xFF1D4ED8)),
              const SizedBox(height: 14),
              _BentoDockedCard('Total Ruangan', 'Daftar fasilitas ruangan sistem', c.totalRuangan, Icons.meeting_room_rounded, const Color(0xFFF97316), const [Color(0xFFEA580C), Color(0xFFFB923C)], const Color(0xFFC2410C)),
              const SizedBox(height: 14),
              _BentoDockedCard('Total Booking', 'Riwayat transaksi pemesanan', c.totalBooking, Icons.bookmarks_rounded, const Color(0xFF8B5CF6), const [Color(0xFF7C3AED), Color(0xFFA78BFA)], const Color(0xFF6D28D9)),
              const SizedBox(height: 14),
              _BentoDockedCard('Ruangan Tersedia', 'Siap digunakan hari ini', c.tersedia, Icons.check_circle_rounded, const Color(0xFF10B981), const [Color(0xFF059669), Color(0xFF34D399)], const Color(0xFF047857)),
            ],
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
          child: Container(padding: const EdgeInsets.all(9.5), decoration: BoxDecoration(borderRadius: BorderRadius.circular(13), border: Border.all(color: const Color(0xFFE2E8F0)), boxShadow: [BoxShadow(color: const Color(0xFF0F172A).withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 3))]), child: Icon(icon, size: 19, color: const Color(0xFF1E293B))),
        ),
      );
}

class _BentoDockedCard extends StatefulWidget {
  final String title, subtitle;
  final RxInt value;
  final IconData icon;
  final Color borderAccent, accent;
  final List<Color> grad;
  const _BentoDockedCard(this.title, this.subtitle, this.value, this.icon, this.borderAccent, this.grad, this.accent);

  @override
  State<_BentoDockedCard> createState() => _BentoDockedCardState();
}

class _BentoDockedCardState extends State<_BentoDockedCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    const cardRadius = BorderRadius.only(topLeft: Radius.circular(8), topRight: Radius.circular(22), bottomLeft: Radius.circular(22), bottomRight: Radius.circular(8));
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        transform: Matrix4.translationValues(_hover ? 3 : 0, _hover ? -2 : 0, 0),
        decoration: BoxDecoration(
          color: _hover ? widget.accent.withValues(alpha: 0.065) : Colors.white,
          borderRadius: cardRadius,
          border: Border.all(color: _hover ? widget.accent.withValues(alpha: 0.85) : widget.borderAccent.withValues(alpha: 0.45), width: 1.3),
          boxShadow: [BoxShadow(color: widget.accent.withValues(alpha: _hover ? 0.14 : 0.045), blurRadius: _hover ? 22 : 14, offset: Offset(0, _hover ? 8 : 4))],
        ),
        child: ClipRRect(
          borderRadius: cardRadius,
          child: IntrinsicHeight(
            child: Row(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 0, 16),
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(gradient: LinearGradient(colors: widget.grad, begin: Alignment.topLeft, end: Alignment.bottomRight), borderRadius: const BorderRadius.only(topLeft: Radius.circular(6), topRight: Radius.circular(15), bottomLeft: Radius.circular(15), bottomRight: Radius.circular(6))),
                    child: Icon(widget.icon, color: Colors.white, size: 23),
                  ),
                ),
                const SizedBox(width: 15),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(widget.title, style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.w800, color: Color(0xFF0F172A), letterSpacing: -0.2)),
                        const SizedBox(height: 3),
                        Text(widget.subtitle, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: Color(0xFF64748B))),
                      ],
                    ),
                  ),
                ),
                Container(
                  width: 78,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: widget.accent.withValues(alpha: _hover ? 0.14 : 0.06),
                    border: Border(left: BorderSide(color: widget.accent.withValues(alpha: 0.16)), right: BorderSide(color: widget.accent, width: 4)),
                  ),
                  alignment: Alignment.center,
                  child: Obx(() => Text('${widget.value.value}', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900, color: widget.accent, letterSpacing: -0.5))),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
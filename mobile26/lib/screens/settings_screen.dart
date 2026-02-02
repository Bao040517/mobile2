import 'package:flutter/material.dart';
import 'package:mobile2/screens/login_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Container(
      height: MediaQuery.of(context).size.height * 0.92,
      decoration: BoxDecoration(
        color: isDarkMode ? const Color(0xFF121214) : Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Column(
              children: [
                Container(
                  width: 48,
                  height: 6,
                  decoration: BoxDecoration(
                    color: Colors.grey[400]?.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                const SizedBox(height: 12),
                const Text('Cài đặt', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
              child: Column(
                children: [
                  _buildPremiumCard(context),
                  const SizedBox(height: 24),
                  _buildProfileCard(context),
                  const SizedBox(height: 24),
                  _buildRecognitionToolCard(context),
                  const SizedBox(height: 24),
                  _buildSettingsGroup1(),
                  const SizedBox(height: 24),
                  _buildSettingsGroup2(context),
                  const SizedBox(height: 24),
                  _buildSettingsGroup3(),
                  const SizedBox(height: 24),
                  _buildSettingsGroup4(),
                   const SizedBox(height: 24),
                  _buildLogoutButton(context),
                  const SizedBox(height: 24),
                  const Text('Parroto 1.8.1 (124) 💖 Parroto Team', style: TextStyle(fontSize: 12, color: Colors.grey)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPremiumCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark ? Colors.white.withOpacity(0.05) : Colors.grey[50],
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Theme.of(context).brightness == Brightness.dark ? Colors.white.withOpacity(0.1) : Colors.grey[200]!),
      ),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                colors: [Color(0xFFFBBF24), Color(0xFFF97316)],
                begin: Alignment.topLeft, 
                end: Alignment.bottomRight
              ),
            ),
            child: const Icon(Icons.workspace_premium_rounded, color: Colors.white, size: 32),
          ),
          const SizedBox(height: 16),
          const Text('Nâng cấp Premium', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Mở khóa học tập không giới hạn', style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 16),
           Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: const [
              _FeatureChip(icon: Icons.all_inclusive, label: '1.000+ bài học'),
              _FeatureChip(icon: Icons.record_voice_over, label: 'Phát âm AI'),
              _FeatureChip(icon: Icons.block, label: 'Không quảng cáo'),
            ],
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: const Color(0xFF3B82F6),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))
              ),
              child: const Text('Đăng ký ngay', style: TextStyle(fontSize: 18, color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileCard(BuildContext context) {
    return _SettingsContainer(
      child: Row(
        children: [
          const CircleAvatar(
            radius: 28,
            backgroundColor: Colors.orange,
            child: Text('B', style: TextStyle(fontSize: 24, color: Colors.white, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Bao Duong Duc', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                SizedBox(height: 4),
                 Row(
                  children: [
                    // Add Google icon here if available or use a placeholder
                    Icon(Icons.login, size: 14, color: Colors.grey), 
                    SizedBox(width: 4),
                    Text('Đã đăng nhập bằng Google', style: TextStyle(color: Colors.grey, fontSize: 12)),
                  ],
                )
              ],
            ),
          ),
          Icon(Icons.chevron_right_rounded, color: Colors.grey[400]),
        ],
      ),
    );
  }
  
  Widget _buildRecognitionToolCard(BuildContext context) {
    return _SettingsContainer(
      isPadded: false,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text('Công cụ nhận dạng', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1.2)),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Expanded(
                  flex: 3,
                  child: Text(
                    'Mô hình AI nâng cao, độ chính xác vượt trội, yêu cầu iOS 17+ và thiết bị mới hơn',
                    style: TextStyle(fontSize: 12, color: Colors.grey, height: 1.5),
                  ),
                ),
                const SizedBox(width: 16),
                TextButton(
                  onPressed: () {},
                  child: const Row(
                    children: [
                      Text('Công cụ AI'),
                      Icon(Icons.unfold_more, size: 16),
                    ],
                  ),
                ),
              ],
            ),
            const Divider(height: 32),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                     Text('Quản lý các mô hình AI', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
                     SizedBox(height: 4),
                     Text('Đã tải xuống 1 mô hình', style: TextStyle(fontSize: 12, color: Colors.green)),
                  ],
                ),
                Row(
                  children: [
                    const Icon(Icons.cloud_download_outlined, color: Color(0xFF3B82F6), size: 24),
                    const SizedBox(width: 8),
                    Icon(Icons.chevron_right_rounded, color: Colors.grey[400]),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingsGroup1() {
    return _SettingsContainer(
      isPadded: false,
      child: Column(
        children: const [
          _SettingsRow(icon: Icons.article_rounded, iconBgColor: Colors.blue, title: 'Ghi chú của tôi', showDivider: true),
          _SettingsRow(icon: Icons.bar_chart_rounded, iconBgColor: Colors.indigo, title: 'Tiến độ bài học', showDivider: true),
          _SettingsRow(icon: Icons.redeem_rounded, iconBgColor: Colors.orange, title: 'Đổi mã ưu đãi'),
        ],
      ),
    );
  }

  Widget _buildSettingsGroup2(BuildContext context) {
    return _SettingsContainer(
      isPadded: false,
      child: Column(
        children: [
          const _SettingsRow(icon: Icons.language_rounded, iconBgColor: Colors.lightBlue, title: 'Ngôn ngữ', showDivider: true),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Row(
              children: [
                const _SettingsIcon(icon: Icons.volume_up_rounded, bgColor: Colors.green),
                 const SizedBox(width: 16),
                const Expanded(child: Text('Hiệu ứng Âm Thanh', style: TextStyle(fontWeight: FontWeight.w500, fontSize: 15))),
                Switch(value: true, onChanged: (val){}, activeColor: const Color(0xFF3B82F6),), // Example switch
              ],
            ),
          ),
          const _SettingsRow(icon: Icons.notifications_rounded, iconBgColor: Colors.amber, title: 'Nhắc nhở hàng ngày'),
        ],
      ),
    );
  }
  
  Widget _buildSettingsGroup3() {
    return _SettingsContainer(
      isPadded: false,
      child: Column(
        children: const [
          _SettingsRow(icon: Icons.star_rounded, iconBgColor: Colors.pink, title: 'Đánh giá chúng tôi trên App Store', showDivider: true),
          _SettingsRow(icon: Icons.ios_share_rounded, iconBgColor: Colors.teal, title: 'Chia sẻ'),
        ],
      ),
    );
  }
  
  Widget _buildSettingsGroup4() {
    return _SettingsContainer(
      isPadded: false,
      child: Column(
        children: const [
          _SettingsRow(icon: Icons.description_rounded, iconBgColor: Colors.grey, title: 'Điều khoản Dịch vụ', showDivider: true),
          _SettingsRow(icon: Icons.security_rounded, iconBgColor: Colors.grey, title: 'Chính sách Bảo mật', showDivider: true),
          _SettingsRow(icon: Icons.email_rounded, iconBgColor: Colors.grey, title: 'Viết phản hồi'),
        ],
      ),
    );
  }
  
  Widget _buildLogoutButton(BuildContext context) {
     return GestureDetector(
      onTap: () {
        Navigator.of(context).pushAndRemoveUntil(
          MaterialPageRoute(builder: (context) => const LoginScreen()),
          (route) => false,
        );
      },
      child: _SettingsContainer(
        child: Row(
          children: [
            const Icon(Icons.logout_rounded, color: Colors.red, size: 24),
            const SizedBox(width: 16),
            const Expanded(child: Text('Đăng xuất', style: TextStyle(color: Colors.red, fontSize: 15, fontWeight: FontWeight.w600))),
            Icon(Icons.chevron_right_rounded, color: Colors.red.withOpacity(0.5)),
          ],
        ),
      ),
    );
  }
}

// Helper widgets for DRY code

class _SettingsContainer extends StatelessWidget {
  final Widget child;
  final bool isPadded;
  const _SettingsContainer({required this.child, this.isPadded = true});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: isPadded ? const EdgeInsets.all(16) : EdgeInsets.zero,
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark ? Colors.white.withOpacity(0.05) : Colors.grey[50],
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).brightness == Brightness.dark ? Colors.white.withOpacity(0.1) : Colors.grey[200]!),
      ),
      child: child,
    );
  }
}

class _SettingsRow extends StatelessWidget {
  final IconData icon;
  final Color iconBgColor;
  final String title;
  final bool showDivider;

  const _SettingsRow({
    required this.icon,
    required this.iconBgColor,
    required this.title,
    this.showDivider = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
          child: Row(
            children: [
              _SettingsIcon(icon: icon, bgColor: iconBgColor),
              const SizedBox(width: 16),
              Expanded(child: Text(title, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 15))),
              Icon(Icons.chevron_right_rounded, color: Colors.grey[400]),
            ],
          ),
        ),
        if (showDivider) const Divider(height: 1, indent: 60, endIndent: 16),
      ],
    );
  }
}

class _SettingsIcon extends StatelessWidget {
  final IconData icon;
  final Color bgColor;
  const _SettingsIcon({required this.icon, required this.bgColor});

  @override
  Widget build(BuildContext context) {
     return Container(
      width: 32, 
      height: 32,
      decoration: BoxDecoration(
        color: bgColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(icon, color: bgColor, size: 20),
    );
  }
}

class _FeatureChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _FeatureChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.dark ? Colors.white.withOpacity(0.1) : Colors.grey[200],
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Colors.grey[500]),
          const SizedBox(width: 6),
          Text(label, style: TextStyle(fontSize: 12, color: Colors.grey[500], fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}

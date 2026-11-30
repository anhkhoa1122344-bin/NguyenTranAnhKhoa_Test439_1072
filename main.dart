import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

const Color xanh = Color(0xFF2563EB);
const Color chu = Color(0xFF172033);
const Color mo = Color(0xFF64748B);
const Color nen = Color(0xFFF8FAFC);
const Color vien = Color(0xFFE2E8F0);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profile',
      theme: ThemeData(
        scaffoldBackgroundColor: nen,
        fontFamily: 'Arial',
        useMaterial3: true,
      ),
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 20),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  header(),
                  const SizedBox(height: 22),
                  avatar(),
                  const SizedBox(height: 20),
                  statistics(),
                  const SizedBox(height: 22),
                  aboutMe(),
                  const SizedBox(height: 22),
                  skills(),
                  const SizedBox(height: 22),
                  projects(),
                  const SizedBox(height: 22),
                  contactInfo(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // HEADER
  Widget header() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: vien),
          ),
          child: const Icon(Icons.arrow_back_ios_new, size: 18),
        ),
        const Text(
          'Profile',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: chu,
          ),
        ),
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: vien),
          ),
          child: const Icon(Icons.share_outlined, size: 19),
        ),
      ],
    );
  }

  // PROFILE
  Widget avatar() {
    return Column(
      children: [
        Center(
          child: Container(
            width: 112,
            height: 112,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 4),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
              image: const DecorationImage(
                image: NetworkImage(
                  'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=400',
                ),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'Alex Rivers',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: chu,
          ),
        ),
        const SizedBox(height: 6),
        const Text(
          'Lead Mobile Engineer',
          style: TextStyle(
            fontSize: 15,
            color: xanh,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.location_on_outlined, size: 17, color: mo),
            SizedBox(width: 4),
            Text('Tokyo, Japan', style: TextStyle(fontSize: 13, color: mo)),
          ],
        ),
      ],
    );
  }

  // STATISTICS
  Widget statistics() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: vien),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.025),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: const Row(
        children: [
          Expanded(
            child: StatisticItem(number: '148', label: 'Projects'),
          ),
          SizedBox(
            height: 38,
            child: VerticalDivider(color: vien, thickness: 1),
          ),
          Expanded(
            child: StatisticItem(number: '9 Yrs', label: 'Experience'),
          ),
          SizedBox(
            height: 38,
            child: VerticalDivider(color: vien, thickness: 1),
          ),
          Expanded(
            child: StatisticItem(number: '4.9', label: 'Rating'),
          ),
        ],
      ),
    );
  }

  // ABOUT ME
  Widget aboutMe() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        sectionTitle('About Me'),
        const SizedBox(height: 10),
        const Text(
          'Passionate Lead Mobile Engineer specialized in Flutter, Dart, '
          'and building high-performance cross-platform applications. '
          'Focused on elegant architecture, intuitive UX, and design systems.',
          style: TextStyle(fontSize: 13, height: 1.6, color: mo),
        ),
      ],
    );
  }

  // SKILLS & EXPERTISE
  Widget skills() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        sectionTitle('Skills & Expertise'),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: const [
            SkillChip(
              text: 'Flutter',
              icon: Icons.flutter_dash,
              color: Color(0xFF02569B),
              background: Color(0xFFE3F2FD),
            ),
            SkillChip(
              text: 'Dart',
              icon: Icons.code,
              color: Color(0xFF0175C2),
              background: Color(0xFFE1F5FE),
            ),
            SkillChip(
              text: 'Clean Arch',
              icon: Icons.layers_outlined,
              color: Color(0xFF7C3AED),
              background: Color(0xFFF3E8FF),
            ),
            SkillChip(
              text: 'UI/UX',
              icon: Icons.palette_outlined,
              color: Color(0xFFDB2777),
              background: Color(0xFFFCE7F3),
            ),
            SkillChip(
              text: 'Firebase',
              icon: Icons.local_fire_department,
              color: Color(0xFFEA580C),
              background: Color(0xFFFFEDD5),
            ),
          ],
        ),
      ],
    );
  }

  // FEATURED PROJECTS
  Widget projects() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        sectionTitle('Featured Projects'),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: ProjectCard(
                image: 'https://images.unsplash.com/photo-1556742049-0cfed4f6a45d?w=600',
                title: 'E-Shop Flutter',
                subtitle: 'Mobile App • 2026',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: ProjectCard(
                image: 'https://images.unsplash.com/photo-1639762681485-074b7f938ba0?w=600',
                title: 'Crypto Vault',
                subtitle: 'Finance • Clean Arch',
              ),
            ),
          ],
        ),
      ],
    );
  }

  // CONTACT INFORMATION
  Widget contactInfo() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 15, 16, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: vien),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.alternate_email, color: xanh, size: 19),
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  'Contact Information',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: chu,
                  ),
                ),
              ),
              const Icon(Icons.keyboard_arrow_down, color: mo),
            ],
          ),
          const SizedBox(height: 12),
          const Divider(height: 1, color: vien),
          contactRow(Icons.email_outlined, 'Email', 'alex.rivers@email.com'),
          const Divider(height: 1, color: vien),
          contactRow(Icons.phone_outlined, 'Phone', '+81 (90) 1234-5678'),
        ],
      ),
    );
  }

  Widget contactRow(IconData icon, String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(icon, color: mo, size: 19),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: mo, fontSize: 11)),
                const SizedBox(height: 3),
                Text(
                  value,
                  style: const TextStyle(
                    color: chu,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: mo, size: 20),
        ],
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.bold,
        color: chu,
      ),
    );
  }
}

// STATISTIC ITEM
class StatisticItem extends StatelessWidget {
  final String number;
  final String label;

  const StatisticItem({super.key, required this.number, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          number,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: chu,
          ),
        ),
        const SizedBox(height: 5),
        Text(label, style: const TextStyle(fontSize: 11, color: mo)),
      ],
    );
  }
}

// SKILL CHIP
class SkillChip extends StatelessWidget {
  final String text;
  final IconData icon;
  final Color color;
  final Color background;

  const SkillChip({
    super.key,
    required this.text,
    required this.icon,
    required this.color,
    required this.background,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 17, color: color),
          const SizedBox(width: 7),
          Text(
            text,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

// PROJECT CARD
class ProjectCard extends StatelessWidget {
  final String image;
  final String title;
  final String subtitle;

  const ProjectCard({
    super.key,
    required this.image,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: vien),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          AspectRatio(
            aspectRatio: 1.55,
            child: Image.network(
              image,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: const Color(0xFFE2E8F0),
                  child: const Icon(Icons.image_outlined, color: mo, size: 35),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 10, 8, 11),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: chu,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 10, color: mo),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

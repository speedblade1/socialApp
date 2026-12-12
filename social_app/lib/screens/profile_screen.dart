import 'package:flutter/material.dart';

import '../user_profile.dart';
import '../widgets/social_ui.dart';

enum _AvatarStyle { photo, initials }

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key, required this.profile});

  final UserProfile profile;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  _AvatarStyle _avatar = _AvatarStyle.photo;

  Future<void> _editAvatar() async {
    final selected = await showModalBottomSheet<_AvatarStyle>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_outlined),
              title: const Text('Use default photo'),
              selected: _avatar == _AvatarStyle.photo,
              onTap: () => Navigator.of(context).pop(_AvatarStyle.photo),
            ),
            ListTile(
              leading: const Icon(Icons.abc_rounded),
              title: const Text('Use initials'),
              selected: _avatar == _AvatarStyle.initials,
              onTap: () => Navigator.of(context).pop(_AvatarStyle.initials),
            ),
          ],
        ),
      ),
    );
    if (!mounted || selected == null) return;
    setState(() => _avatar = selected);
  }

  Future<void> _settings() async {
    final signOut = await showModalBottomSheet<bool>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: ListTile(
          leading: const Icon(Icons.logout_rounded),
          title: const Text('Sign out'),
          onTap: () => Navigator.of(context).pop(true),
        ),
      ),
    );
    if (mounted && signOut == true) Navigator.of(context).pop();
  }

  String get _initials => widget.profile.name
      .split(RegExp(r'\s+'))
      .take(2)
      .map((word) => word.characters.first.toUpperCase())
      .join();

  @override
  Widget build(BuildContext context) {
    final profile = widget.profile;
    final topInset = MediaQuery.paddingOf(context).top;
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            height: topInset + 206,
            child: const ClipPath(
              clipper: _ProfileHeaderClipper(),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFFC5E5DB), Color(0xFF9BC9BA)],
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 9),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const BackButton(color: SocialColors.deepGreen),
                      IconButton(
                        tooltip: 'Profile settings',
                        onPressed: _settings,
                        icon: const Icon(
                          Icons.settings_rounded,
                          color: SocialColors.deepGreen,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: FormLayout(
                    topPadding: 18,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Center(
                          child: Stack(
                            children: [
                              Semantics(
                                image: true,
                                label: 'Profile picture',
                                child: Container(
                                  width: 156,
                                  height: 156,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: SocialColors.mint,
                                    border: Border.all(
                                      color: Colors.white,
                                      width: 5,
                                    ),
                                    boxShadow: const [
                                      BoxShadow(
                                        color: Color(0x29163C35),
                                        blurRadius: 15,
                                        offset: Offset(0, 5),
                                      ),
                                    ],
                                  ),
                                  child: ClipOval(
                                    child: _avatar == _AvatarStyle.photo
                                        ? Image.asset(
                                            'assets/profile.jpg',
                                            fit: BoxFit.cover,
                                          )
                                        : Center(
                                            child: Text(
                                              _initials,
                                              style: const TextStyle(
                                                color: SocialColors.deepGreen,
                                                fontSize: 44,
                                                fontWeight: FontWeight.w800,
                                              ),
                                            ),
                                          ),
                                  ),
                                ),
                              ),
                              Positioned(
                                bottom: 2,
                                right: 0,
                                child: Material(
                                  shape: const CircleBorder(
                                    side: BorderSide(
                                      color: Colors.white,
                                      width: 2,
                                    ),
                                  ),
                                  color: SocialColors.mint,
                                  child: IconButton(
                                    tooltip: 'Change profile picture',
                                    onPressed: _editAvatar,
                                    icon: const Icon(
                                      Icons.edit_rounded,
                                      size: 19,
                                      color: SocialColors.deepGreen,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 15),
                        Text(
                          profile.name,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.headlineSmall
                              ?.copyWith(
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.4,
                              ),
                        ),
                        const SizedBox(height: 31),
                        _ProfileDetail(
                          Icons.mail_outline_rounded,
                          'Email address',
                          profile.email,
                        ),
                        const SizedBox(height: 12),
                        _ProfileDetail(
                          Icons.call_outlined,
                          'Phone number',
                          profile.phone.isEmpty
                              ? 'Not provided'
                              : profile.phone,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileDetail extends StatelessWidget {
  const _ProfileDetail(this.icon, this.label, this.value);

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: label,
      child: Container(
        constraints: const BoxConstraints(minHeight: 61),
        padding: const EdgeInsets.symmetric(horizontal: 17, vertical: 15),
        decoration: BoxDecoration(
          color: const Color(0xCCFFFFFF),
          border: Border.all(color: SocialColors.border),
          borderRadius: BorderRadius.circular(17),
          boxShadow: const [
            BoxShadow(
              color: Color(0x0B163C35),
              blurRadius: 9,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Icon(icon, color: SocialColors.deepGreen, size: 25),
            const SizedBox(width: 17),
            Expanded(
              child: SelectableText(
                value,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileHeaderClipper extends CustomClipper<Path> {
  const _ProfileHeaderClipper();

  @override
  Path getClip(Size size) {
    return Path()
      ..lineTo(0, size.height * 0.80)
      ..cubicTo(
        size.width * 0.18,
        size.height * 1.07,
        size.width * 0.80,
        size.height * 1.07,
        size.width,
        size.height * 0.80,
      )
      ..lineTo(size.width, 0)
      ..close();
  }

  @override
  bool shouldReclip(covariant _ProfileHeaderClipper oldClipper) => false;
}

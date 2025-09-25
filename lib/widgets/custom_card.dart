import 'package:flutter/material.dart';

class CustomCard extends StatelessWidget {
  const CustomCard({super.key});

  @override
  Widget build(BuildContext context) {
    final orientation = MediaQuery.of(context).orientation;
    final isLargeScreen = MediaQuery.of(context).size.width > 600;

    return Card(
      elevation: 4,
      margin: EdgeInsets.all(isLargeScreen ? 32.0 : 16.0),
      child: Padding(
        padding: EdgeInsets.all(isLargeScreen ? 24.0 : 12.0),
        child: orientation == Orientation.landscape
            ? _buildLandscapeLayout(context, isLargeScreen)
            : _buildPortraitLayout(context, isLargeScreen),
      ),
    );
  }

  /// Portrait → Avatar top-left, text below
  Widget _buildPortraitLayout(BuildContext context, bool isLarge) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.topLeft,
          child: _buildProfilePicture(isLarge),
        ),
        const SizedBox(height: 20),
        _buildTextContent(context, isLarge),
      ],
    );
  }

  /// Landscape → Avatar left, text right
  Widget _buildLandscapeLayout(BuildContext context, bool isLarge) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildProfilePicture(isLarge),
        const SizedBox(width: 24),
        Expanded(child: _buildTextContent(context, isLarge)),
      ],
    );
  }

  Widget _buildProfilePicture(bool isLarge) {
    final size = isLarge ? 150.0 : 100.0;

    return CircleAvatar(
      radius: size / 2,
      backgroundColor: Colors.grey[300],
      backgroundImage: const AssetImage("assets/images/me.jpg"),
    );
  }

  Widget _buildTextContent(BuildContext context, bool isLarge) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('RJ T. Novicio', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),
        Text(
          'Section A | 3rd Year',
          style: Theme.of(context).textTheme.bodyLarge!.copyWith(
            color: const Color.fromARGB(255, 32, 127, 243),
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Hello there! I am RJ T. Novicio, a 3rd year student of Bachelor of Science in Information Technology at the University of Villa. I am passionate about coding and technology, and I am excited to share my projects and skills with you through this portfolio app.',
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}

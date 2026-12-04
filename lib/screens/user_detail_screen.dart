import 'package:flutter/material.dart';
import '../models/user.dart';

class UserDetailScreen extends StatelessWidget {
  final User user;

  const UserDetailScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(user.name),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: CircleAvatar(
              radius: 40,
              backgroundColor: Colors.deepPurple,
              child: Text(
                user.initial,
                style: const TextStyle(fontSize: 32, color: Colors.white),
              ),
            ),
          ),
          const SizedBox(height: 16),
          _buildSectionCard(
            title: 'Informasi Kontak',
            children: [
              _buildInfoRow('Username', '@${user.username}'),
              _buildInfoRow('Email', user.email),
              _buildInfoRow('Telepon', user.phone),
              _buildInfoRow('Website', user.website),
            ],
          ),
          const SizedBox(height: 12),
          _buildSectionCard(
            title: 'Alamat & Koordinat',
            children: [
              _buildInfoRow('Jalan', '${user.address.street}, ${user.address.suite}'),
              _buildInfoRow('Kota', user.address.city),
              _buildInfoRow('Kode Pos', user.address.zipcode),
              _buildInfoRow(
                'Geo (Lat, Lng)',
                '${user.address.geo.lat}, ${user.address.geo.lng}',
              ),
            ],
          ),
          const SizedBox(height: 12),
          _buildSectionCard(
            title: 'Perusahaan',
            children: [
              _buildInfoRow('Nama', user.company.name),
              _buildInfoRow('Slogan', user.company.catchPhrase),
              _buildInfoRow('Bisnis', user.company.bs),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required List<Widget> children,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
            const Divider(),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
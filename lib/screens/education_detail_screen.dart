import 'package:flutter/material.dart';
import 'package:myportofolio_mobile/models/education.dart';

class EducationDetailScreen extends StatelessWidget {
  const EducationDetailScreen({super.key, required this.education});

  final Education education;

  @override
  Widget build(BuildContext context) {
    final period = education.isOngoing || education.endYear == null
        ? '${education.startYear} - Present'
        : '${education.startYear} - ${education.endYear}';

    return Scaffold(
      appBar: AppBar(title: Text(education.institutionName)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (education.image.isNotEmpty) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  education.image,
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const SizedBox(
                    height: 120,
                    child: Center(child: Text('Gagal memuat gambar')),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
            Text(
              education.institutionName,
              style: Theme.of(
                context,
              ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Level: ${education.level.toUpperCase()}'),
            const SizedBox(height: 4),
            Text(
              'Major: ${education.major.isNotEmpty ? education.major : '-'}',
            ),
            const SizedBox(height: 4),
            Text('Start Year: ${education.startYear}'),
            const SizedBox(height: 4),
            Text('End Year: ${education.endYear ?? '-'}'),
            const SizedBox(height: 4),
            Text('Period: $period'),
            const SizedBox(height: 4),
            Text('Status: ${education.isOngoing ? 'Ongoing' : 'Completed'}'),
            if (education.id != null) ...[
              const SizedBox(height: 4),
              Text(
                'ID: ${education.id}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
            const SizedBox(height: 16),
            const Text(
              'Description',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 6),
            Text(
              education.description.isNotEmpty
                  ? education.description
                  : 'Tidak ada deskripsi.',
            ),
          ],
        ),
      ),
    );
  }
}
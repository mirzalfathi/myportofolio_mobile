import 'package:flutter/material.dart';
import 'package:myportofolio_mobile/models/project.dart';

class ProjectDetailScreen extends StatelessWidget {
  const ProjectDetailScreen({super.key, required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final period = project.isOngoing || project.endedAt == null
        ? '${project.startedAt} - Present'
        : '${project.startedAt} - ${project.endedAt}';

    return Scaffold(
      appBar: AppBar(title: Text(project.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (project.thumbnail.isNotEmpty) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  project.thumbnail,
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
              project.title,
              style: Theme.of(context).textTheme.headlineSmall
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text('Category: ${project.category}'),
            const SizedBox(height: 4),
            Text('Started At: ${project.startedAt}'),
            const SizedBox(height: 4),
            Text('Ended At: ${project.endedAt ?? '-'}'),
            const SizedBox(height: 4),
            Text('Period: $period'),
            const SizedBox(height: 4),
            Text('Status: ${project.isOngoing ? 'Ongoing' : 'Completed'}'),
            const SizedBox(height: 4),
            Text('Stars: ${project.starCount}'),
            const SizedBox(height: 4),
            Text('Starred by you: ${project.isStarred ? 'Yes' : 'No'}'),
            if (project.starredByNames.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text('Starred by: ${project.starredByNames}'),
            ],
            if (project.id != null) ...[
              const SizedBox(height: 4),
              Text(
                'ID: ${project.id}',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
            const SizedBox(height: 16),
            const Text(
              'Description',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 6),
            Text(project.description),
          ],
        ),
      ),
    );
  }
}

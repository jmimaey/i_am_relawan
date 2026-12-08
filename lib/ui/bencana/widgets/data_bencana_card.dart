import 'package:flutter/material.dart';
import 'package:iam_relawan/domain/models/bencana_list.dart';

class DataBencanaCard extends StatelessWidget {
  const DataBencanaCard({super.key, required this.dataBencana});

  final BencanaList dataBencana;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      color: theme.colorScheme.primaryContainer,
      margin: const EdgeInsets.symmetric(vertical: 4),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.local_fire_department,
                size: 36,
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(dataBencana.name, style: theme.textTheme.titleSmall),
                  const Divider(),
                  Text(dataBencana.createdAt, style: theme.textTheme.bodySmall),
                  Text(
                    dataBencana.location,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.star, color: Colors.amber),
          ],
        ),
      ),
    );
  }
}

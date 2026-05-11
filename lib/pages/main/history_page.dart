import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../blocs/analysis_bloc.dart';
import '../../models/analysis_models.dart';
import '../../shared/widgets/app_button.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  @override
  void initState() {
    super.initState();
    context.read<AnalysisBloc>().add(const AnalysisHistoryLoad());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<AnalysisBloc, AnalysisState>(
          builder: (context, state) {
            final items = state is AnalysisHistoryLoaded
                ? state.history
                : state is AnalysisHistoryDeleted
                    ? state.history
                    : <UserAnalysis>[];
            final isLoading = state is AnalysisHistoryLoading;

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Your check-ins',
                        style: TextStyle(
                            fontSize: 28, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        isLoading
                            ? 'Loading…'
                            : '${items.length} conversation${items.length == 1 ? '' : 's'} so far',
                        style: TextStyle(fontSize: 14, color: Colors.grey[500]),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : state is AnalysisFailure
                          ? Center(child: Text(state.message))
                          : items.isEmpty
                              ? Center(
                                  child: Text(
                                    'No check-ins yet.\nTap Analysis to get started.',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                        color: Colors.grey[500], fontSize: 14),
                                  ),
                                )
                              : ListView.separated(
                                  padding:
                                      const EdgeInsets.fromLTRB(16, 4, 16, 16),
                                  itemCount: items.length,
                                  separatorBuilder: (_, __) =>
                                      const SizedBox(height: 12),
                                  itemBuilder: (context, i) {
                                    final item = items[i];
                                    return Dismissible(
                                      key: ValueKey(item.id),
                                      direction: DismissDirection.endToStart,
                                      background: Container(
                                        alignment: Alignment.centerRight,
                                        padding:
                                            const EdgeInsets.only(right: 20),
                                        decoration: BoxDecoration(
                                          color: Colors.red[400],
                                          borderRadius:
                                              BorderRadius.circular(14),
                                        ),
                                        child: const Icon(Icons.delete_outline,
                                            color: Colors.white, size: 24),
                                      ),
                                      confirmDismiss: (_) => showDialog<bool>(
                                        context: context,
                                        builder: (dialogContext) => AlertDialog(
                                          title: const Text('Delete check-in?'),
                                          content: const Text(
                                              'This analysis record will be permanently removed.'),
                                          actions: [
                                            TextButton(
                                              onPressed: () => Navigator.pop(
                                                  dialogContext, false),
                                              child: const Text('Cancel'),
                                            ),
                                            TextButton(
                                              onPressed: () => Navigator.pop(
                                                  dialogContext, true),
                                              child: const Text('Delete',
                                                  style: TextStyle(
                                                      color: Colors.red)),
                                            ),
                                          ],
                                        ),
                                      ),
                                      onDismissed: (_) => context
                                          .read<AnalysisBloc>()
                                          .add(AnalysisHistoryDelete(item.id)),
                                      child: _HistoryCard(item: item),
                                    );
                                  },
                                ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _HistoryCard extends StatelessWidget {
  const _HistoryCard({required this.item});

  final UserAnalysis item;

  static String _relative(DateTime? dt) {
    if (dt == null) return '';
    final diff = DateTime.now().difference(dt);
    if (diff.inDays == 0) return 'Today';
    if (diff.inDays == 1) return 'Yesterday';
    if (diff.inDays < 7) return '${diff.inDays} days ago';
    if (diff.inDays < 14) return 'Last week';
    return '${(diff.inDays / 7).floor()} weeks ago';
  }

  static String _date(DateTime? dt) {
    if (dt == null) return '';
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return '${days[dt.weekday - 1]} · ${months[dt.month - 1]} ${dt.day}';
  }

  static String _emoji(String name) {
    final n = name.toLowerCase();
    if (n.contains('gastritis') ||
        n.contains('gerd') ||
        n.contains('reflux') ||
        n.contains('ulcer')) {
      return '🔥';
    }
    if (n.contains('ibs') || n.contains('bowel') || n.contains('cramp')) {
      return '🌀';
    }
    if (n.contains('diarrhea') || n.contains('diarrhoea')) return '💧';
    if (n.contains('nausea') || n.contains('vomit')) return '🤢';
    return '🌿';
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final pct = (item.topProbability * 100).toStringAsFixed(0);
    final count = item.symptomIds.length;

    return GestureDetector(
      onTap: () => context.push('/history/${item.id}', extra: item),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Theme.of(context).colorScheme.outline),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(_relative(item.createdAt),
                    style: TextStyle(fontSize: 11, color: Colors.grey[500])),
                Text(_date(item.createdAt),
                    style: TextStyle(fontSize: 11, color: Colors.grey[500])),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Text('${_emoji(item.topDiseaseName)} ',
                    style: const TextStyle(fontSize: 18)),
                Text(
                  item.topDiseaseName,
                  style: const TextStyle(
                      fontSize: 16, fontWeight: FontWeight.w600),
                ),
                Text(
                  ' · $pct%',
                  style: TextStyle(
                      fontSize: 16,
                      color: primary,
                      fontWeight: FontWeight.w600),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text(
              '$count symptom${count == 1 ? '' : 's'} analyzed',
              style: TextStyle(fontSize: 13, color: Colors.grey[500]),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                AppChip(
                  label: 'Re-run',
                  onTap: () {
                    context
                        .read<AnalysisBloc>()
                        .add(AnalysisQuickRun(item.symptomIds));
                    context.go('/analysis');
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

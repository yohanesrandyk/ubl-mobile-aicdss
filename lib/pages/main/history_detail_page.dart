import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../blocs/analysis_bloc.dart';
import '../../di.dart';
import '../../models/analysis_models.dart';
import '../../models/cdss_models.dart';
import '../../services/analysis_service.dart';
import '../../shared/widgets/app_text.dart';

class HistoryDetailPage extends StatefulWidget {
  const HistoryDetailPage({super.key, required this.analysis});
  final UserAnalysis analysis;

  @override
  State<HistoryDetailPage> createState() => _HistoryDetailPageState();
}

class _HistoryDetailPageState extends State<HistoryDetailPage> {
  late final Future<_DetailData> _future;

  @override
  void initState() {
    super.initState();
    _future = _load();
  }

  Future<_DetailData> _load() async {
    final service = sl<AnalysisService>();
    final results = await Future.wait([
      widget.analysis.sessionId != null
          ? service.getSession(widget.analysis.sessionId!)
          : Future<AnalysisSession?>.value(null),
      service.getSymptoms(size: 200),
    ]);
    final session = results[0] as AnalysisSession?;
    final allSymptoms = results[1] as List<Symptom>;
    final nameMap = {for (final s in allSymptoms) s.id: s.name};
    return _DetailData(session: session, nameMap: nameMap);
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final a = widget.analysis;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Analysis detail'),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () async {
              final confirmed = await showDialog<bool>(
                context: context,
                builder: (dialogContext) => AlertDialog(
                  title: const Text('Delete check-in?'),
                  content: const Text(
                      'This analysis record will be permanently removed.'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext, false),
                      child: const Text('Cancel'),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext, true),
                      child: const Text('Delete',
                          style: TextStyle(color: Colors.red)),
                    ),
                  ],
                ),
              );
              if (confirmed == true && context.mounted) {
                context
                    .read<AnalysisBloc>()
                    .add(AnalysisHistoryDelete(widget.analysis.id));
                context.go('/history');
              }
            },
          ),
        ],
      ),
      body: FutureBuilder<_DetailData>(
        future: _future,
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snap.hasError) {
            return Center(child: Text('Failed to load: ${snap.error}'));
          }
          final data = snap.data!;
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _DiagnosisHeader(analysis: a, primary: primary),
              const SizedBox(height: 20),
              const AppSectionLabel('ALL CANDIDATES'),
              const SizedBox(height: 8),
              _CandidateList(results: a.results, primary: primary),
              const SizedBox(height: 20),
              const AppSectionLabel('SYMPTOMS ANALYZED'),
              const SizedBox(height: 8),
              _SymptomChips(
                symptomIds: a.symptomIds,
                nameMap: data.nameMap,
                primary: primary,
              ),
              if (data.session != null && data.session!.turns.isNotEmpty) ...[
                const SizedBox(height: 20),
                const AppSectionLabel('SESSION TURNS'),
                const SizedBox(height: 8),
                _TurnTimeline(
                  turns: data.session!.turns,
                  nameMap: data.nameMap,
                  primary: primary,
                ),
              ],
              const SizedBox(height: 24),
            ],
          );
        },
      ),
    );
  }
}

// ── Internal data holder ──────────────────────────────────────

class _DetailData {
  const _DetailData({required this.session, required this.nameMap});
  final AnalysisSession? session;
  final Map<int, String> nameMap;
}

// ── Diagnosis header card ─────────────────────────────────────

class _DiagnosisHeader extends StatelessWidget {
  const _DiagnosisHeader({required this.analysis, required this.primary});
  final UserAnalysis analysis;
  final Color primary;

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
    if (n.contains('diarrhea') || n.contains('diarrhoea')) { return '💧'; }
    if (n.contains('nausea') || n.contains('vomit')) { return '🤢'; }
    return '🌿';
  }

  static String _date(DateTime? dt) {
    if (dt == null) return '';
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return '${days[dt.weekday - 1]}, ${months[dt.month - 1]} ${dt.day}';
  }

  @override
  Widget build(BuildContext context) {
    final pct = (analysis.topProbability * 100).toStringAsFixed(0);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: primary.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: primary.withValues(alpha: 0.25)),
      ),
      child: Row(
        children: [
          Text(_emoji(analysis.topDiseaseName),
              style: const TextStyle(fontSize: 40)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  analysis.topDiseaseName,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 2),
                Text(
                  '$pct% likelihood',
                  style: TextStyle(
                      fontSize: 15,
                      color: primary,
                      fontWeight: FontWeight.w600),
                ),
                if (analysis.createdAt != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    _date(analysis.createdAt),
                    style:
                        TextStyle(fontSize: 12, color: Colors.grey[500]),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── All candidates ────────────────────────────────────────────

class _CandidateList extends StatelessWidget {
  const _CandidateList({required this.results, required this.primary});
  final List<DiagnosisResult> results;
  final Color primary;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: results.asMap().entries.map((entry) {
        final i = entry.key;
        final r = entry.value;
        final pct = r.probability;
        final isTop = i == 0;
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: isTop
                  ? primary.withValues(alpha: 0.05)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isTop
                    ? primary.withValues(alpha: 0.3)
                    : Theme.of(context).colorScheme.outline,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    if (isTop)
                      Container(
                        margin: const EdgeInsets.only(right: 6),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: primary,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text('TOP',
                            style: TextStyle(
                                fontSize: 9,
                                color: Colors.white,
                                fontWeight: FontWeight.bold)),
                      ),
                    Expanded(
                      child: Text(r.diseaseName,
                          style: TextStyle(
                              fontSize: 14,
                              fontWeight: isTop
                                  ? FontWeight.bold
                                  : FontWeight.normal)),
                    ),
                    Text(
                      '${(pct * 100).toStringAsFixed(1)}%',
                      style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: isTop ? primary : Colors.grey[600]),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: pct.clamp(0.0, 1.0),
                    minHeight: 6,
                    backgroundColor: Colors.grey[200],
                    valueColor: AlwaysStoppedAnimation<Color>(
                      isTop ? primary : Colors.grey[400]!,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}

// ── Symptom chips ─────────────────────────────────────────────

class _SymptomChips extends StatelessWidget {
  const _SymptomChips({
    required this.symptomIds,
    required this.nameMap,
    required this.primary,
  });
  final List<int> symptomIds;
  final Map<int, String> nameMap;
  final Color primary;

  @override
  Widget build(BuildContext context) {
    if (symptomIds.isEmpty) {
      return Text('No symptoms recorded',
          style: TextStyle(color: Colors.grey[500]));
    }
    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: symptomIds.map((id) {
        final name = nameMap[id] ?? 'Symptom #$id';
        return Container(
          padding:
              const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: primary.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: primary.withValues(alpha: 0.3)),
          ),
          child: Text(name,
              style: TextStyle(
                  fontSize: 13,
                  color: primary,
                  fontWeight: FontWeight.w500)),
        );
      }).toList(),
    );
  }
}

// ── Session turn timeline ─────────────────────────────────────

class _TurnTimeline extends StatelessWidget {
  const _TurnTimeline({
    required this.turns,
    required this.nameMap,
    required this.primary,
  });
  final List<TurnSummary> turns;
  final Map<int, String> nameMap;
  final Color primary;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: turns.map((turn) {
        final names = turn.submittedSymptomIds
            .map((id) => nameMap[id] ?? 'Symptom #$id')
            .toList();
        final isLast = turn == turns.last;
        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Timeline spine
              SizedBox(
                width: 32,
                child: Column(
                  children: [
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: primary,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Text(
                          '${turn.turnNumber}',
                          style: const TextStyle(
                              fontSize: 12,
                              color: Colors.white,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    if (!isLast)
                      Expanded(
                        child: Container(
                          width: 2,
                          color: Colors.grey[300],
                          margin: const EdgeInsets.symmetric(vertical: 4),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              // Content
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                      bottom: isLast ? 0 : 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Turn ${turn.turnNumber}  ·  ${names.length} symptom${names.length == 1 ? '' : 's'}',
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 4),
                      Wrap(
                        spacing: 4,
                        runSpacing: 4,
                        children: names
                            .map((n) => Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.grey[100],
                                    borderRadius:
                                        BorderRadius.circular(6),
                                  ),
                                  child: Text(n,
                                      style: const TextStyle(
                                          fontSize: 12)),
                                ))
                            .toList(),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

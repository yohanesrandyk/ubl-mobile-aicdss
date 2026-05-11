import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../blocs/analysis_bloc.dart';
import '../../models/analysis_models.dart';
import '../../models/cdss_models.dart';
import '../../shared/widgets/app_circle_image.dart';
import '../../shared/widgets/app_text.dart';

// ── Chat item types ───────────────────────────────────────────

abstract class _ChatItem {}

class _BotMsg extends _ChatItem {
  _BotMsg(this.text);
  final String text;
}

class _UserMsg extends _ChatItem {
  _UserMsg(this.text);
  final String text;
}

class _CandidatesCard extends _ChatItem {
  _CandidatesCard(this.candidates);
  final List<DiagnosisResult> candidates;
}

class _ResultCard extends _ChatItem {
  _ResultCard(this.result);
  final UserAnalysis result;
}

// ── Page ──────────────────────────────────────────────────────

class AnalysisPage extends StatefulWidget {
  const AnalysisPage({super.key});

  @override
  State<AnalysisPage> createState() => _AnalysisPageState();
}

class _AnalysisPageState extends State<AnalysisPage> {
  final _scrollController = ScrollController();
  final List<_ChatItem> _history = [];
  final Set<int> _selectedIds = {};
  String _search = '';

  @override
  void initState() {
    super.initState();
    _history.add(_BotMsg(
        'Hi! Let\'s figure out what\'s going on. 🌿\n\nWhich symptoms are you experiencing today?'));
    context.read<AnalysisBloc>().add(const AnalysisStartSession());
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _submitInitial(List<Symptom> allSymptoms) {
    if (_selectedIds.isEmpty) return;
    final names = allSymptoms
        .where((s) => _selectedIds.contains(s.id))
        .map((s) => s.name)
        .join(', ');
    setState(() => _history.add(_UserMsg('I\'m experiencing: $names')));
    context
        .read<AnalysisBloc>()
        .add(AnalysisSubmitTurn(_selectedIds.toList()));
    setState(() => _selectedIds.clear());
    _scrollToBottom();
  }

  void _submitSuggestions(List<SuggestedSymptom> suggestions) {
    if (_selectedIds.isEmpty) return;
    final names = suggestions
        .where((s) => _selectedIds.contains(s.id))
        .map((s) => s.name)
        .join(', ');
    setState(() => _history.add(_UserMsg('Also experiencing: $names')));
    context
        .read<AnalysisBloc>()
        .add(AnalysisSubmitTurn(_selectedIds.toList()));
    setState(() => _selectedIds.clear());
    _scrollToBottom();
  }

  void _complete() {
    context.read<AnalysisBloc>().add(const AnalysisCompleteSession());
  }

  void _startOver() {
    setState(() {
      _history
        ..clear()
        ..add(_BotMsg(
            'Hi! Let\'s figure out what\'s going on. 🌿\n\nWhich symptoms are you experiencing today?'));
      _selectedIds.clear();
      _search = '';
    });
    context.read<AnalysisBloc>().add(const AnalysisStartSession());
  }

  void _onStateChange(BuildContext context, AnalysisState state) {
    if (state is AnalysisTurnResult) {
      setState(() {
        _history.add(_CandidatesCard(state.candidateDiseases));
        _history.add(_BotMsg(state.message));
        _selectedIds.clear();
        _search = '';
      });
      _scrollToBottom();
    } else if (state is AnalysisDone) {
      setState(() => _history.add(_ResultCard(state.result)));
      _scrollToBottom();
    } else if (state is AnalysisFailure) {
      setState(() =>
          _history.add(_BotMsg('Something went wrong. Please try again.')));
      _scrollToBottom();
    }
  }

  bool _showTyping(AnalysisState state) =>
      state is AnalysisSessionStarting ||
      state is AnalysisSubmittingTurn ||
      state is AnalysisCompleting;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return BlocConsumer<AnalysisBloc, AnalysisState>(
      listener: _onStateChange,
      builder: (context, state) {
        return Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                _TopBar(primary: primary, state: state),
                Expanded(
                  child: ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                    itemCount:
                        _history.length + (_showTyping(state) ? 1 : 0),
                    itemBuilder: (context, i) {
                      if (i == _history.length) {
                        return const Padding(
                          padding: EdgeInsets.only(bottom: 8),
                          child: _TypingIndicator(),
                        );
                      }
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: _buildHistoryItem(_history[i], primary),
                      );
                    },
                  ),
                ),
                _buildInputArea(state, primary),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildHistoryItem(_ChatItem item, Color primary) {
    if (item is _BotMsg) return _ChatBubble(text: item.text, isUser: false);
    if (item is _UserMsg) return _ChatBubble(text: item.text, isUser: true);
    if (item is _CandidatesCard) {
      return _CandidatesWidget(candidates: item.candidates, primary: primary);
    }
    if (item is _ResultCard) {
      return _ResultWidget(result: item.result, primary: primary);
    }
    return const SizedBox();
  }

  Widget _buildInputArea(AnalysisState state, Color primary) {
    if (_showTyping(state)) {
      return const SizedBox(
        height: 56,
        child: Center(
          child: SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          ),
        ),
      );
    }

    if (state is AnalysisSelectingSymptoms) {
      return _SymptomPickerPanel(
        symptoms: state.symptoms,
        selectedIds: _selectedIds,
        search: _search,
        onSearchChanged: (v) => setState(() => _search = v),
        onToggle: (id) => setState(() {
          if (_selectedIds.contains(id)) {
            _selectedIds.remove(id);
          } else {
            _selectedIds.add(id);
          }
        }),
        onSubmit: _selectedIds.isNotEmpty
            ? () => _submitInitial(state.symptoms)
            : null,
      );
    }

    if (state is AnalysisTurnResult) {
      return _SuggestionsPanel(
        suggestions: state.suggestedSymptoms,
        selectedIds: _selectedIds,
        onToggle: (id) => setState(() {
          if (_selectedIds.contains(id)) {
            _selectedIds.remove(id);
          } else {
            _selectedIds.add(id);
          }
        }),
        onSubmit: _selectedIds.isNotEmpty
            ? () => _submitSuggestions(state.suggestedSymptoms)
            : null,
        onComplete: _complete,
      );
    }

    if (state is AnalysisDone || state is AnalysisFailure) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
        child: OutlinedButton(
          onPressed: _startOver,
          child: const Text('Start over →'),
        ),
      );
    }

    return const SizedBox();
  }
}

// ── Top bar ───────────────────────────────────────────────────

class _TopBar extends StatelessWidget {
  const _TopBar({required this.primary, required this.state});
  final Color primary;
  final AnalysisState state;

  String get _status {
    if (state is AnalysisSessionStarting) return 'starting session…';
    if (state is AnalysisSelectingSymptoms) return 'select your symptoms';
    if (state is AnalysisSubmittingTurn) return 'analyzing…';
    if (state is AnalysisTurnResult) return 'turn ${(state as AnalysisTurnResult).turnNumber} complete';
    if (state is AnalysisCompleting) return 'finalizing…';
    if (state is AnalysisDone) return 'analysis complete ✓';
    if (state is AnalysisFailure) return 'something went wrong';
    return 'loading…';
  }

  Color get _dotColor {
    if (state is AnalysisDone) return Colors.green;
    if (state is AnalysisFailure) return Colors.red;
    return Colors.green;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey[200]!)),
      ),
      child: Row(
        children: [
          AppCircleImage(icon: Icons.eco, size: 36, foregroundColor: primary),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Symptom Analysis',
                    style:
                        TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                Row(
                  children: [
                    Container(
                      width: 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: _dotColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(_status,
                        style:
                            TextStyle(fontSize: 11, color: Colors.grey[500])),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close, size: 20),
            onPressed: () => context.go('/home'),
          ),
        ],
      ),
    );
  }
}

// ── Symptom picker panel (turn 1 — full list) ─────────────────

class _SymptomPickerPanel extends StatelessWidget {
  const _SymptomPickerPanel({
    required this.symptoms,
    required this.selectedIds,
    required this.search,
    required this.onSearchChanged,
    required this.onToggle,
    required this.onSubmit,
  });

  final List<Symptom> symptoms;
  final Set<int> selectedIds;
  final String search;
  final ValueChanged<String> onSearchChanged;
  final ValueChanged<int> onToggle;
  final VoidCallback? onSubmit;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final filtered = search.isEmpty
        ? symptoms
        : symptoms
            .where((s) =>
                s.name.toLowerCase().contains(search.toLowerCase()))
            .toList();

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey[200]!)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 6),
            child: TextField(
              onChanged: onSearchChanged,
              decoration: InputDecoration(
                hintText: 'Search symptoms…',
                prefixIcon: const Icon(Icons.search, size: 18),
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(vertical: 8),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ),
          SizedBox(
            height: 200,
            child: filtered.isEmpty
                ? const Center(child: Text('No symptoms found'))
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    itemCount: filtered.length,
                    itemBuilder: (context, i) {
                      final s = filtered[i];
                      final selected = selectedIds.contains(s.id);
                      return CheckboxListTile(
                        dense: true,
                        value: selected,
                        onChanged: (_) => onToggle(s.id),
                        title: Text(s.name,
                            style: const TextStyle(fontSize: 13)),
                        activeColor: primary,
                        controlAffinity: ListTileControlAffinity.leading,
                      );
                    },
                  ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
            child: ElevatedButton(
              onPressed: onSubmit,
              child: Text(selectedIds.isEmpty
                  ? 'Select symptoms to continue'
                  : 'Submit ${selectedIds.length} symptom${selectedIds.length == 1 ? '' : 's'} →'),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Suggestions panel (turn 2+) ───────────────────────────────

class _SuggestionsPanel extends StatelessWidget {
  const _SuggestionsPanel({
    required this.suggestions,
    required this.selectedIds,
    required this.onToggle,
    required this.onSubmit,
    required this.onComplete,
  });

  final List<SuggestedSymptom> suggestions;
  final Set<int> selectedIds;
  final ValueChanged<int> onToggle;
  final VoidCallback? onSubmit;
  final VoidCallback onComplete;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey[200]!)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (suggestions.isNotEmpty) ...[
            const AppSectionLabel('DO ANY OF THESE ALSO APPLY?'),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: suggestions.map((s) {
                final selected = selectedIds.contains(s.id);
                return GestureDetector(
                  onTap: () => onToggle(s.id),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 7),
                    decoration: BoxDecoration(
                      color: selected
                          ? primary.withValues(alpha: 0.12)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(
                        color: selected
                            ? primary
                            : Theme.of(context).colorScheme.outline,
                        width: selected ? 1.5 : 1,
                      ),
                    ),
                    child: Text(
                      s.name,
                      style: TextStyle(
                        fontSize: 13,
                        color: selected ? primary : null,
                        fontWeight:
                            selected ? FontWeight.w600 : FontWeight.normal,
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 10),
          ],
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: onComplete,
                  child: const Text('Complete →'),
                ),
              ),
              if (onSubmit != null) ...[
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: onSubmit,
                    child: Text(
                        'Submit ${selectedIds.length} more →'),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

// ── Candidates widget ─────────────────────────────────────────

class _CandidatesWidget extends StatelessWidget {
  const _CandidatesWidget(
      {required this.candidates, required this.primary});

  final List<DiagnosisResult> candidates;
  final Color primary;

  @override
  Widget build(BuildContext context) {
    final top = candidates.take(5).toList();
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.85),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Top candidates',
                style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey[600])),
            const SizedBox(height: 8),
            ...top.map((d) {
              final pct = d.probability;
              return Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(d.diseaseName,
                              style: const TextStyle(fontSize: 13)),
                        ),
                        Text('${(pct * 100).toStringAsFixed(0)}%',
                            style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: primary)),
                      ],
                    ),
                    const SizedBox(height: 3),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: pct.clamp(0.0, 1.0),
                        minHeight: 5,
                        backgroundColor: Colors.grey[300],
                        valueColor:
                            AlwaysStoppedAnimation<Color>(primary),
                      ),
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

// ── Result widget ─────────────────────────────────────────────

class _ResultWidget extends StatelessWidget {
  const _ResultWidget({required this.result, required this.primary});

  final UserAnalysis result;
  final Color primary;

  @override
  Widget build(BuildContext context) {
    final pct =
        (result.topProbability * 100).toStringAsFixed(0);
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.85),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: primary.withValues(alpha: 0.07),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: primary.withValues(alpha: 0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Analysis complete ✓',
                style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: primary)),
            const SizedBox(height: 6),
            Text(
              result.topDiseaseName,
              style: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text('$pct% likelihood',
                style: TextStyle(fontSize: 14, color: primary)),
            const SizedBox(height: 8),
            Text(
              '${result.symptomIds.length} symptoms analyzed  ·  Always confirm with a doctor.',
              style: TextStyle(fontSize: 12, color: Colors.grey[500]),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Chat bubble ───────────────────────────────────────────────

class _ChatBubble extends StatelessWidget {
  const _ChatBubble({required this.text, required this.isUser});
  final String text;
  final bool isUser;

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        padding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.75),
        decoration: BoxDecoration(
          color: isUser ? primary : Colors.grey[100],
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(16),
            topRight: const Radius.circular(16),
            bottomLeft: Radius.circular(isUser ? 16 : 4),
            bottomRight: Radius.circular(isUser ? 4 : 16),
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
              fontSize: 14,
              color: isUser ? Colors.white : Colors.black87),
        ),
      ),
    );
  }
}

// ── Typing indicator ──────────────────────────────────────────

class _TypingIndicator extends StatelessWidget {
  const _TypingIndicator();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: Colors.grey[100],
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
            bottomRight: Radius.circular(16),
            bottomLeft: Radius.circular(4),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (i) => _Dot(delay: i * 200)),
        ),
      ),
    );
  }
}

class _Dot extends StatefulWidget {
  const _Dot({required this.delay});
  final int delay;

  @override
  State<_Dot> createState() => _DotState();
}

class _DotState extends State<_Dot> with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 600))
      ..repeat(reverse: true);
    _anim = CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut);
    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _ctrl.forward();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2),
      child: FadeTransition(
        opacity: _anim,
        child: Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(
              color: Colors.grey[400], shape: BoxShape.circle),
        ),
      ),
    );
  }
}

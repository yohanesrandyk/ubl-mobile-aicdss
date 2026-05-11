import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../blocs/cdss_bloc.dart';
import '../../models/cdss_models.dart';
import '../../shared/widgets/app_text.dart';

class EducationPage extends StatefulWidget {
  const EducationPage({super.key});

  @override
  State<EducationPage> createState() => _EducationPageState();
}

class _EducationPageState extends State<EducationPage>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    context.read<CdssBloc>().add(const CdssDiseasesRequested());
    _tabController.addListener(() {
      if (_tabController.index == 1) {
        context.read<CdssBloc>().add(const CdssSymptomsRequested());
      } else {
        context.read<CdssBloc>().add(const CdssDiseasesRequested());
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Learn'),
        actions: [
          IconButton(icon: const Icon(Icons.search), onPressed: () {}),
        ],
        bottom: TabBar(
          controller: _tabController,
          tabs: const [Tab(text: 'Diseases'), Tab(text: 'Symptoms')],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _DiseaseTab(),
          _SymptomTab(),
        ],
      ),
    );
  }
}

// ── Emoji helpers ─────────────────────────────────────────────

const _kDiseaseEmojis = ['🔥', '💨', '🌀', '💧', '🫁', '🩺', '🦠', '💊'];
const _kSymptomEmojis = ['🔥', '🤢', '🌀', '💧', '😮‍💨', '🤕', '💉', '🩹'];

String _diseaseEmoji(Disease d) =>
    _kDiseaseEmojis[d.id % _kDiseaseEmojis.length];
String _symptomEmoji(Symptom s) =>
    _kSymptomEmojis[s.id % _kSymptomEmojis.length];

// ── BLoC-connected tabs ───────────────────────────────────────

class _DiseaseTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return BlocBuilder<CdssBloc, CdssState>(
      builder: (context, state) {
        if (state is CdssLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is CdssFailure) {
          return Center(child: Text(state.message));
        }
        if (state is CdssDiseasesLoaded) {
          return _BrowseTab<Disease>(
            items: state.diseases,
            emojiFor: _diseaseEmoji,
            nameFor: (d) => d.name,
            subFor: (d) => d.description ?? '',
            onTap: (d) => context.push('/education/diseases/${d.id}'),
            primary: primary,
            hasMore: state.hasMore,
            isLoadingMore: state.isLoadingMore,
            onLoadMore: () => context
                .read<CdssBloc>()
                .add(const CdssDiseasesNextPageRequested()),
          );
        }
        return const SizedBox();
      },
    );
  }
}

class _SymptomTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return BlocBuilder<CdssBloc, CdssState>(
      builder: (context, state) {
        if (state is CdssLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is CdssFailure) {
          return Center(child: Text(state.message));
        }
        if (state is CdssSymptomsLoaded) {
          return _BrowseTab<Symptom>(
            items: state.symptoms,
            emojiFor: _symptomEmoji,
            nameFor: (s) => s.name,
            subFor: (s) => s.description ?? '',
            onTap: (s) => context.push('/education/symptoms/${s.id}'),
            primary: primary,
            hasMore: state.hasMore,
            isLoadingMore: state.isLoadingMore,
            onLoadMore: () => context
                .read<CdssBloc>()
                .add(const CdssSymptomsNextPageRequested()),
          );
        }
        return const SizedBox();
      },
    );
  }
}

// ── Generic browse tab with infinite scroll ───────────────────

class _BrowseTab<T> extends StatefulWidget {
  const _BrowseTab({
    required this.items,
    required this.emojiFor,
    required this.nameFor,
    required this.subFor,
    required this.onTap,
    required this.primary,
    required this.hasMore,
    required this.isLoadingMore,
    required this.onLoadMore,
  });

  final List<T> items;
  final String Function(T) emojiFor;
  final String Function(T) nameFor;
  final String Function(T) subFor;
  final void Function(T) onTap;
  final Color primary;
  final bool hasMore;
  final bool isLoadingMore;
  final VoidCallback onLoadMore;

  @override
  State<_BrowseTab<T>> createState() => _BrowseTabState<T>();
}

class _BrowseTabState<T> extends State<_BrowseTab<T>> {
  late final ScrollController _scroll;

  @override
  void initState() {
    super.initState();
    _scroll = ScrollController()..addListener(_onScroll);
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!widget.hasMore || widget.isLoadingMore) return;
    if (_scroll.position.pixels >=
        _scroll.position.maxScrollExtent - 250) {
      widget.onLoadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final topItems = widget.items.take(4).toList();
    final todayItem = widget.items.isNotEmpty ? widget.items.first : null;

    return ListView(
      controller: _scroll,
      padding: const EdgeInsets.all(16),
      children: [
        const AppSectionLabel('PICK A TOPIC'),
        const SizedBox(height: 10),
        GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 1.3,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: topItems
              .map((item) => _TopicCard(
                    emoji: widget.emojiFor(item),
                    name: widget.nameFor(item),
                    primary: widget.primary,
                    onTap: () => widget.onTap(item),
                  ))
              .toList(),
        ),
        const SizedBox(height: 16),
        const AppSectionLabel("TODAY'S PICK"),
        const SizedBox(height: 8),
        if (todayItem != null)
          _TodayCard(
            emoji: widget.emojiFor(todayItem),
            name: widget.nameFor(todayItem),
            sub: widget.subFor(todayItem),
            onTap: () => widget.onTap(todayItem),
            primary: widget.primary,
          ),
        const SizedBox(height: 16),
        const AppSectionLabel('BROWSE ALL'),
        const SizedBox(height: 8),
        _ItemList<T>(
          items: widget.items,
          emoji: widget.emojiFor,
          title: widget.nameFor,
          sub: widget.subFor,
          onTap: widget.onTap,
        ),
        if (widget.isLoadingMore)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 16),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (!widget.hasMore && widget.items.isNotEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Center(
              child: Text(
                'All items loaded',
                style: TextStyle(fontSize: 12, color: Colors.grey[400]),
              ),
            ),
          ),
      ],
    );
  }
}

// ── Cards & list ──────────────────────────────────────────────

class _TopicCard extends StatelessWidget {
  const _TopicCard({
    required this.emoji,
    required this.name,
    required this.primary,
    required this.onTap,
  });

  final String emoji;
  final String name;
  final Color primary;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: primary.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: primary.withValues(alpha: 0.3)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 28)),
            const SizedBox(height: 4),
            Text(
              name,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _TodayCard extends StatelessWidget {
  const _TodayCard({
    required this.emoji,
    required this.name,
    required this.sub,
    required this.onTap,
    required this.primary,
  });

  final String emoji;
  final String name;
  final String sub;
  final VoidCallback onTap;
  final Color primary;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Theme.of(context).colorScheme.outline),
        ),
        child: Row(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 32)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppSectionLabel('QUICK READ', color: primary),
                  const SizedBox(height: 2),
                  Text(
                    name,
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w500),
                  ),
                  if (sub.isNotEmpty)
                    Text(
                      sub,
                      style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, size: 18, color: Colors.grey[400]),
          ],
        ),
      ),
    );
  }
}

class _ItemList<T> extends StatelessWidget {
  const _ItemList({
    required this.items,
    required this.emoji,
    required this.title,
    required this.sub,
    required this.onTap,
  });

  final List<T> items;
  final String Function(T) emoji;
  final String Function(T) title;
  final String Function(T) sub;
  final void Function(T) onTap;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const Center(child: Text('No data found'));
    }
    return Column(
      children: items.map((item) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: GestureDetector(
            onTap: () => onTap(item),
            child: Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border:
                    Border.all(color: Theme.of(context).colorScheme.outline),
              ),
              child: Row(
                children: [
                  Text(emoji(item), style: const TextStyle(fontSize: 20)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(title(item),
                            style: const TextStyle(
                                fontSize: 14, fontWeight: FontWeight.w500)),
                        Text(sub(item),
                            style: TextStyle(
                                fontSize: 11, color: Colors.grey[500]),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis),
                      ],
                    ),
                  ),
                  Icon(Icons.chevron_right,
                      size: 18, color: Colors.grey[400]),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

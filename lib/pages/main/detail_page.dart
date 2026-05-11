import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../blocs/cdss_bloc.dart';

class DiseaseDetailPage extends StatefulWidget {
  const DiseaseDetailPage({super.key, required this.id});
  final int id;

  @override
  State<DiseaseDetailPage> createState() => _DiseaseDetailPageState();
}

class _DiseaseDetailPageState extends State<DiseaseDetailPage> {
  @override
  void initState() {
    super.initState();
    context.read<CdssBloc>().add(CdssDiseaseRequested(widget.id));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Disease Detail')),
      body: BlocBuilder<CdssBloc, CdssState>(
        builder: (context, state) {
          if (state is CdssLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is CdssFailure) {
            return Center(child: Text(state.message));
          }
          if (state is CdssDiseaseLoaded) {
            final d = state.disease;
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _InfoRow(label: 'Name', value: d.name),
                if (d.description != null)
                  _InfoRow(label: 'Description', value: d.description!),
                if (d.createdAt != null)
                  _InfoRow(label: 'Created', value: d.createdAt!.toLocal().toString()),
              ],
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}

class SymptomDetailPage extends StatefulWidget {
  const SymptomDetailPage({super.key, required this.id});
  final int id;

  @override
  State<SymptomDetailPage> createState() => _SymptomDetailPageState();
}

class _SymptomDetailPageState extends State<SymptomDetailPage> {
  @override
  void initState() {
    super.initState();
    context.read<CdssBloc>().add(CdssSymptomRequested(widget.id));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Symptom Detail')),
      body: BlocBuilder<CdssBloc, CdssState>(
        builder: (context, state) {
          if (state is CdssLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is CdssFailure) {
            return Center(child: Text(state.message));
          }
          if (state is CdssSymptomLoaded) {
            final s = state.symptom;
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _InfoRow(label: 'Name', value: s.name),
                if (s.description != null)
                  _InfoRow(label: 'Description', value: s.description!),
                if (s.createdAt != null)
                  _InfoRow(label: 'Created', value: s.createdAt!.toLocal().toString()),
              ],
            );
          }
          return const SizedBox();
        },
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 4),
          Text(value, style: Theme.of(context).textTheme.bodyLarge),
          const Divider(),
        ],
      ),
    );
  }
}

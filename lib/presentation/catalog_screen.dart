import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import 'catalog_cubit.dart';
import 'catalog_state.dart';
import 'catalog_tile.dart';

class CatalogScreen extends StatelessWidget {
  const CatalogScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Architecture Lab')),
    body: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: BlocBuilder<CatalogCubit, CatalogState>(
          builder: (context, state) {
            if (state.loading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state.failed) {
              return Center(
                child: FilledButton(
                  onPressed: context.read<CatalogCubit>().fetch,
                  child: const Text('Retry loading'),
                ),
              );
            }
            if (state.items.isEmpty) {
              return const Center(child: Text('No lab notes available.'));
            }
            return ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
              children: [
                Text(
                  'FIELD GUIDE  /  MODULE 15112',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.3,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Practical lab notes',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Loaded through the repository, use case and Cubit.',
                ),
                const SizedBox(height: 24),
                for (final item in state.items) CatalogTile(item: item),
              ],
            );
          },
        ),
      ),
    ),
  );
}

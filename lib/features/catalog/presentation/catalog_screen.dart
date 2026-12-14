import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../domain/catalog_component.dart';
import 'component_detail_screen.dart';

class CatalogScreen extends StatefulWidget {
  const CatalogScreen({
    super.key,
    required this.saved,
    required this.onToggleSaved,
    this.savedOnly = false,
  });
  final Set<String> saved;
  final ValueChanged<CatalogComponent> onToggleSaved;
  final bool savedOnly;
  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  final _search = TextEditingController();
  String _filter = 'Todos';
  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final query = _search.text.trim().toLowerCase();
    final visible = catalogComponents.where((item) {
      final saved = !widget.savedOnly || widget.saved.contains(item.name);
      final text =
          query.isEmpty ||
          '${item.name} ${item.description} ${item.category}'
              .toLowerCase()
              .contains(query);
      final filter = switch (_filter) {
        'Custom' || 'Animados' => false,
        _ => true,
      };
      return saved && text && filter;
    }).toList();
    final categories = <String>{
      for (final item in visible) item.category,
    }.toList();
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.savedOnly ? 'Guardados' : 'Flutter UI Lab',
          style: Theme.of(context).textTheme.titleLarge,
        ),
      ),
      body: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            sliver: SliverList.list(
              children: [
                Text(
                  widget.savedOnly
                      ? 'Tus componentes favoritos'
                      : 'Explora componentes',
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 8),
                Text(
                  widget.savedOnly
                      ? 'Acceso rápido a lo que guardaste.'
                      : 'Prueba widgets Flutter y descubre cómo se comportan.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: _search,
                  onChanged: (_) => setState(() {}),
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: 'Buscar componentes',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _search.text.isEmpty
                        ? null
                        : IconButton(
                            tooltip: 'Limpiar búsqueda',
                            onPressed: () {
                              _search.clear();
                              setState(() {});
                            },
                            icon: const Icon(Icons.close_rounded),
                          ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 40,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      for (final filter in const [
                        'Todos',
                        'Interactivos',
                        'Material 3',
                        'Custom',
                        'Animados',
                      ])
                        Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: ChoiceChip(
                            label: Text(filter),
                            selected: _filter == filter,
                            onSelected: (_) => setState(() => _filter = filter),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        widget.savedOnly
                            ? 'Componentes guardados'
                            : 'Categorías',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                    Text(
                      '${visible.length} widgets',
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                if (visible.isEmpty)
                  _EmptyState(
                    savedOnly: widget.savedOnly,
                    onClear: () => setState(() {
                      _search.clear();
                      _filter = 'Todos';
                    }),
                  )
                else if (widget.savedOnly)
                  ...visible.map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _ComponentTile(
                        item: item,
                        saved: widget.saved.contains(item.name),
                        onSaved: () => widget.onToggleSaved(item),
                        onTap: () => _open(context, item),
                      ),
                    ),
                  )
                else
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final columns = constraints.maxWidth >= 800
                          ? 4
                          : constraints.maxWidth >= 500
                          ? 3
                          : 2;
                      return GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: categories.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: columns,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 1.35,
                        ),
                        itemBuilder: (context, i) {
                          final category = categories[i];
                          final items = visible
                              .where((item) => item.category == category)
                              .toList();
                          return _CategoryCard(
                            category: category,
                            count: items.length,
                            onTap: () =>
                                _showCategory(context, category, items),
                          );
                        },
                      );
                    },
                  ),
                if (!widget.savedOnly && visible.isNotEmpty) ...[
                  const SizedBox(height: 28),
                  Text(
                    'Componentes iniciales',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 12),
                  ...visible.map(
                    (item) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _ComponentTile(
                        item: item,
                        saved: widget.saved.contains(item.name),
                        onSaved: () => widget.onToggleSaved(item),
                        onTap: () => _open(context, item),
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 8),
                Text(
                  'Más componentes se agregarán por etapas.',
                  style: Theme.of(context).textTheme.labelSmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _open(BuildContext context, CatalogComponent item) => Navigator.push(
    context,
    MaterialPageRoute<void>(
      builder: (_) => ComponentDetailScreen(
        component: item,
        isSaved: widget.saved.contains(item.name),
        onToggleSaved: () => widget.onToggleSaved(item),
      ),
    ),
  );

  void _showCategory(
    BuildContext context,
    String category,
    List<CatalogComponent> items,
  ) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(category, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 4),
              Text(
                '${items.length} componentes disponibles',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              ...items.map(
                (item) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _ComponentTile(
                    item: item,
                    saved: widget.saved.contains(item.name),
                    onSaved: () => widget.onToggleSaved(item),
                    onTap: () {
                      Navigator.pop(context);
                      _open(context, item);
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryCard extends StatelessWidget {
  const _CategoryCard({
    required this.category,
    required this.count,
    required this.onTap,
  });
  final String category;
  final int count;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).extension<AppLabColors>()!;
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: c.accentPrimary.withValues(alpha: .12),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  category == 'Buttons'
                      ? Icons.smart_button_outlined
                      : Icons.tune_rounded,
                  color: c.accentPrimary,
                  size: 20,
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    '$count widgets',
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ComponentTile extends StatelessWidget {
  const _ComponentTile({
    required this.item,
    required this.saved,
    required this.onSaved,
    required this.onTap,
  });
  final CatalogComponent item;
  final bool saved;
  final VoidCallback onSaved, onTap;
  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).extension<AppLabColors>()!;
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: c.bgStage,
                  border: Border.all(color: c.borderSubtle),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(item.icon, color: c.accentPrimary),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.name,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      item.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'PLAYGROUND · M3',
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: saved ? 'Quitar de guardados' : 'Guardar componente',
                onPressed: onSaved,
                icon: Icon(
                  saved
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.savedOnly, required this.onClear});
  final bool savedOnly;
  final VoidCallback onClear;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 40),
    child: Center(
      child: Column(
        children: [
          Icon(
            savedOnly
                ? Icons.bookmark_border_rounded
                : Icons.search_off_rounded,
            size: 36,
            color: Theme.of(context).colorScheme.secondary,
          ),
          const SizedBox(height: 12),
          Text(
            savedOnly
                ? 'Aún no guardas componentes'
                : 'No encontramos componentes',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 6),
          Text(
            savedOnly
                ? 'Usa el marcador para guardarlos.'
                : 'Prueba otro término o limpia los filtros.',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          if (!savedOnly)
            TextButton(
              onPressed: onClear,
              child: const Text('Limpiar búsqueda y filtros'),
            ),
        ],
      ),
    ),
  );
}

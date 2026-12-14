import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../domain/catalog_component.dart';

class ComponentDetailScreen extends StatelessWidget {
  const ComponentDetailScreen({
    super.key,
    required this.component,
    required this.isSaved,
    required this.onToggleSaved,
  });
  final CatalogComponent component;
  final bool isSaved;
  final VoidCallback onToggleSaved;
  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).extension<AppLabColors>()!;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          tooltip: 'Volver',
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_rounded),
        ),
        title: Text(component.name),
        actions: [
          IconButton(
            tooltip: isSaved ? 'Quitar de guardados' : 'Guardar componente',
            onPressed: onToggleSaved,
            icon: Icon(
              isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Text(
            component.description,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            children: [
              _Tag(label: component.category),
              const _Tag(label: 'Material 3'),
              const _Tag(label: 'Interactivo'),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Interactive Stage',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              const Icon(Icons.touch_app_outlined, size: 18),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            constraints: const BoxConstraints(minHeight: 210),
            decoration: BoxDecoration(
              color: c.bgStage,
              border: Border.all(color: c.borderSubtle),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(child: _Preview(component: component)),
          ),
          const SizedBox(height: 24),
          Text(
            'Uso recomendado',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            _guidance(component.kind),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Ejemplo Dart',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              Text('DART', style: Theme.of(context).textTheme.labelSmall),
            ],
          ),
          const SizedBox(height: 10),
          _CodeSample(code: _snippet(component.kind)),
          const SizedBox(height: 16),
          Text(
            'La vista previa es interactiva. En siguientes etapas agregaremos controles de propiedades y código sincronizado.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }

  String _guidance(ComponentKind k) => switch (k) {
    ComponentKind.filledButton =>
      'Úsalo para la acción principal de una pantalla. Mantén una sola acción dominante por contexto.',
    ComponentKind.outlinedButton =>
      'Úsalo para acciones secundarias que necesitan más presencia que un enlace de texto.',
    ComponentKind.textButton =>
      'Úsalo para acciones de bajo énfasis, en diálogos y superficies con poco espacio.',
    ComponentKind.checkbox =>
      'Úsalo cuando la persona pueda seleccionar varias opciones independientes.',
    ComponentKind.switchControl =>
      'Úsalo para preferencias que se aplican al instante y tienen dos estados claros.',
    ComponentKind.slider =>
      'Úsalo para seleccionar un valor aproximado en un rango; acompáñalo con el valor actual.',
  };
  String _snippet(ComponentKind k) => switch (k) {
    ComponentKind.filledButton =>
      'FilledButton(\n  onPressed: () {},\n  child: const Text("Continuar"),\n)',
    ComponentKind.outlinedButton =>
      'OutlinedButton(\n  onPressed: () {},\n  child: const Text("Ver detalles"),\n)',
    ComponentKind.textButton =>
      'TextButton(\n  onPressed: () {},\n  child: const Text("Cancelar"),\n)',
    ComponentKind.checkbox =>
      'Checkbox(\n  value: selected,\n  onChanged: (value) {\n    setState(() => selected = value!);\n  },\n)',
    ComponentKind.switchControl =>
      'Switch(\n  value: enabled,\n  onChanged: (value) {\n    setState(() => enabled = value);\n  },\n)',
    ComponentKind.slider =>
      'Slider(\n  value: value,\n  min: 0,\n  max: 100,\n  onChanged: (next) {\n    setState(() => value = next);\n  },\n)',
  };
}

class _Preview extends StatefulWidget {
  const _Preview({required this.component});
  final CatalogComponent component;
  @override
  State<_Preview> createState() => _PreviewState();
}

class _PreviewState extends State<_Preview> {
  bool _checked = false, _enabled = true;
  double _value = 50;
  String _message = 'Prueba el componente';
  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).extension<AppLabColors>()!;
    final kind = widget.component.kind;
    final isButton =
        kind == ComponentKind.filledButton ||
        kind == ComponentKind.outlinedButton ||
        kind == ComponentKind.textButton;
    final Widget sample = switch (kind) {
      ComponentKind.filledButton => FilledButton(
        onPressed: () => setState(() => _message = 'FilledButton activado'),
        child: const Text('Continuar'),
      ),
      ComponentKind.outlinedButton => OutlinedButton(
        onPressed: () => setState(() => _message = 'OutlinedButton activado'),
        child: const Text('Ver detalles'),
      ),
      ComponentKind.textButton => TextButton(
        onPressed: () => setState(() => _message = 'TextButton activado'),
        child: const Text('Acción secundaria'),
      ),
      ComponentKind.checkbox => Checkbox(
        value: _checked,
        onChanged: (v) => setState(() => _checked = v ?? false),
      ),
      ComponentKind.switchControl => Switch(
        value: _enabled,
        onChanged: (v) => setState(() => _enabled = v),
      ),
      ComponentKind.slider => SizedBox(
        width: 240,
        child: Slider(
          value: _value,
          min: 0,
          max: 100,
          divisions: 10,
          label: _value.round().toString(),
          onChanged: (v) => setState(() => _value = v),
        ),
      ),
    };
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isButton)
            sample
          else
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                sample,
                if (kind == ComponentKind.slider)
                  Text(
                    '${_value.round()}%',
                    style: TextStyle(
                      color: c.textPrimary,
                      fontFamily: 'monospace',
                    ),
                  ),
              ],
            ),
          const SizedBox(height: 12),
          Text(_message, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}

class _Tag extends StatelessWidget {
  const _Tag({required this.label});
  final String label;
  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).extension<AppLabColors>()!;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
      decoration: BoxDecoration(
        color: c.accentPrimary.withValues(alpha: .12),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: c.accentPrimary,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _CodeSample extends StatelessWidget {
  const _CodeSample({required this.code});
  final String code;
  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).extension<AppLabColors>()!;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: c.bgSurfaceElevated,
        border: Border.all(color: c.borderSubtle),
        borderRadius: BorderRadius.circular(8),
      ),
      child: SelectableText(
        code,
        style: TextStyle(
          color: c.textPrimary,
          fontSize: 12.5,
          height: 1.5,
          fontFamily: 'monospace',
        ),
      ),
    );
  }
}

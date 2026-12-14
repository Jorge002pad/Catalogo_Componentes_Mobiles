import 'package:flutter/material.dart';

enum ComponentKind {
  filledButton,
  outlinedButton,
  textButton,
  checkbox,
  switchControl,
  slider,
}

class CatalogComponent {
  const CatalogComponent({
    required this.name,
    required this.description,
    required this.category,
    required this.kind,
    required this.icon,
  });
  final String name, description, category;
  final ComponentKind kind;
  final IconData icon;
}

const catalogComponents = <CatalogComponent>[
  CatalogComponent(
    name: 'FilledButton',
    description: 'Acción principal con énfasis visual.',
    category: 'Buttons',
    kind: ComponentKind.filledButton,
    icon: Icons.smart_button_outlined,
  ),
  CatalogComponent(
    name: 'OutlinedButton',
    description: 'Acción secundaria con contorno.',
    category: 'Buttons',
    kind: ComponentKind.outlinedButton,
    icon: Icons.crop_7_5_outlined,
  ),
  CatalogComponent(
    name: 'TextButton',
    description: 'Acción ligera para contextos de bajo énfasis.',
    category: 'Buttons',
    kind: ComponentKind.textButton,
    icon: Icons.text_fields_rounded,
  ),
  CatalogComponent(
    name: 'Checkbox',
    description: 'Permite seleccionar opciones independientes.',
    category: 'Inputs',
    kind: ComponentKind.checkbox,
    icon: Icons.check_box_outlined,
  ),
  CatalogComponent(
    name: 'Switch',
    description: 'Activa o desactiva una preferencia.',
    category: 'Inputs',
    kind: ComponentKind.switchControl,
    icon: Icons.toggle_on_outlined,
  ),
  CatalogComponent(
    name: 'Slider',
    description: 'Selecciona un valor dentro de un rango.',
    category: 'Inputs',
    kind: ComponentKind.slider,
    icon: Icons.tune_rounded,
  ),
];

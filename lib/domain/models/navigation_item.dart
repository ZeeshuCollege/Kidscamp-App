import 'package:flutter/material.dart';

class NavLink {
  const NavLink({required this.label});

  final String label;
}

class NavSection {
  const NavSection({
    this.title,
    required this.links,
  });

  final String? title;
  final List<NavLink> links;
}

class NavItem {
  const NavItem({
    required this.label,
    required this.group,
    required this.color,
    required this.isNew,
    required this.columns,
  });

  final String label;
  final String group;
  final Color color;
  final bool isNew;
  final List<List<NavSection>> columns;
}

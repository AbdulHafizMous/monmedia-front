// lib/app/data/models/section_model.dart

import 'package:monmedia/app/modules/channels/views/channels_hub_view.dart';
import 'package:flutter/material.dart';

class DrawerItem {
  final String title;
  final IconData icon;
  final String? route;
  final List<String> requiredRoles;

  const DrawerItem({
    required this.title,
    required this.icon,
    this.route,
    this.requiredRoles = const [],
  });
}

class SectionModel {
  final String title;
  final String description;
  final IconData icon;
  final String? route;
  final bool hasSub;
  final bool isLive;
  final Widget? page;
  final List<DrawerItem> drawerItems;

  const SectionModel({
    required this.title,
    required this.description,
    required this.icon,
    this.isLive = false,
    this.hasSub = false,
    this.page,
    this.route,
    this.drawerItems = const [],
  });
}

/// Sections du shell Monmedia : une seule (Média). Blowmusic est présenté
/// dans la liste des médias (ouvre sa propre coquille).
final sections = [
  SectionModel(
    title: "Média",
    description:
        "Tous les médias : presses en ligne, web TV, web radio, lives et créateurs à suivre.",
    icon: Icons.tv_rounded,
    hasSub: true,
    isLive: true,
    page: ChannelsHubView(),
    drawerItems: [
      DrawerItem(
        title: "Tous les médias",
        icon: Icons.grid_view_rounded,
        route: "/home/channels",
      ),
      DrawerItem(
        title: "Mes chaînes",
        icon: Icons.video_library_outlined,
        route: "/partner-channels",
        requiredRoles: ["Partner"],
      ),
      DrawerItem(
        title: "Gérer les médias",
        icon: Icons.settings_outlined,
        route: "/home/spaces/manage",
        requiredRoles: ["Admin", "Super Admin"],
      ),
    ],
  ),
];

/// Menus fixes du drawer (en plus des menus de la section active).
var fixedDrawerItems = <DrawerItem>[];

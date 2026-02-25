import 'package:flutter/material.dart';

class TabInfo {
  final String activeDark;
  final String inactiveDark;
  final String activeLight;
  final String inactiveLight;
  final String label;

  const TabInfo({
    required this.activeDark,
    required this.inactiveDark,
    required this.activeLight,
    required this.inactiveLight,
    required this.label,
  });
}

const BOTTOM_TABS = [
  TabInfo(
    activeDark: 'assets/icons/dark/home_active.svg',
    inactiveDark: 'assets/icons/dark/home_inactive.svg',
    activeLight: 'assets/icons/light/home_active.svg',
    inactiveLight: 'assets/icons/light/home_inactive.svg',
    label: "홈",
  ),
  TabInfo(
    activeDark: 'assets/icons/dark/staff_active.svg',
    inactiveDark: 'assets/icons/dark/staff_inactive.svg',
    activeLight: 'assets/icons/light/staff_active.svg',
    inactiveLight: 'assets/icons/light/staff_inactive.svg',
    label: "스태프",
  ),
  TabInfo(
    activeDark: 'assets/icons/dark/manual_active.svg',
    inactiveDark: 'assets/icons/dark/manual_inactive.svg',
    activeLight: 'assets/icons/light/manual_active.svg',
    inactiveLight: 'assets/icons/light/manual_inactive.svg',
    label: "테이블",
  ),
  TabInfo(
    activeDark: 'assets/icons/dark/ranking_active.svg',
    inactiveDark: 'assets/icons/dark/ranking_inactive.svg',
    activeLight: 'assets/icons/light/ranking_active.svg',
    inactiveLight: 'assets/icons/light/ranking_inactive.svg',
    label: "랭킹",
  ),
  TabInfo(
    activeDark: 'assets/icons/dark/more_active.svg',
    inactiveDark: 'assets/icons/dark/more_inactive.svg',
    activeLight: 'assets/icons/light/more_active.svg',
    inactiveLight: 'assets/icons/light/more_inactive.svg',
    label: "더보기",
  ),
];

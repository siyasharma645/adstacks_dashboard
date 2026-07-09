import 'package:flutter/material.dart';

class NavItem {
  final String label;
  final String iconAsset;
  const NavItem(this.label, this.iconAsset);
}

class ProjectItem {
  final String title;
  final String subtitle;
  final bool highlighted;
  const ProjectItem({
    required this.title,
    required this.subtitle,
    this.highlighted = false,
  });
}

class CreatorItem {
  final String name;
  final int artworks;
  final double ratingPercent;
  const CreatorItem({
    required this.name,
    required this.artworks,
    required this.ratingPercent,
  });
}

class MessageItem {
  final String sender;
  final String preview;
  final String time;
  final bool unread;
  const MessageItem({
    required this.sender,
    required this.preview,
    required this.time,
    this.unread = false,
  });
}

class NotificationItem {
  final IconData icon;
  final String title;
  final String subtitle;
  final String time;
  const NotificationItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.time,
  });
}

class PersonAvatar {
  final String initials;
  const PersonAvatar(this.initials);
}

class PerformancePoint {
  final int year;
  final double pending;
  final double done;
  const PerformancePoint(this.year, this.pending, this.done);
}

const sampleProjects = [
  ProjectItem(
    title: 'Technology behind the Blockchain',
    subtitle: 'Project #1  •  See project details',
    highlighted: true,
  ),
  ProjectItem(
    title: 'NFT Marketplace Redesign',
    subtitle: 'Project #2  •  See project details',
  ),
  ProjectItem(
    title: 'Smart Contract Audit Toolkit',
    subtitle: 'Project #3  •  See project details',
  ),
];

const sampleCreators = [
  CreatorItem(name: '@maddison_c21', artworks: 9821, ratingPercent: 0.82),
  CreatorItem(name: '@karl.will02', artworks: 7032, ratingPercent: 0.68),
  CreatorItem(name: '@maddison_c21', artworks: 9821, ratingPercent: 0.75),
  CreatorItem(name: '@maddison_c21', artworks: 9821, ratingPercent: 0.6),
];

const samplePerformance = [
  PerformancePoint(2015, 18, 14),
  PerformancePoint(2016, 32, 22),
  PerformancePoint(2017, 45, 30),
  PerformancePoint(2018, 25, 38),
  PerformancePoint(2019, 20, 55),
  PerformancePoint(2020, 42, 33),
];

const sampleMessages = [
  MessageItem(
    sender: 'Karl Williamson',
    preview: 'Hey, can you review the latest contract draft?',
    time: '2m ago',
    unread: true,
  ),
  MessageItem(
    sender: 'Maddison Clark',
    preview: 'The NFT marketplace mockups are ready for feedback.',
    time: '1h ago',
    unread: true,
  ),
  MessageItem(
    sender: 'Pooja Mishra',
    preview: 'Thanks for the update, looks great!',
    time: 'Yesterday',
  ),
];

const sampleNotifications = [
  NotificationItem(
    icon: Icons.trending_up_rounded,
    title: 'Ethereum 2.0 is trending',
    subtitle: 'Your top-rated project gained 120 new views.',
    time: '10m ago',
  ),
  NotificationItem(
    icon: Icons.groups_rounded,
    title: 'New team member',
    subtitle: 'Karl Williamson joined the Finance workspace.',
    time: '3h ago',
  ),
  NotificationItem(
    icon: Icons.event_available_rounded,
    title: 'Upcoming anniversary',
    subtitle: 'Don\'t forget to wish the team tomorrow.',
    time: '1d ago',
  ),
];

const birthdayPeople = [PersonAvatar('AK'), PersonAvatar('RS')];
const anniversaryPeople = [PersonAvatar('MJ'), PersonAvatar('TP'), PersonAvatar('SN')];
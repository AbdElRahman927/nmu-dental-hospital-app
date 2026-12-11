import 'package:flutter/material.dart';
import 'package:dentist_hospital_system/widgets/common/live_refresh.dart';

import 'package:dentist_hospital_system/screens/notifications/notification_item.dart';
import 'package:dentist_hospital_system/theme/app_colors.dart';
import 'package:dentist_hospital_system/widgets/common/branded_app_bar.dart';

/// Notifications screen shared by every staff role.
///
/// Each role passes its own [filters] (the first one should be "All")
/// and [notifications].
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({
    super.key,
    required this.filters,
    required this.notifications,
  });

  final List<String> filters;
  final List<NotificationItem> notifications;

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  int selectedFilter = 0;

  /// Indexes (into widget.notifications) of the notifications already read.
  late final Set<int> _read = {
    for (final (i, n) in widget.notifications.indexed)
      if (n.isRead) i,
  };

  @override
  Widget build(BuildContext context) {
    final indexes = [
      for (final (i, n) in widget.notifications.indexed)
        if (selectedFilter == 0 || n.category == widget.filters[selectedFilter])
          i,
    ];
    final unreadCount = widget.notifications.length - _read.length;

    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: BrandedAppBar(
        title: "Notifications",
        actions: [
          TextButton(
            onPressed:
                () => setState(() {
                  _read.addAll(
                    List.generate(widget.notifications.length, (i) => i),
                  );
                }),
            child: const Text(
              "Mark all read",
              style: TextStyle(color: AppColors.primary, fontSize: 13),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          _unreadBanner(unreadCount),
          _filterChips(),
          Expanded(
            child:
                indexes.isEmpty
                    ? _emptyState()
                    : LiveRefresh(
                      child: ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: indexes.length,
                        itemBuilder: (context, index) {
                          final i = indexes[index];
                          return _NotificationCard(
                            item: widget.notifications[i],
                            isRead: _read.contains(i),
                          );
                        },
                      ),
                    ),
          ),
        ],
      ),
    );
  }

  Widget _unreadBanner(int unreadCount) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.15),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.notifications_active_outlined,
              color: AppColors.primary,
              size: 22,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text.rich(
              TextSpan(
                style: TextStyle(fontSize: 15, color: Colors.grey[700]),
                children: [
                  const TextSpan(text: "You have "),
                  TextSpan(
                    text: "$unreadCount unread",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                  const TextSpan(text: " notifications"),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _filterChips() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          for (final (index, filter) in widget.filters.indexed)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: GestureDetector(
                onTap: () => setState(() => selectedFilter = index),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color:
                        selectedFilter == index
                            ? AppColors.primary
                            : Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withValues(alpha: 0.3),
                        blurRadius: 3,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                  child: Text(
                    filter,
                    style: TextStyle(
                      color:
                          selectedFilter == index
                              ? Colors.white
                              : Colors.grey[700],
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.notifications_off_outlined,
            size: 64,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 16),
          Text(
            "No notifications",
            style: TextStyle(
              fontSize: 18,
              color: Colors.grey[500],
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({required this.item, required this.isRead});

  final NotificationItem item;
  final bool isRead;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color:
            isRead ? Colors.white : AppColors.primary.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(16),
        border:
            isRead
                ? null
                : Border.all(color: AppColors.primary.withValues(alpha: 0.15)),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.15),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: item.color.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(item.icon, color: item.color, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.title,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight:
                              isRead ? FontWeight.w500 : FontWeight.bold,
                        ),
                      ),
                    ),
                    if (!isRead)
                      Container(
                        width: 8,
                        height: 8,
                        decoration: const BoxDecoration(
                          color: AppColors.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  item.message,
                  style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.access_time, size: 14, color: Colors.grey[500]),
                    const SizedBox(width: 4),
                    Text(
                      item.time,
                      style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        item.category,
                        style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

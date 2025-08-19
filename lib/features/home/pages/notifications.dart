import 'package:flutter/material.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  // بيانات تجريبية بسيطة للعرض
  List<_NotificationItem> items = [
    _NotificationItem(
      title: 'Welcome!',
      body: 'Thanks for joining our app 🎉',
      time: DateTime.now().subtract(const Duration(minutes: 5)),
      isRead: false,
    ),
    _NotificationItem(
      title: 'New Feature',
      body: 'Dark mode is now available. Try it out!',
      time: DateTime.now().subtract(const Duration(hours: 1)),
      isRead: true,
    ),
    _NotificationItem(
      title: 'Update',
      body: 'We improved performance and fixed bugs.',
      time: DateTime.now().subtract(const Duration(days: 1)),
      isRead: false,
    ),
  ];

  Future<void> _refresh() async {
    // هنا ممكن تستدعي API أو BLoC لجلب الإشعارات
    await Future.delayed(const Duration(milliseconds: 600));
    setState(() {}); // مجرد إعادة بناء للواجهة
  }

  void _markAllRead() {
    setState(() {
      for (final n in items) {
        n.isRead = true;
      }
    });
  }

  String _formatTime(DateTime t) {
    final now = DateTime.now();
    final diff = now.difference(t);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m';
    if (diff.inHours < 24) return '${diff.inHours}h';
    return '${diff.inDays}d';
  }

  @override
  Widget build(BuildContext context) {
    final hasUnread = items.any((e) => !e.isRead);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          if (hasUnread)
            TextButton(
              onPressed: _markAllRead,
              child: const Text(
                'Mark all read',
                style: TextStyle(color: Colors.white),
              ),
            ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: items.isEmpty
            ? ListView(
                children: const [
                  SizedBox(height: 120),
                  Center(
                    child: Text(
                      'No notifications yet',
                      style: TextStyle(fontSize: 16),
                    ),
                  ),
                ],
              )
            : ListView.separated(
                padding: const EdgeInsets.all(12),
                itemCount: items.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final n = items[index];
                  return Dismissible(
                    key: ValueKey(
                      '${n.title}-${n.time.millisecondsSinceEpoch}',
                    ),
                    background: Container(
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      color: Colors.red.withOpacity(.85),
                      child: const Icon(Icons.delete, color: Colors.white),
                    ),
                    secondaryBackground: Container(
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      color: Colors.red.withOpacity(.85),
                      child: const Icon(Icons.delete, color: Colors.white),
                    ),
                    onDismissed: (_) {
                      setState(() => items.removeAt(index));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Notification deleted')),
                      );
                    },
                    child: ListTile(
                      onTap: () {
                        setState(() => n.isRead = true);
                      },
                      leading: CircleAvatar(
                        child: Icon(
                          n.isRead
                              ? Icons.notifications_none
                              : Icons.notifications_active,
                        ),
                      ),
                      title: Row(
                        children: [
                          Expanded(
                            child: Text(
                              n.title,
                              style: TextStyle(
                                fontWeight: n.isRead
                                    ? FontWeight.w500
                                    : FontWeight.w700,
                              ),
                            ),
                          ),
                          Text(
                            _formatTime(n.time),
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                      subtitle: Text(n.body),
                      trailing: n.isRead
                          ? null
                          : Container(
                              width: 10,
                              height: 10,
                              decoration: const BoxDecoration(
                                color: Colors.blue,
                                shape: BoxShape.circle,
                              ),
                            ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}

class _NotificationItem {
  _NotificationItem({
    required this.title,
    required this.body,
    required this.time,
    this.isRead = false,
  });

  final String title;
  final String body;
  final DateTime time;
  bool isRead;
}

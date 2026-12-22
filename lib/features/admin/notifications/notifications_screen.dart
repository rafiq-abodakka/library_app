import 'package:flutter/material.dart';

import 'notifications_data.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'الإشعارات (${notifications.where((n) => !n['isRead']).length})',
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                for (var notification in notifications) {
                  notification['isRead'] = true;
                }
              });
            },
            child: const Text('قراءة الكل'),
          ),
        ],
      ),
      body: notifications.isEmpty
          ? const Center(child: Text('لا توجد إشعارات حالياً'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: notifications.length,
              itemBuilder: (context, index) {
                final notification = notifications[index];

                return Card(
                  child: ListTile(
                    tileColor: notification['isRead']
                        ? Colors.white
                        : Colors.blue.shade50,
                    title: Text(notification['title']),
                    subtitle: Text(
                      '${notification['message']}\n${notification['date']}',
                    ),

                    onTap: () {
                      setState(() {
                        notifications[index]['isRead'] = true;
                      });
                    },
                  ),
                );
              },
            ),
    );
  }
}

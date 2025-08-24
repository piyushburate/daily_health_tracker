import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/log_controller.dart';

class LogsView extends StatelessWidget {
  final LogController _logController = Get.put(LogController());

  LogsView({super.key});

  String toTitleCase(String text) {
    if (text.isEmpty) return text;
    return text
        .split(' ')
        .map(
          (word) => word.isNotEmpty
              ? word[0].toUpperCase() + word.substring(1).toLowerCase()
              : '',
        )
        .join(' ');
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    _logController.fetchLogs();
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Activity Logs",
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 22,
            letterSpacing: 1.2,
          ),
        ),
        elevation: 0,
        centerTitle: true,
      ),
      body: Obx(() {
        return NotificationListener<ScrollNotification>(
          onNotification: (scroll) {
            if (scroll.metrics.pixels == scroll.metrics.maxScrollExtent) {
              _logController.fetchLogs();
            }
            return true;
          },
          child: _logController.logs.isEmpty
              ? _logController.isLoading.value
                    ? _buildLoading()
                    : const Center(
                        child: Text(
                          "No logs yet.",
                          style: TextStyle(fontSize: 18),
                        ),
                      )
              : ListView.separated(
                  padding: const EdgeInsets.symmetric(
                    vertical: 16,
                    horizontal: 12,
                  ),
                  itemCount:
                      _logController.logs.length +
                      (_logController.isLoading.value ? 1 : 0),
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (ctx, i) {
                    if (i == _logController.logs.length) {
                      return _buildLoading();
                    }
                    final log = _logController.logs[i];
                    return Material(
                      color: colorScheme.surfaceContainer,
                      borderRadius: BorderRadius.circular(24),
                      elevation: 0,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(24),
                        onTap: () {},
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 16,
                            horizontal: 18,
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              CircleAvatar(
                                radius: 26,
                                backgroundColor: colorScheme.primary,
                                child: Icon(
                                  Icons.event_note,
                                  color: colorScheme.onPrimary,
                                  size: 28,
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      toTitleCase(log.title),
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 16,
                                        letterSpacing: 1.1,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      toTitleCase(log.body),
                                      style: TextStyle(
                                        fontSize: 15,
                                        color: colorScheme.onSurfaceVariant
                                            .withValues(alpha: 0.6),
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
        );
      }),
    );
  }

  Center _buildLoading() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: CircularProgressIndicator(),
      ),
    );
  }
}

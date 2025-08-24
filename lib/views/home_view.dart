import '../controllers/home_controller.dart';
import '../controllers/theme_controller.dart';
import '../routes/app_routes.dart';
import 'graph_view.dart';
import '../widgets/countdown_timer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import '../controllers/auth_controller.dart';

class HomeView extends StatelessWidget {
  final AuthController _authController = Get.find();
  final HomeController _homeController = Get.put(HomeController());
  final ThemeController _themeController = Get.find();

  HomeView({super.key}) {
    _homeController.notification.init();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Obx(() {
      var user = _authController.user.value;
      return Scaffold(
        appBar: AppBar(
          title: Text(
            "Daily Health Tracker",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 22,
              letterSpacing: 0.5,
            ),
          ).animate().moveX().fadeIn(),
          actions: [
            IconButton(
              onPressed: () => _themeController.toggleTheme(),
              icon: Icon(_themeController.themeIcon, size: 26),
              tooltip: "Theme Toggle",
            ).animate().moveX().fadeIn(),
            IconButton(
              onPressed: () => _authController.logout(),
              icon: Icon(Icons.logout_rounded, size: 26),
              tooltip: "Logout",
            ).animate().moveX().fadeIn(),
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 18,
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: colorScheme.surfaceContainerHighest,
                      foregroundColor: colorScheme.onSurfaceVariant,
                      radius: 40,
                      child: user?.photoUrl != null
                          ? ClipOval(
                              child: Image.network(
                                user!.photoUrl!,
                                width: 80,
                                height: 80,
                                fit: BoxFit.cover,
                              ),
                            )
                          : Icon(
                              AntDesign.user_outline,
                              size: 36,
                              color: colorScheme.primary.withValues(alpha: 0.7),
                            ),
                    ),
                    SizedBox(width: 18),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user?.displayName ?? "Guest User",
                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.w700,
                              color: colorScheme.onSurface,
                              letterSpacing: 0.2,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          SizedBox(height: 4),
                          Text(
                            user?.email ?? "No Email",
                            style: TextStyle(
                              fontSize: 15,
                              color: colorScheme.onSurface.withValues(
                                alpha: 0.6,
                              ),
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ).animate().moveX().fadeIn(),
              ),
              Divider(
                thickness: 1,
                color: colorScheme.outline.withValues(alpha: 0.2),
              ),
              CountdownTimerWidget().animate().moveX().fadeIn(),
              Divider(
                thickness: 1,
                color: colorScheme.outline.withValues(alpha: 0.2),
              ),
              Padding(padding: const EdgeInsets.all(18.0), child: GraphView()),
              Divider(
                thickness: 1,
                color: colorScheme.outline.withValues(alpha: 0.2),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: SizedBox(
                  width: 220,
                  child: ElevatedButton.icon(
                    onPressed: () => Get.toNamed(AppRoutes.logs),
                    label: Text("Activity Logs"),
                    icon: Icon(Icons.list_alt_rounded),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorScheme.primary,
                      foregroundColor: colorScheme.onPrimary,
                      padding: EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 16,
                      ),
                      textStyle: Theme.of(context).textTheme.titleMedium
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ),
                ).animate().moveX().fadeIn(),
              ),
              Text(
                "Stay healthy, stay motivated!",
                style: TextStyle(
                  color: colorScheme.secondary,
                  fontWeight: FontWeight.w500,
                  fontSize: 15,
                  letterSpacing: 0.4,
                ),
              ).animate().moveX().fadeIn(),
            ],
          ),
        ),
      );
    });
  }
}

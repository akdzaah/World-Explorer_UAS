
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notifications =
  FlutterLocalNotificationsPlugin();

  // Inisialisasi notifikasi
  static Future<void> initialize() async {
    tz_data.initializeTimeZones();

    final timezoneInfo = await FlutterTimezone.getLocalTimezone();

    tz.setLocalLocation(
      tz.getLocation(timezoneInfo.identifier),
    );

    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );

    const initializationSettings = InitializationSettings(
      android: androidSettings,
    );

    await _notifications.initialize(
      settings: initializationSettings,
    );

    await _notifications
        .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
  }

  // Membuat ID notifikasi yang konsisten untuk setiap destinasi
  static int _generateNotificationId(String cityName, String travelDate) {
    final value = '$cityName-$travelDate'.toLowerCase();

    int hash = 5381;

    for (final character in value.codeUnits) {
      hash = ((hash * 33) + character) & 0x7fffffff;
    }

    return hash % 2147483644;
  }

  // Menjadwalkan pengingat H-7, H-3, dan H-1 pukul 18.00
  static Future<void> scheduleWishlistReminders({
    required String cityName,
    required String travelDate,
  }) async {
    final parsedDate = DateTime.parse(travelDate);

    final baseId = _generateNotificationId(
      cityName,
      travelDate,
    );

    const reminderDays = [7, 3, 1];

    const notificationDetails = NotificationDetails(
      android: AndroidNotificationDetails(
        'wishlist_reminder_channel',
        'Wishlist Travel Reminder',
        channelDescription: 'Pengingat perjalanan Wishlist',
        importance: Importance.max,
        priority: Priority.high,
        icon: '@mipmap/ic_launcher',
      ),
    );

    final now = tz.TZDateTime.now(tz.local);

    for (int i = 0; i < reminderDays.length; i++) {
      final reminderDate = tz.TZDateTime(
        tz.local,
        parsedDate.year,
        parsedDate.month,
        parsedDate.day - reminderDays[i],
        18,
        0,
      );

      // Jangan menjadwalkan pengingat yang sudah lewat
      if (!reminderDate.isAfter(now)) {
        continue;
      }

      await _notifications.zonedSchedule(
        id: baseId + i,
        title: 'Pengingat Liburan! ✈️',
        body: 'Liburan ke $cityName tinggal ${reminderDays[i]} hari lagi!',
        scheduledDate: reminderDate,
        notificationDetails: notificationDetails,
        androidScheduleMode:
        AndroidScheduleMode.inexactAllowWhileIdle,
      );
    }
  }
}

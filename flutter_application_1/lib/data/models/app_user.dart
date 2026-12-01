import 'dart:typed_data';

class AppUser {
  AppUser.fromRow(Map<String, Object?> row)
    : id = row['user_id'] as int,
      fullName = row['full_name'] as String,
      username = row['username'] as String,
      email = row['email'] as String,
      phone = row['phone'] as String,
      shopName = row['shop_name'] as String,
      location = row['location'] as String,
      image = row['profile_image'] as Uint8List?,
      notifications = row['notifications_enabled'] == 1;
  final int id;
  final String fullName, username, email, phone, shopName, location;
  final Uint8List? image;
  final bool notifications;
}

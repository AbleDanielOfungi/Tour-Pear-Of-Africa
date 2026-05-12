import 'package:url_launcher/url_launcher.dart';

Future<void> launchPhone(String phone) async {
  final Uri url = Uri.parse("tel:$phone");
  await launchUrl(url);
}

Future<void> launchWhatsApp(String phone) async {
  final Uri url = Uri.parse("https://wa.me/$phone");
  await launchUrl(url);
}
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';
import 'cake_shop_list_ui.dart';

class CakeShopDetailUI extends StatelessWidget {
  final CakeShop shop;

  const CakeShopDetailUI({super.key, required this.shop});

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    }
  }

  Future<void> _openUrl(String urlString) async {
    final Uri url = Uri.parse(urlString);
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF6F6),
      appBar: AppBar(
        title: Text(
          shop.name,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        backgroundColor: const Color(0xFFE60000),
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  shop.images[0],
                  width: 140,
                  height: 100,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 140,
                    height: 100,
                    color: Colors.grey.shade300,
                    child: const Icon(Icons.cake, size: 50, color: Colors.grey),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            if (shop.images.length >= 3)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      shop.images[1],
                      width: 65,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      shop.images[2],
                      width: 65,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                  ),
                ],
              ),
            const SizedBox(height: 20),

            // ชื่อร้าน
            const Row(
              children: [
                Text('ชื่อร้าน ', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                Text('🏪'),
              ],
            ),
            Text(shop.name, style: const TextStyle(color: Colors.black87, fontSize: 13)),
            const SizedBox(height: 14),

            // เวลาเปิดปิด
            const Row(
              children: [
                Text('เวลาเปิดปิด ', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                Text('⏰'),
              ],
            ),
            Text(shop.openTime, style: const TextStyle(color: Colors.black87, fontSize: 13)),
            const SizedBox(height: 14),

            // รายละเอียดของร้าน
            const Row(
              children: [
                Text('รายละเอียดของร้าน ', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                Text('🍰'),
              ],
            ),
            Text(
              shop.description,
              style: const TextStyle(color: Colors.black87, fontSize: 12, height: 1.5),
            ),
            const SizedBox(height: 14),

            // ที่อยู่ของร้าน
            const Row(
              children: [
                Text('ที่อยู่ของร้าน ', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                Text('🚩'),
              ],
            ),
            Text(shop.address, style: const TextStyle(color: Colors.black87, fontSize: 13)),
            const SizedBox(height: 18),

            // ปุ่มโทรศัพท์
            Center(
              child: SizedBox(
                width: 180,
                height: 38,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4CAF50),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    elevation: 0,
                  ),
                  onPressed: () => _makePhoneCall(shop.phone),
                  icon: const Icon(Icons.call, size: 18),
                  label: Text(shop.phone, style: const TextStyle(fontSize: 14)),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // ลิงก์ Website
            InkWell(
              onTap: () => _openUrl(shop.website),
              child: Row(
                children: [
                  const Icon(Icons.language, color: Color(0xFFF7B500), size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      shop.website,
                      style: const TextStyle(fontSize: 12, color: Colors.blueAccent),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const Icon(Icons.link, color: Colors.grey, size: 18),
                ],
              ),
            ),
            const SizedBox(height: 10),

            // ลิงก์ Facebook
            InkWell(
              onTap: () => _openUrl(shop.facebook),
              child: Row(
                children: [
                  const FaIcon(FontAwesomeIcons.facebook, color: Color(0xFF1877F2), size: 18),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      shop.facebook,
                      style: const TextStyle(fontSize: 12, color: Colors.blueAccent),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const Icon(Icons.link, color: Colors.grey, size: 18),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // แผนที่ OpenStreetMap ด้วย flutter_map
            Container(
              height: 220,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.grey.shade400),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: FlutterMap(
                  options: MapOptions(
                    initialCenter: LatLng(shop.latitude, shop.longitude),
                    initialZoom: 15.0,
                  ),
                  children: [
                    TileLayer(
                      urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'com.example.flutter_cake_shop_project',
                    ),
                    MarkerLayer(
                      markers: [
                        Marker(
                          point: LatLng(shop.latitude, shop.longitude),
                          width: 40,
                          height: 40, 
                          child: const Icon(
                            Icons.location_on,
                            size: 38,
                            color: Color(0xFFE60000),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'cake_shop_detail_ui.dart';

// Model เก็บข้อมูลร้านเค้ก
class CakeShop {
  final String name;
  final String phone;
  final String openTime;
  final String description;
  final String address;
  final String website;
  final String facebook;
  final List<String> images;
  final double latitude;
  final double longitude;

  CakeShop({
    required this.name,
    required this.phone,
    required this.openTime,
    required this.description,
    required this.address,
    required this.website,
    required this.facebook,
    required this.images,
    required this.latitude,
    required this.longitude,
  });
}

class CakeShopListUI extends StatefulWidget {
  const CakeShopListUI({super.key});

  @override
  State<CakeShopListUI> createState() => _CakeShopListUIState();
}

class _CakeShopListUIState extends State<CakeShopListUI> {
  // ภาพร้านเค้กใช้ .jpg ตามไฟล์ในเครื่องจริง
  final List<CakeShop> cakeShops = [
    CakeShop(
      name: 'Yellow Spoon Pastry',
      phone: '0854822842',
      openTime: 'ทุกวัน 10.00-20.00 น.',
      description:
          'ร้านเค้กและเบเกอรี่โฮมเมดสไตล์คราฟต์ ใช้วัตถุดิบธรรมชาติ ไม่ใส่สารกันบูด รสชาติกลมกล่อม หวานน้อย อร่อยละมุน',
      address: 'เอกมัย ซอย 19 แขวงคลองตันเหนือ เขตวัฒนา กรุงเทพฯ',
      website: 'https://yellowspoonpastry.com',
      facebook: 'https://www.facebook.com/yspastry',
      images: [
        'assets/images/s11.jpg',
        'assets/images/s12.jpg',
        'assets/images/s13.jpg',
      ],
      latitude: 13.7383,
      longitude: 100.5847,
    ),
    CakeShop(
      name: 'Vista Cafe by Verasu',
      phone: '022548100',
      openTime: 'ทุกวัน 08.00-19.00 น.',
      description:
          'คาเฟ่เพื่อสุขภาพ เบเกอรี่ใช้น้ำมันรำข้าว แป้งสเปลท์ออร์แกนิก ไขมันทรานส์ 0% เหมาะสำหรับคนรักสุขภาพ',
      address: 'ถนนวิทยุ แขวงลุมพินี เขตปทุมวัน กรุงเทพฯ',
      website: 'https://www.verasu.com',
      facebook: 'https://www.facebook.com/vistacafe',
      images: [
        'assets/images/s21.jpg',
        'assets/images/s22.jpg',
        'assets/images/s23.jpg',
      ],
      latitude: 13.7380,
      longitude: 100.5470,
    ),
    CakeShop(
      name: 'Sweet Spell',
      phone: '0846666828',
      openTime: 'ทุกวัน 09.00-18.00 น.',
      description:
          'เค้กโฮมเมดหลากหลายเมนู ทั้งชีสเค้ก เค้กผลไม้สด และช็อกโกแลตฟัดจ์เนื้อแน่น เข้มข้นถึงรสช็อกโกแลตแท้',
      address: 'ซอยอารีย์สัมพันธ์ แขวงสามเสนใน เขตพญาไท กรุงเทพฯ',
      website: 'https://sweetspell.com',
      facebook: 'https://www.facebook.com/sweetspell',
      images: [
        'assets/images/s31.jpg',
        'assets/images/s32.jpg',
        'assets/images/s33.jpg',
      ],
      latitude: 13.7797,
      longitude: 100.5447,
    ),
    CakeShop(
      name: 'Larna House',
      phone: '023215995',
      openTime: 'ทุกวัน 09.00-21.00 น.',
      description:
          'คิดถึงเค้กช็อกโกแลต ต้องนึกถึง Larna House เพราะร้านนี้มีจุดเด่นอยู่ที่เค้กช็อกโกแลตเข้มข้นสูตรต้นตำรับจากสิงคโปร์ คัดสรรวัตถุดิบโกโก้อย่างดีจากแหล่งผลิตชั้นยอด ผสานการใส่ใจทุกขั้นตอนและประสบการณ์ของทางร้านกว่า 20 ปี ในการสร้างสรรค์เค้กวันเกิด ทำให้ได้เค้กที่มีรสชาติหอม นุ่มละมุน ชุ่มฉ่ำเนื้อช็อกโกแลตทุกคำ',
      address: 'พัฒนาการ 61 สวนหลวง กรุงเทพฯ',
      website: 'https://larnahouse.com',
      facebook: 'https://www.facebook.com/%20larnahouse',
      images: [
        'assets/images/s41.jpg',
        'assets/images/s42.jpg',
        'assets/images/s43.jpg',
      ],
      latitude: 13.7292,
      longitude: 100.6483,
    ),
    CakeShop(
      name: 'I bake & You take',
      phone: '0934499447',
      openTime: 'อังคาร-อาทิตย์ 10.00-19.00 น.',
      description:
          'เบเกอรี่และเค้กวันเกิดสไตล์มินิมอลเกาหลี ดีไซน์น่ารัก ครีมสดแท้ ไม่เลี่ยน สั่งทำแบบพิเศษได้ตามต้องการ',
      address: 'รามคำแหง บางกะปิ กรุงเทพฯ',
      website: 'https://ibakeyoutake.com',
      facebook: 'https://www.facebook.com/ibakeyoutake',
      images: [
        'assets/images/s51.jpg',
        'assets/images/s52.jpg',
        'assets/images/s53.jpg',
      ],
      latitude: 13.7650,
      longitude: 100.6280,
    ),
    CakeShop(
      name: 'Coffee bean by dao',
      phone: '026109702',
      openTime: 'ทุกวัน 10.00-22.00 น.',
      description:
          'ร้านขนมเค้กในตำนาน โดดเด่นด้วยเค้กทุเรียน เค้กชาไทย เครปเค้กวานิลลา และเบเกอรี่ระดับพรีเมียม',
      address: 'สยามพารากอน ชั้น G ปทุมวัน กรุงเทพฯ',
      website: 'https://coffeebean.co.th',
      facebook: 'https://www.facebook.com/coffeebeanbydao',
      images: [
        'assets/images/s61.jpg',
        'assets/images/s62.jpg',
        'assets/images/s63.jpg',
      ],
      latitude: 13.7460,
      longitude: 100.5348,
    ),
    CakeShop(
      name: 'Cafe De Tu',
      phone: '023184674',
      openTime: 'ทุกวัน 09.00-20.00 น.',
      description:
          'เค้กคลาสสิกรสชาติดั้งเดิม เค้กมะพร้าวอ่อนน้ำหอม ช็อกโกแลตฟัดจ์ และเบเกอรี่สดใหม่ทุกวัน',
      address: 'สุขุมวิท 63 คลองตันเหนือ วัฒนา กรุงเทพฯ',
      website: 'https://cafedetu.com',
      facebook: 'https://www.facebook.com/cafedetu',
      images: [
        'assets/images/s71.jpg',
        'assets/images/s72.jpg',
        'assets/images/s73.jpg',
      ],
      latitude: 13.7258,
      longitude: 100.5841,
    ),
  ];

  // ภาพแบนเนอร์ด้านบน Carousel ใช้ .png ตามไฟล์จริงในรูปที่ 24
  final List<String> bannerImages = [
    'assets/images/ck01.png',
    'assets/images/ck02.png',
    'assets/images/ck03.png',
    'assets/images/ck04.png',
    'assets/images/ck05.png',
    'assets/images/ck06.png',
    'assets/images/ck07.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF6F6),
      appBar: AppBar(
        title: const Text(
          'สายด่วนกินเค้ก',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        backgroundColor: const Color(0xFFE60000),
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 12),
            // Carousel Slider แบนเนอร์
            CarouselSlider(
              options: CarouselOptions(
                height: 175.0,
                autoPlay: true,
                enlargeCenterPage: true,
                viewportFraction: 0.9,
                autoPlayInterval: const Duration(seconds: 4),
              ),
              items: bannerImages.map((imgPath) {
                return ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    imgPath,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: const Color(0xFFFFDADA),
                      child: const Center(
                        child: Icon(Icons.cake_rounded,
                            size: 50, color: Color(0xFFE60000)),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
            // รายการร้านเค้ก
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: cakeShops.length,
              separatorBuilder: (context, index) => const Divider(
                color: Color(0xFFFFCDD2),
                height: 1,
              ),
              itemBuilder: (context, index) {
                final shop = cakeShops[index];
                return ListTile(
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => CakeShopDetailUI(shop: shop),
                      ),
                    );
                  },
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      shop.images[0],
                      width: 58,
                      height: 58,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        width: 58,
                        height: 58,
                        color: Colors.grey.shade300,
                        child: const Icon(Icons.cake, color: Colors.grey),
                      ),
                    ),
                  ),
                  title: Text(
                    shop.name,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  subtitle: Text(
                    shop.phone,
                    style:
                        const TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                  trailing: const Icon(
                    Icons.info_rounded,
                    color: Color(0xFFE60000),
                    size: 22,
                  ),
                );
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
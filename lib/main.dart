import 'package:flutter/material.dart';
import 'family_member.dart';

void main() {
  runApp(const ShajarehApp());
}

class ShajarehApp extends StatelessWidget {
  const ShajarehApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'شجره‌نامه خاندان کاشی حسینی',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF10141E),
        primaryColor: Colors.amber,
        fontFamily: 'Vazirmatn',
      ),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('شجره‌نامه خاندان کاشی حسینی'),
        centerTitle: true,
        backgroundColor: const Color(0xFF171F30),
        elevation: 0,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.amber.withOpacity(0.12),
                  border: Border.all(color: Colors.amber, width: 2),
                ),
                child: const Icon(Icons.account_tree_rounded, size: 70, color: Colors.amber),
              ),
              const SizedBox(height: 24),
              const Text(
                'یادبود و ثبت اصالت خاندان کاشی حسینی',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 10),
              const Text(
                'پیوند نسل‌ها، صله‌رحم و جاودانگی یاد و خاطره عزیزان',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.white70),
              ),
              const SizedBox(height: 36),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  foregroundColor: Colors.black87,
                  padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 4,
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const FamilyTreePage()),
                  );
                },
                icon: const Icon(Icons.people_alt_rounded),
                label: const Text(
                  'مشاهده درخت و اعضای خانواده',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class FamilyTreePage extends StatefulWidget {
  const FamilyTreePage({super.key});

  @override
  State<FamilyTreePage> createState() => _FamilyTreePageState();
}

class _FamilyTreePageState extends State<FamilyTreePage> {
  String selectedFilter = 'همه';

  final List<FamilyMember> allMembers = [
    // --- نسل اول (ریشه‌ها و اجداد) ---
    FamilyMember(
      id: 'nesl1_baqer',
      name: 'مرحوم باقر کاشی حسینی',
      spouse: 'مرحومه سیده عالیه بیگم موسوی',
      description: 'پدربزرگ پدری خاندان کاشی حسینی',
    ),
    FamilyMember(
      id: 'nesl1_aliyeh',
      name: 'مرحومه سیده عالیه بیگم موسوی',
      spouse: 'مرحوم باقر کاشی حسینی',
      description: 'مادربزرگ پدری خاندان کاشی حسینی',
    ),
    FamilyMember(
      id: 'nesl1_hasan',
      name: 'مرحوم محمدحسن حسینی',
      spouse: 'مرحومه آقا سلطان فتحعلی',
      description: 'پدربزرگ مادری خاندان کاشی حسینی',
    ),
    FamilyMember(
      id: 'nesl1_soltan',
      name: 'مرحومه آقا سلطان فتحعلی',
      spouse: 'مرحوم محمدحسن حسینی',
      description: 'مادربزرگ مادری خاندان کاشی حسینی',
    ),

    // --- نسل دوم (پدر و مادر بزرگوار) ---
    FamilyMember(
      id: 'pedar',
      name: 'مرحوم میرزا محمدعلی کاشی حسینی',
      birthDate: '۱۳۰۷/۰۲/۰۶',
      deathDate: '۱۳۸۲/۱۱/۰۶',
      spouse: 'مرحومه جمیله حسینی',
      description: 'پدر ای کوه رنج و مرد با صفا و با ایمان\nهمه مهر و محبت و دعایت چسبیده بر جان\nکجا دیدید در این دیر خرابات که در یک روز\nپسر داماد گردد پدر شور شاد روان',
    ),
    FamilyMember(
      id: 'madar',
      name: 'مرحومه جمیله حسینی',
      birthDate: '۱۳۱۷/۰۶/۲۰',
      deathDate: '۱۴۰۳/۱۰/۱۱',
      spouse: 'مرحوم میرزا محمدعلی کاشی حسینی',
      description: 'مادر تو مگر چند نفر بودی که با رفتنت یک شهر خالی شد.',
    ),

    // --- نسل سوم: شاخه مرحوم حسن کاشی حسینی ---
    FamilyMember(
      id: 'hasan',
      name: 'مرحوم حسن کاشی حسینی',
      birthDate: '۱۳۳۳/۰۶/۰۵',
      deathDate: '۱۳۹۸/۰۸/۲۹',
      spouse: 'عصمت بهجتی',
      description: 'فرزند ارشد خانواده - دارای ۵ فرزند (محسن، جواد، محمد، مهدیه، فاطمه)',
    ),
    // فرزندان حسن
    FamilyMember(
      id: 'hasan_mohsen',
      name: 'محسن کاشی حسینی',
      birthDate: '۱۳۵۸/۱۲/۱۰',
      parentName: 'مرحوم حسن کاشی حسینی',
      description: 'فرزند مرحوم حسن کاشی حسینی و عصمت بهجتی',
    ),
    FamilyMember(
      id: 'hasan_javad',
      name: 'جواد کاشی حسینی',
      birthDate: '۱۳۶۲/۰۴/۰۵',
      parentName: 'مرحوم حسن کاشی حسینی',
      description: 'فرزند مرحوم حسن کاشی حسینی و عصمت بهجتی',
    ),
    FamilyMember(
      id: 'hasan_mohammad',
      name: 'محمد کاشی حسینی',
      birthDate: '۱۳۶۳/۱۲/۰۳',
      parentName: 'مرحوم حسن کاشی حسینی',
      description: 'فرزند مرحوم حسن کاشی حسینی و عصمت بهجتی',
    ),
    FamilyMember(
      id: 'hasan_mahdieh',
      name: 'مهدیه کاشی حسینی',
      birthDate: '۱۳۶۵/۰۵/۲۵',
      parentName: 'مرحوم حسن کاشی حسینی',
      description: 'فرزند مرحوم حسن کاشی حسینی و عصمت بهجتی',
    ),
    FamilyMember(
      id: 'hasan_fatemeh',
      name: 'فاطمه کاشی حسینی',
      birthDate: '۱۳۷۱/۰۶/۰۸',
      parentName: 'مرحوم حسن کاشی حسینی',
      description: 'فرزند مرحوم حسن کاشی حسینی و عصمت بهجتی',
    ),

    // --- نسل سوم: شاخه مرحوم حسین کاشی حسینی ---
    FamilyMember(
      id: 'hosein',
      name: 'مرحوم حسین کاشی حسینی',
      birthDate: '۱۳۳۵/۰۱/۰۱',
      deathDate: '۱۴۰۰/۰۸/۲۰',
      spouse: 'مرحومه معصومه قدمی',
      description: 'دارای ۴ فرزند (اعظم، مهدی، سمیه، محمد)',
    ),
    // فرزندان حسین
    FamilyMember(
      id: 'hosein_azam',
      name: 'اعظم کاشی حسینی',
      birthDate: '۱۳۵۷/۰۸/۱۷',
      parentName: 'مرحوم حسین کاشی حسینی',
      description: 'فرزند مرحوم حسین کاشی حسینی و مرحومه معصومه قدمی',
    ),
    FamilyMember(
      id: 'hosein_mehdi',
      name: 'مهدی کاشی حسینی',
      birthDate: '۱۳۶۱/۰۱/۰۱',
      parentName: 'مرحوم حسین کاشی حسینی',
      description: 'فرزند مرحوم حسین کاشی حسینی و مرحومه معصومه قدمی',
    ),
    FamilyMember(
      id: 'hosein_somayyeh',
      name: 'سمیه کاشی حسینی',
      birthDate: '۱۳۶۳/۰۲/۰۳',
      parentName: 'مرحوم حسین کاشی حسینی',
      description: 'فرزند مرحوم حسین کاشی حسینی و مرحومه معصومه قدمی',
    ),
    FamilyMember(
      id: 'hosein_mohammad',
      name: 'محمد کاشی حسینی',
      birthDate: '۱۳۶۷',
      parentName: 'مرحوم حسین کاشی حسینی',
      description: 'فرزند مرحوم حسین کاشی حسینی و مرحومه معصومه قدمی',
    ),

    // --- نسل سوم: شاخه جناب علی کاشی حسینی ---
    FamilyMember(
      id: 'ali',
      name: 'جناب علی کاشی حسینی',
      birthDate: '۱۳۳۹/۰۱/۰۱',
      spouse: 'سرکار خانم زهرا بیدگلی',
      description: 'دارای ۳ فرزند (زینب، صغرا، حسن)',
    ),
    // فرزندان علی
    FamilyMember(
      id: 'ali_zeinab',
      name: 'زینب کاشی حسینی',
      parentName: 'جناب علی کاشی حسینی',
      description: 'فرزند جناب علی کاشی حسینی و زهرا بیدگلی',
    ),
    FamilyMember(
      id: 'ali_soghra',
      name: 'صغرا کاشی حسینی',
      parentName: 'جناب علی کاشی حسینی',
      description: 'فرزند جناب علی کاشی حسینی و زهرا بیدگلی',
    ),
    FamilyMember(
      id: 'ali_hasan',
      name: 'حسن کاشی حسینی',
      parentName: 'جناب علی کاشی حسینی',
      description: 'فرزند جناب علی کاشی حسینی و زهرا بیدگلی',
    ),

    // --- نسل سوم: شاخه سرکار خانم صغرا کاشی حسینی ---
    FamilyMember(
      id: 'soghra',
      name: 'سرکار خانم صغرا کاشی حسینی',
      birthDate: '۱۳۴۸/۰۱/۰۱',
      spouse: 'جناب قاسم حسینی',
      description: 'دارای ۱ فرزند (امیر)',
    ),
    // فرزند صغرا
    FamilyMember(
      id: 'soghra_amir',
      name: 'امیر حسینی',
      birthDate: '۱۳۶۲/۰۹/۲۷',
      parentName: 'سرکار خانم صغرا کاشی حسینی',
      description: 'فرزند قاسم حسینی و صغرا کاشی حسینی',
    ),

    // --- نسل سوم: شاخه سرکار خانم معصومه کاشی حسینی ---
    FamilyMember(
      id: 'masoumeh',
      name: 'سرکار خانم معصومه کاشی حسینی',
      birthDate: '۱۳۴۹/۱۱/۰۱',
      spouse: 'جناب رسول قدرتی',
      description: 'دارای ۳ فرزند (علی، فاطمه، ساجده)',
    ),
    // فرزندان معصومه
    FamilyMember(
      id: 'masoumeh_ali',
      name: 'علی قدرتی',
      birthDate: '۱۳۷۳/۱۰/۰۶',
      parentName: 'سرکار خانم معصومه کاشی حسینی',
      description: 'فرزند رسول قدرتی و معصومه کاشی حسینی',
    ),
    FamilyMember(
      id: 'masoumeh_fatemeh',
      name: 'فاطمه قدرتی',
      birthDate: '۱۳۷۵/۰۸/۰۵',
      parentName: 'سرکار خانم معصومه کاشی حسینی',
      description: 'فرزند رسول قدرتی و معصومه کاشی حسینی',
    ),
    FamilyMember(
      id: 'masoumeh_sajedeh',
      name: 'ساجده قدرتی',
      birthDate: '۱۳۸۱/۱۲/۲۶',
      parentName: 'سرکار خانم معصومه کاشی حسینی',
      description: 'فرزند رسول قدرتی و معصومه کاشی حسینی',
    ),

    // --- نسل سوم: شاخه سرکار خانم فاطمه کاشی حسینی ---
    FamilyMember(
      id: 'fatemeh',
      name: 'سرکار خانم فاطمه کاشی حسینی',
      birthDate: '۱۳۵۴/۰۴/۰۷',
      spouse: 'جناب سعید بیدگلی',
      description: 'دارای ۳ فرزند (حامد، زهرا، امیرمحمد)',
    ),
    // فرزندان فاطمه
    FamilyMember(
      id: 'fatemeh_hamed',
      name: 'حامد بیدگلی',
      parentName: 'سرکار خانم فاطمه کاشی حسینی',
      description: 'فرزند سعید بیدگلی و فاطمه کاشی حسینی',
    ),
    FamilyMember(
      id: 'fatemeh_zahra',
      name: 'زهرا بیدگلی',
      parentName: 'سرکار خانم فاطمه کاشی حسینی',
      description: 'فرزند سعید بیدگلی و فاطمه کاشی حسینی',
    ),
    FamilyMember(
      id: 'fatemeh_amirmohammad',
      name: 'امیرمحمد بیدگلی',
      parentName: 'سرکار خانم فاطمه کاشی حسینی',
      description: 'فرزند سعید بیدگلی و فاطمه کاشی حسینی',
    ),

    // --- نسل سوم: شاخه جناب حمید حسینی ---
    FamilyMember(
      id: 'hamid',
      name: 'جناب حمید حسینی',
      birthDate: '۱۳۶۱/۱۲/۱۴',
      spouse: 'سرکار خانم منصوره رسولی (متولد ۲۴ دی ۱۳۶۲)',
      description: 'دارای ۴ فرزند (امیررضا، ریحانه، امیرعباس، زینب)',
    ),
    // فرزندان حمید
    FamilyMember(
      id: 'hamid_amirreza',
      name: 'امیررضا حسینی',
      birthDate: '۱۳۸۶/۱۲/۲۱',
      parentName: 'جناب حمید حسینی',
      description: 'فرزند ارشد جناب حمید حسینی و منصوره رسولی',
    ),
    FamilyMember(
      id: 'hamid_reyhaneh',
      name: 'ریحانه حسینی',
      birthDate: '۱۳۹۰/۰۶/۱۲',
      parentName: 'جناب حمید حسینی',
      description: 'فرزند جناب حمید حسینی و منصوره رسولی',
    ),
    FamilyMember(
      id: 'hamid_amirabbas',
      name: 'امیرعباس حسینی',
      birthDate: '۱۳۹۳/۰۹/۲۲',
      parentName: 'جناب حمید حسینی',
      description: 'فرزند جناب حمید حسینی و منصوره رسولی',
    ),
    FamilyMember(
      id: 'hamid_zeinab',
      name: 'زینب حسینی',
      birthDate: '۱۳۹۵/۱۰/۲۲',
      parentName: 'جناب حمید حسینی',
      description: 'فرزند جناب حمید حسینی و منصوره رسولی',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('شاخه‌ها و اعضای خاندان'),
        backgroundColor: const Color(0xFF171F30),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        itemCount: allMembers.length,
        itemBuilder: (context, index) {
          final member = allMembers[index];
          final bool isDeceased = member.deathDate != null || member.name.contains('مرحوم');

          return Card(
            color: const Color(0xFF1B2436),
            margin: const EdgeInsets.symmetric(vertical: 6),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(
                color: isDeceased ? Colors.white24 : Colors.amber.withOpacity(0.4),
                width: 1.2,
              ),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              leading: CircleAvatar(
                backgroundColor: isDeceased ? Colors.white12 : Colors.amber.withOpacity(0.2),
                child: Icon(
                  isDeceased ? Icons.star_border_rounded : Icons.person_rounded,
                  color: isDeceased ? Colors.white70 : Colors.amber,
                ),
              ),
              title: Text(
                member.name,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
              subtitle: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (member.spouse != null)
                      Text('همسر: ${member.spouse}', style: const TextStyle(fontSize: 12, color: Colors.white70)),
                    if (member.parentName != null)
                      Text('فرزند: ${member.parentName}', style: const TextStyle(fontSize: 12, color: Colors.white70)),
                    if (isDeceased) ...[
                      if (member.birthDate != null)
                        Text('تاریخ زمینی شدن: ${member.birthDate}', style: const TextStyle(fontSize: 12, color: Colors.amberAccent)),
                      if (member.deathDate != null)
                        Text('تاریخ آسمانی شدن: ${member.deathDate}', style: const TextStyle(fontSize: 12, color: Colors.redAccent)),
                    ] else ...[
                      if (member.birthDate != null)
                        Text('تاریخ تولد: ${member.birthDate}', style: const TextStyle(fontSize: 12, color: Colors.amberAccent)),
                    ],
                  ],
                ),
              ),
              trailing: isDeceased
                  ? Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.white10,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text('آسمانی شده', style: TextStyle(fontSize: 11, color: Colors.white60)),
                    )
                  : null,
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    backgroundColor: const Color(0xFF1B2436),
                    title: Text(member.name, style: const TextStyle(color: Colors.amber)),
                    content: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (member.spouse != null)
                            Text('همسر: ${member.spouse}\n', style: const TextStyle(color: Colors.white)),
                          if (member.parentName != null)
                            Text('والد: ${member.parentName}\n', style: const TextStyle(color: Colors.white)),
                          if (isDeceased) ...[
                            if (member.birthDate != null)
                              Text('تاریخ زمینی شدن: ${member.birthDate}', style: const TextStyle(color: Colors.amberAccent)),
                            if (member.deathDate != null)
                              Text('تاریخ آسمانی شدن: ${member.deathDate}\n', style: const TextStyle(color: Colors.redAccent)),
                          ] else ...[
                            if (member.birthDate != null)
                              Text('تاریخ تولد: ${member.birthDate}\n', style: const TextStyle(color: Colors.amberAccent)),
                          ],
                          Text(member.description ?? 'اطلاعات تکمیلی ثبت نشده است.', style: const TextStyle(color: Colors.white70, height: 1.5)),
                        ],
                      ),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('بستن', style: TextStyle(color: Colors.amber)),
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

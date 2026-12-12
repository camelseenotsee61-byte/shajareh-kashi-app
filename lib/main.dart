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
      title: 'شجره‌نامه خاندان اصیل کاشی حسینی و حسینی',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.teal,
        fontFamily: 'Vazir',
        scaffoldBackgroundColor: const Color(0xFFF8F9FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF004D40),
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 3,
        ),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // لیست نمونه اولیه برای نمایش ساختار خاندان و ریشه‌ها
  final List<FamilyMember> _members = [
    FamilyMember(
      id: '1',
      name: 'پدربزرگ مادری (مرحوم محمدحسن)',
      relation: 'ریشه شاخه مادری',
      parentId: 'mother_root',
      isAlive: false,
      isApproved: true,
    ),
    FamilyMember(
      id: '2',
      name: 'مادربزرگ مادری (مرحومه سلطان فتحی)',
      relation: 'ریشه شاخه مادری',
      parentId: 'mother_root',
      isAlive: false,
      isApproved: true,
    ),
    FamilyMember(
      id: '3',
      name: 'حمید حسینی (مدیر خاندان)',
      relation: 'مدیر و سرپرست سامانه',
      birthDate: '1355/01/01',
      phoneNumber: '09120000000',
      parentId: 'father_root',
      isAlive: true,
      isApproved: true,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  void _showAddMemberDialog() {
    final nameController = TextEditingController();
    final relationController = TextEditingController();
    final phoneController = TextEditingController();
    final birthDateController = TextEditingController();
    String selectedBranch = 'father_root';

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('پیشنهاد ثبت عضو جدید', textAlign: TextAlign.center),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'اطلاعات پس از بررسی توسط آقا حمید حسینی تأیید و در شجره‌نامه اعمال خواهد شد.',
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: 'نام و نام خانوادگی', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: relationController,
                  decoration: const InputDecoration(labelText: 'نسبت فامیلی (مثلاً فرزند، عروس...)', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(labelText: 'شماره تماس (جهت تبریک تولد)', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: birthDateController,
                  decoration: const InputDecoration(labelText: 'تاریخ تولد (مثلاً ۱۳۷۰/۰۵/۱۲)', border: OutlineInputBorder()),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  value: selectedBranch,
                  decoration: const InputDecoration(labelText: 'شاخه خاندان', border: OutlineInputBorder()),
                  items: const [
                    DropdownMenuItem(value: 'father_root', child: Text('شاخه پدری (کاشی حسینی)')),
                    DropdownMenuItem(value: 'mother_root', child: Text('شاخه مادری (فتحی)')),
                  ],
                  onChanged: (val) => setDialogState(() => selectedBranch = val!),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('انصراف'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF004D40)),
              onPressed: () {
                if (nameController.text.isNotEmpty) {
                  setState(() {
                    _members.add(FamilyMember(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      name: nameController.text,
                      relation: relationController.text,
                      phoneNumber: phoneController.text,
                      birthDate: birthDateController.text,
                      parentId: selectedBranch,
                      isApproved: false, // نیازمند تایید مدیر
                    ));
                  });
                  Navigator.pop(ctx);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('پیشنهاد با موفقیت ثبت شد و در صف تأیید مدیر قرار گرفت.')),
                  );
                }
              },
              child: const Text('ثبت پیشنهاد', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMemberList(String branch) {
    final list = _members.where((m) => m.parentId == branch && m.isApproved).toList();
    if (list.isEmpty) {
      return const Center(child: Text('عضوی در این شاخه ثبت نشده است.'));
    }
    return ListView.builder(
      itemCount: list.length,
      itemBuilder: (context, index) {
        final member = list[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: const Color(0xFF004D40),
              child: Text(member.name.isNotEmpty ? member.name[0] : '؟', style: const TextStyle(color: Colors.white)),
            ),
            title: Text(member.name, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('${member.relation ?? "عضو خاندان"} | ${member.isAlive ? "در قید حیات" : "مرحوم"}'),
            trailing: member.phoneNumber != null && member.phoneNumber!.isNotEmpty
                ? const Icon(Icons.cake, color: Colors.orange)
                : null,
          ),
        );
      },
    );
  }

  Widget _buildPendingList() {
    final pendingList = _members.where((m) => !m.isApproved).toList();
    if (pendingList.isEmpty) {
      return const Center(
        child: Text('هیچ عضوی در انتظار تأیید نیست.', style: TextStyle(color: Colors.grey)),
      );
    }
    return ListView.builder(
      itemCount: pendingList.length,
      itemBuilder: (context, index) {
        final member = pendingList[index];
        return Card(
          margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          color: const Color(0xFFFFF8E1),
          child: ListTile(
            title: Text(member.name, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text('پیشنهاد نسبت: ${member.relation ?? "-"} | شماره: ${member.phoneNumber ?? "-"}'),
            trailing: IconButton(
              icon: const Icon(Icons.check_circle, color: Colors.green, size: 30),
              tooltip: 'تأیید توسط مدیر',
              onPressed: () {
                setState(() {
                  final idx = _members.indexWhere((m) => m.id == member.id);
                  if (idx != -1) {
                    _members[idx] = FamilyMember(
                      id: member.id,
                      name: member.name,
                      relation: member.relation,
                      phoneNumber: member.phoneNumber,
                      birthDate: member.birthDate,
                      parentId: member.parentId,
                      isApproved: true,
                    );
                  }
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('${member.name} تأیید و وارد شجره‌نامه شد.')),
                );
              },
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'شجره‌نامه خاندان اصیل کاشی حسینی و حسینی',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.amber,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white70,
          tabs: const [
            Tab(text: 'شاخه پدری'),
            Tab(text: 'شاخه مادری'),
            Tab(text: 'در انتظار تأیید'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildMemberList('father_root'),
          _buildMemberList('mother_root'),
          _buildPendingList(),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFF004D40),
        onPressed: _showAddMemberDialog,
        icon: const Icon(Icons.person_add, color: Colors.white),
        label: const Text('ثبت عضو جدید', style: TextStyle(color: Colors.white)),
      ),
    );
  }
}

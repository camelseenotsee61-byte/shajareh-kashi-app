import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'family_member.dart';

void main() {
  runApp(const ShajarehApp());
}

class ShajarehApp extends StatelessWidget {
  const ShajarehApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'شجره‌نامه خاندان کاشی حسینی',
      theme: ThemeData(
        fontFamily: 'sans-serif',
      ),
      home: const DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFF0D2B1E),
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('🌳', style: TextStyle(fontSize: 80)),
                  const SizedBox(height: 16),
                  const Text(
                    'شجره‌نامه خاندان کاشی حسینی',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'یادگار ماندگار پیوند، مهر و اصالت خانوادگی',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  const SizedBox(height: 24),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text('📌 ', style: TextStyle(fontSize: 16)),
                            Text(
                              'اهداف برنامه:',
                              style: TextStyle(
                                color: Colors.amber,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 10),
                        Text(
                          '• حفظ و انتقال شجره‌نامه به نسل‌های آینده\n'
                          '• تقویت پیوندهای خانوادگی و همدلی\n'
                          '• دست‌گیری از نیازمندان با حفظ آبرو و حرمت\n'
                          '• آلبوم خاطرات و دل‌نوشته‌های ماندگار اعضا',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            height: 1.8,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const FamilyTreePage(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.account_tree_rounded),
                      label: const Text(
                        'مشاهده شجره‌نامه خاندان',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amber,
                        foregroundColor: const Color(0xFF0D2B1E),
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MemberSuggestionPage(),
                          ),
                        );
                      },
                      icon: const Icon(Icons.person_add_alt_1),
                      label: const Text(
                        'پیشنهاد افزودن یا ویرایش عضو',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Colors.amber, width: 1.5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.shield_outlined, color: Colors.amber, size: 20),
                        SizedBox(width: 8),
                        Text(
                          'طراح و مدیر ارشد: حمید حسینی',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class MemberSuggestionPage extends StatefulWidget {
  const MemberSuggestionPage({super.key});

  @override
  State<MemberSuggestionPage> createState() => _MemberSuggestionPageState();
}

class _MemberSuggestionPageState extends State<MemberSuggestionPage> {
  final _nameController = TextEditingController();
  final _birthDateController = TextEditingController();
  final _deathDateController = TextEditingController();
  final _spouseController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _relationshipController = TextEditingController();

  String _requestType = 'افزودن عضو جدید';
  String _generatedText = '';

  @override
  void dispose() {
    _nameController.dispose();
    _birthDateController.dispose();
    _deathDateController.dispose();
    _spouseController.dispose();
    _descriptionController.dispose();
    _relationshipController.dispose();
    super.dispose();
  }

  String _val(TextEditingController c) => c.text.trim().isEmpty ? 'ذکر نشده' : c.text.trim();

  void _prepareSuggestion() {
    if (_nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('لطفاً نام و نام خانوادگی را وارد کنید.'),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    setState(() {
      _generatedText =
          '📋 پیام پیشنهاد تغییر در شجره‌نامه خاندان کاشی حسینی\n'
          '─────────────────────\n'
          '🔹 نوع درخواست: $_requestType\n'
          '👤 نام و نام خانوادگی: ${_nameController.text.trim()}\n'
          '🔗 نسبت با خاندان: ${_val(_relationshipController)}\n'
          '🎂 تاریخ تولد: ${_val(_birthDateController)}\n'
          '🕊 تاریخ وفات: ${_val(_deathDateController)}\n'
          '💍 نام همسر: ${_val(_spouseController)}\n'
          '📝 فرزندان و توضیحات تکمیلی: ${_val(_descriptionController)}\n'
          '─────────────────────\n'
          'این اطلاعات جهت بررسی و تأیید نهایی برای جناب حمید حسینی (مدیر برنامه) ارسال می‌شود.';
    });
  }

  void _copySuggestion() {
    if (_generatedText.isEmpty) return;
    Clipboard.setData(ClipboardData(text: _generatedText));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('متن پیشنهاد کپی شد. اکنون می‌توانید آن را در پیام‌رسان ارسال فرمایید.'),
        backgroundColor: Colors.green,
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        style: const TextStyle(color: Colors.white),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.amber),
          labelText: label,
          labelStyle: const TextStyle(color: Colors.white70),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.white24),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.amber, width: 1.5),
          ),
          filled: true,
          fillColor: Colors.white.withOpacity(0.06),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFF0D2B1E),
        appBar: AppBar(
          backgroundColor: const Color(0xFF091F15),
          title: const Text('پیشنهاد و ثبت عضو'),
          elevation: 0,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'افزودن عضو جدید', label: Text('افزودن عضو جدید')),
                    ButtonSegment(value: 'ویرایش اطلاعات عضو', label: Text('ویرایش اطلاعات عضو')),
                  ],
                  selected: {_requestType},
                  onSelectionChanged: (val) {
                    setState(() {
                      _requestType = val.first;
                    });
                  },
                  style: ButtonStyle(
                    foregroundColor: MaterialStateProperty.resolveWith(
                        (states) => states.contains(MaterialState.selected) ? const Color(0xFF0D2B1E) : Colors.white),
                    backgroundColor: MaterialStateProperty.resolveWith(
                        (states) => states.contains(MaterialState.selected) ? Colors.amber : Colors.transparent),
                  ),
                ),
                const SizedBox(height: 20),
                _buildField(controller: _nameController, label: 'نام و نام خانوادگی (الزامی)', icon: Icons.person),
                _buildField(controller: _relationshipController, label: 'نسبت با خاندان (مثال: فرزند حمید)', icon: Icons.group),
                _buildField(controller: _birthDateController, label: 'تاریخ تولد (مثال: ۱۳۶۰/۰۵/۱۵)', icon: Icons.cake),
                _buildField(controller: _deathDateController, label: 'تاریخ وفات (در صورت فوت)', icon: Icons.bedtime),
                _buildField(controller: _spouseController, label: 'نام همسر', icon: Icons.favorite_border),
                _buildField(controller: _descriptionController, label: 'فرزندان، خاطرات یا توضیحات تکمیلی', icon: Icons.notes, maxLines: 3),
                const SizedBox(height: 10),
                ElevatedButton.icon(
                  onPressed: _prepareSuggestion,
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text('آماده‌سازی متن پیشنهاد'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.amber,
                    foregroundColor: const Color(0xFF0D2B1E),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                if (_generatedText.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.amber.withOpacity(0.5)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          _generatedText,
                          style: const TextStyle(color: Colors.white, height: 1.8, fontSize: 13),
                        ),
                        const SizedBox(height: 14),
                        ElevatedButton.icon(
                          onPressed: _copySuggestion,
                          icon: const Icon(Icons.copy),
                          label: const Text('کپی متن جهت ارسال در پیام‌رسان'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class FamilyTreePage extends StatelessWidget {
  const FamilyTreePage({super.key});

  static final List<FamilyMember> allMembersList = [
    const FamilyMember(
      id: '1',
      name: 'مرحوم باقر و مرحومه سیده عالیه بیگم موسوی',
      description: 'ریشه و اجداد بزرگ خاندان کاشی حسینی',
    ),
    const FamilyMember(
      id: '2',
      name: 'مرحوم محمدحسن حسینی و مرحومه آقا سلطان فتحعلی',
      description: 'پدر و مادر بزرگوار نسل پیشین',
    ),
    const FamilyMember(
      id: '3',
      name: 'مرحوم میرزا محمدعلی کاشی حسینی',
      description: 'همسر: مرحومه جمیله حسینی',
    ),
    const FamilyMember(
      id: '4',
      name: 'مرحومه جمیله حسینی',
      description: 'همسر: مرحوم میرزا محمدعلی کاشی حسینی',
    ),
    const FamilyMember(
      id: '5',
      name: 'مرحوم حسن کاشی حسینی',
      description: 'از بزرگان خاندان',
    ),
    const FamilyMember(
      id: '6',
      name: 'مرحوم حسین کاشی حسینی',
      description: 'از بزرگان خاندان',
    ),
    const FamilyMember(
      id: '7',
      name: 'جناب علی کاشی حسینی',
      description: 'از اعضای محترم خاندان',
    ),
    const FamilyMember(
      id: '8',
      name: 'سرکار خانم صغرا کاشی حسینی',
      description: 'از بانوان بزرگوار خاندان',
    ),
    const FamilyMember(
      id: '9',
      name: 'سرکار خانم معصومه کاشی حسینی',
      description: 'از بانوان بزرگوار خاندان',
    ),
    const FamilyMember(
      id: '10',
      name: 'سرکار خانم فاطمه کاشی حسینی',
      description: 'از بانوان بزرگوار خاندان',
    ),
    const FamilyMember(
      id: '11',
      name: 'جناب حمید حسینی',
      spouse: 'منصوره رسولی',
      description: 'فرزندان: امیررضا، ریحانه، امیرعباس، زینب',
    ),
  ];

  Widget _buildSectionTitle(String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(width: 4, height: 20, color: Colors.amber),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.amber,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          if (subtitle.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 4, right: 12),
              child: Text(
                subtitle,
                style: const TextStyle(color: Colors.white60, fontSize: 12),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildPersonCard(
    BuildContext context, {
    required String name,
    required String role,
    String? birthDate,
    String? deathDate,
    String? spouse,
    List<String>? children,
    bool isHighlight = false,
    bool isDeceased = false,
  }) {
    final Color mainColor = isHighlight
        ? Colors.amber
        : (isDeceased ? Colors.white60 : Colors.tealAccent);

    return InkWell(
      onTap: () {
        showMemberDetails(
          context,
          FamilyMember(
            name: name,
            birthDate: birthDate,
            deathDate: deathDate,
            spouse: spouse,
            description: children != null && children.isNotEmpty
                ? 'فرزندان: ${children.join('، ')}'
                : null,
          ),
        );
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isHighlight
              ? Colors.amber.withOpacity(0.12)
              : Colors.white.withOpacity(0.06),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isHighlight ? Colors.amber : Colors.white24,
            width: isHighlight ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: mainColor.withOpacity(0.15),
              child: Icon(
                isDeceased ? Icons.local_florist_outlined : Icons.person,
                color: mainColor,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          name,
                          style: TextStyle(
                            color: isHighlight ? Colors.amber : Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: mainColor.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          role,
                          style: TextStyle(color: mainColor, fontSize: 11),
                        ),
                      ),
                    ],
                  ),
                  if (spouse != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      'همسر: $spouse',
                      style: const TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                  ],
                  if (children != null && children.isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      'فرزندان: ${children.join('، ')}',
                      style: const TextStyle(color: Colors.white60, fontSize: 12),
                    ),
                  ],
                ],
              ),
            ),
            const Icon(Icons.chevron_left, color: Colors.white38),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFF0D2B1E),
        appBar: AppBar(
          backgroundColor: const Color(0xFF091F15),
          title: const Text('نمای شجره‌نامه خاندان'),
          elevation: 0,
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildSectionTitle('ریشه و اجداد بزرگ', 'نسل اول و دوم'),
            _buildPersonCard(
              context,
              name: 'مرحوم باقر و مرحومه سیده عالیه بیگم موسوی',
              role: 'اجداد بزرگ',
              isDeceased: true,
            ),
            _buildPersonCard(
              context,
              name: 'مرحوم محمدحسن حسینی و مرحومه آقا سلطان فتحعلی',
              role: 'والدین نسل پیشین',
              isDeceased: true,
            ),

            _buildSectionTitle('نسل سوم خاندان', 'فرزندان محمدحسن حسینی'),
            _buildPersonCard(
              context,
              name: 'مرحوم میرزا محمدعلی کاشی حسینی',
              role: 'پدر بزرگوار',
              spouse: 'مرحومه جمیله حسینی',
              isDeceased: true,
            ),
            _buildPersonCard(
              context,
              name: 'مرحومه جمیله حسینی',
              role: 'مادر بزرگوار',
              spouse: 'مرحوم میرزا محمدعلی کاشی حسینی',
              isDeceased: true,
            ),

            _buildSectionTitle('نسل معاصر و برادران و خواهران', 'شاخه اصلی'),
            _buildPersonCard(
              context,
              name: 'مرحوم حسن کاشی حسینی',
              role: 'برادر',
              isDeceased: true,
            ),
            _buildPersonCard(
              context,
              name: 'مرحوم حسین کاشی حسینی',
              role: 'برادر',
              isDeceased: true,
            ),
            _buildPersonCard(
              context,
              name: 'جناب علی کاشی حسینی',
              role: 'برادر',
            ),
            _buildPersonCard(
              context,
              name: 'سرکار خانم صغرا کاشی حسینی',
              role: 'خواهر',
            ),
            _buildPersonCard(
              context,
              name: 'سرکار خانم معصومه کاشی حسینی',
              role: 'خواهر',
            ),
            _buildPersonCard(
              context,
              name: 'سرکار خانم فاطمه کاشی حسینی',
              role: 'خواهر',
            ),

            _buildSectionTitle('خانواده جناب حمید حسینی', 'شاخه مستقیم'),
            _buildPersonCard(
              context,
              name: 'جناب حمید حسینی',
              role: 'مدیر ارشد و طراح',
              spouse: 'منصوره رسولی',
              children: ['امیررضا', 'ریحانه', 'امیرعباس', 'زینب'],
              isHighlight: true,
            ),
          ],
        ),
      ),
    );
  }
}

void showMemberDetails(BuildContext context, FamilyMember member) {
  showModalBottomSheet(
    context: context,
    backgroundColor: const Color(0xFF091F15),
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                member.name,
                style: const TextStyle(
                  color: Colors.amber,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Divider(color: Colors.white24, height: 24),
              if (member.spouse != null) _detailRow('همسر:', member.spouse!),
              if (member.birthDate != null) _detailRow('تاریخ تولد:', member.birthDate!),
              if (member.deathDate != null) _detailRow('تاریخ وفات:', member.deathDate!),
              if (member.description != null) _detailRow('توضیحات:', member.description!),
              const SizedBox(height: 12),
            ],
          ),
        ),
      );
    },
  );
}

Widget _detailRow(String label, String value) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 8),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.w600),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(color: Colors.white),
          ),
        ),
      ],
    ),
  );
}

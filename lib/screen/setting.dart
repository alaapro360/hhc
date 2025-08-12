import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  _SettingScreenState createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  bool isReminderOff = false; // حالة التذكير
  String? userEmail;
  final FlutterLocalNotificationsPlugin _notificationsPlugin =
  FlutterLocalNotificationsPlugin();

  @override
  void initState() {
    super.initState();
    _fetchUserEmail();
    _initializeNotifications();
  }

  void _fetchUserEmail() {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      setState(() {
        userEmail = user.email;
      });
    }
  }

  void _initializeNotifications() async {
    const AndroidInitializationSettings androidSettings =
    AndroidInitializationSettings('@mipmap/ic_launcher');
    const InitializationSettings settings =
    InitializationSettings(android: androidSettings);
    await _notificationsPlugin.initialize(settings);
  }

  Future<void> _selectTimeAndScheduleReminder() async {
    TimeOfDay? selectedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (selectedTime != null) {
      _scheduleDailyNotification(selectedTime.hour, selectedTime.minute);
    }
  }

  void _scheduleDailyNotification(int hour, int minute) async {
    const AndroidNotificationDetails androidDetails =
    AndroidNotificationDetails(
      'reminder_channel',
      'التذكير الصحي',
      importance: Importance.high,
    );

    const NotificationDetails details =
    NotificationDetails(android: androidDetails);

    await _notificationsPlugin.show(
      0,
      '🔔 تذكير صحي',
      'حان وقت فحص صحتك! قم بالقياس الآن.',
      details,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("تم ضبط التذكير الصحي يوميًا في الساعة $hour:$minute")),
    );
  }

  void _toggleReminders(BuildContext context, bool currentValue, Function(bool) updateState) async {
    await _notificationsPlugin.cancelAll();

    bool newValue = !currentValue; // عكس قيمة الحالة

    updateState(newValue); // تحديث الحالة في StatefulWidget

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          newValue ? "تم إيقاف جميع التذكيرات" : "تم تفعيل جميع التذكيرات",
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: newValue ? Colors.grey : Colors.grey, // تغيير لون الـ SnackBar
        duration: const Duration(seconds: 2),
      ),
    );
  }



  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("تسجيل الخروج"),
          content: const Text("هل تريد تسجيل الخروج؟"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("إلغاء"),
            ),
            TextButton(
              onPressed: () async {
                await FirebaseAuth.instance.signOut();
                setState(() {
                  userEmail = null;
                });
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("تم تسجيل الخروج")),
                );
              },
              child: const Text("تسجيل الخروج"),
            ),
          ],
        );
      },
    );
  }

  void _openLanguageSelectionScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const LanguageSelectionScreen()),
    );
  }

  // void _exportFile() {
  //   ScaffoldMessenger.of(context).showSnackBar(
  //     const SnackBar(content: Text("تم تصدير الملف بنجاح!")),
  //   );
  // }

  void _connectToGoogleFit() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("تم ربط التطبيق بـ Google Fit")),
    );
  }

  void _openHelpScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const HelpScreen()),
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // خلفية فاتحة حديثة
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          'الإعدادات',
          style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const SizedBox(height: 10),

            /// 👤 **معلومات المستخدم**
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 2,
              child: ListTile(
                leading: CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.red[300],
                  child: const Icon(Icons.waving_hand, color: Colors.white, size: 30),
                ),
                title: const Text(
                  "مرحباً",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                subtitle: userEmail != null
                    ? Text(userEmail!, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500))
                    : null,
              ),
            ),

            const SizedBox(height: 10),

            /// 🔹 **الحساب**
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 2,
              child: ExpansionTile(
                leading: const Icon(Icons.manage_accounts_outlined, color: Colors.indigo),
                title: const Text('الحساب', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                children: [
                  if (userEmail != null)
                    Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Text(
                        "📧 $userEmail",
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ListTile(
                    leading: const Icon(Icons.logout, color: Colors.redAccent),
                    title: const Text("تسجيل الخروج"),
                    onTap: _showLogoutDialog,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            /// 🔔 **الإشعارات**
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 2,
              child: ExpansionTile(
                leading: const Icon(Icons.notifications_active_outlined, color: Colors.redAccent),
                title: const Text('الإشعارات', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                children: [
                  ListTile(
                    leading: const Icon(Icons.alarm, color: Colors.deepPurple),
                    title: const Text("ضبط تذكير صحي يومي"),
                    onTap: _selectTimeAndScheduleReminder,
                  ),
                  SwitchListTile(
          title: const Text("إيقاف جميع التذكيرات"),
          value: isReminderOff,
          onChanged: (bool value) {
            _toggleReminders(context, isReminderOff, (newValue) {
              setState(() {
                isReminderOff = newValue; // تحديث الحالة بعد تغييرها
              });
            });
          },
          secondary: Icon(
            Icons.cancel,
            color: isReminderOff ? Colors.red : Colors.grey, // تغيير اللون بناءً على الحالة
              ),
          ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            /// 🌍 **اللغة**
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 2,
              child: ListTile(
                leading: const Icon(Icons.language, color: Colors.blueAccent),
                title: const Text('اللغة'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                onTap: _openLanguageSelectionScreen,
              ),
            ),

            const SizedBox(height: 10),

            // Card(
            //   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            //   elevation: 2,
            //   child: ListTile(
            //     leading: const Icon(Icons.import_export, color: Colors.green),
            //     title: const Text('تصدير ملف'),
            //     trailing: const Icon(Icons.arrow_forward_ios, size: 18),
            //     onTap: _exportFile,
            //   ),
            // ),

            // const SizedBox(height: 10),

            /// 🔗 **ربط Google Fit**
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 2,
              child: ListTile(
                leading: const Icon(Icons.link, color: Colors.deepPurple),
                title: const Text('ربط بـ Google Fit'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                onTap: _connectToGoogleFit,
              ),
            ),

            const SizedBox(height: 10),

            /// ❓ **المساعدة**
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              elevation: 2,
              child: ListTile(
                leading: const Icon(Icons.help_outline_outlined, color: Colors.teal),
                title: const Text('مساعدة'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                onTap: _openHelpScreen,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// **🌍 شاشة اختيار اللغة**
class LanguageSelectionScreen extends StatelessWidget {
  const LanguageSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> languages = [
      {'name': 'العربية', 'flag': '🇸🇦'},
      {'name': 'English', 'flag': '🇬🇧'},
      {'name': 'Français', 'flag': '🇫🇷'},
      {'name': 'Español', 'flag': '🇪🇸'},
      {'name': '中文', 'flag': '🇨🇳'},
      {'name': '日本語', 'flag': '🇯🇵'},
      {'name': 'Deutsch', 'flag': '🇩🇪'},
      {'name': 'Русский', 'flag': '🇷🇺'},
      {'name': 'Italiano', 'flag': '🇮🇹'},
      {'name': '한국어', 'flag': '🇰🇷'},
      {'name': 'हिन्दी', 'flag': '🇮🇳'},
      {'name': 'Türkçe', 'flag': '🇹🇷'},
      {'name': 'Português', 'flag': '🇧🇷'},
      {'name': 'فارسی', 'flag': '🇮🇷'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("اختر اللغة")),
      body: ListView.separated(
        itemCount: languages.length,
        separatorBuilder: (context, index) => const Divider(),
        itemBuilder: (context, index) {
          return ListTile(
            leading: Text(languages[index]['flag']!, style: const TextStyle(fontSize: 24)),
            title: Text(languages[index]['name']!, style: const TextStyle(fontSize: 18)),
          );
        },
      ),
    );
  }
}

class HelpScreen extends StatelessWidget {
  const HelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("المساعدة", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0.5,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Directionality(
          textDirection: TextDirection.rtl, // ✅ محاذاة النصوص من اليمين لليسار
          child: ListView(
            children: [
              // 👋 مقدمة المساعدة
              _buildCard(
                "مرحبًا بك في قسم المساعدة",
                "نحن هنا لمساعدتك في استخدام تطبيق 'HHC' بكل سهولة. إذا كنت تواجه أي صعوبات أو لديك أسئلة، رجاءً اطلع على الأسئلة الشائعة أدناه أو تواصل معنا مباشرة.",
              ),

              // 📊 كيفية استخدام التطبيق
              _buildCard(
                "كيفية استخدام التطبيق",
                """
قياس نبضات القلب
اضغط على زر "قياس النبض". ضع إصبعك على عدسة الكاميرا الخلفية وانتظر حتى يكتمل القياس. تأكد من وجود إضاءة جيدة وثبات يدك أثناء القياس.

تسجيل النتائج
بعد كل قياس، يتم حفظ النتائج تلقائيًا في سجلاتك الصحية. يمكنك الاطلاع على النتائج السابقة من خلال قسم "السجلات".

تقييم الأعراض
انتقل إلى قسم "تقييم الأعراض" وأجب على الأسئلة المطروحة. سيقوم التطبيق بتقديم توصيات بناءً على إجاباتك.

إدخال بيانات التقارير الطبية
يمكنك إدخال بيانات من تقاريرك السابقة وسيتم تحليلها باستخدام الذكاء الاصطناعي لتقديم تشخيص أولي.

الإشعارات والتذكيرات
يمكنك تفعيل الإشعارات لتذكيرك بإجراء فحوصات دورية من خلال الإعدادات.
""",
              ),

              // ❓ الأسئلة الشائعة
              _buildCard(
                "الأسئلة الشائعة",
                """
كيف يمكنني تحسين دقة قياس النبض؟
تأكد من أن إصبعك يغطي العدسة بالكامل وأن الإضاءة مناسبة. تجنب الحركة أثناء القياس.

هل يمكنني مشاركة نتيجة القياس مع طبيبي؟
نعم، يمكنك مشاركتها مباشرة عبر أي وسائل للتواصل .

كيف يتم تحليل البيانات باستخدام الذكاء الاصطناعي؟
نستخدم خوارزميات متقدمة لتحليل البيانات الطبية وتقديم تشخيص أولي بناءً على المعايير الطبية المعتمدة.

هل بياناتي آمنة؟
نعم، جميع البيانات مشفرة ولا يتم مشاركتها مع أي جهات خارجية.
""",
              ),

              _buildCard(
                "تواصل معنا",
                """
إذا لم تجد الإجابة التي تبحث عنها، يمكنك التواصل مع فريق الدعم عبر:

📧 البريد الإلكتروني: support@HHC.com  
""",
              ),

              // 🔥 نصائح سريعة
              _buildCard(
                "نصائح سريعة",
                """
- تأكد من تحديث التطبيق إلى آخر نسخة للحصول على أفضل تجربة.  
- اقرأ قسم "التوصيات الطبية" لمعرفة المزيد عن صحة القلب وأسلوب الحياة الصحي.
""",
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  // 🔹 دالة لإنشاء كل بطاقة (Card) لتنسيق الفقرات
  Widget _buildCard(String title, String content) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.blueGrey,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              content,
              textAlign: TextAlign.start,
              style: const TextStyle(fontSize: 16, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}
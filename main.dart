import 'package:flutter/material.dart';

void main() {
  runApp(const TalabatiApp());
}

class TalabatiApp extends StatelessWidget {
  const TalabatiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'طلباتي',
      theme: ThemeData(
        primarySwatch: Colors.orange, // اللون البرتقالي شائع لتطبيقات التوصيل
        fontFamily: 'Arial', // يمكنك تغيير الخط لاحقاً
        useMaterial3: true,
      ),
      // نقطة البداية هي صفحة تسجيل الدخول
      home: const LoginPage(),
    );
  }
}


class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.delivery_dining, size: 100, color: Colors.orange),
                const SizedBox(height: 20),
                const Text(
                  "تطبيق طلباتي",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 40),
                // حقل البريد الإلكتروني
                TextField(
                  decoration: InputDecoration(
                    labelText: "البريد الإلكتروني",
                    prefixIcon: const Icon(Icons.email),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
                const SizedBox(height: 15),
                // حقل كلمة المرور
                TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: "كلمة المرور",
                    prefixIcon: const Icon(Icons.lock),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
                const SizedBox(height: 25),
                // زر تسجيل الدخول
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                    onPressed: () {
                      // الانتقال إلى الشاشة الرئيسية واستبدال الشاشة الحالية
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const MainScreen()),
                      );
                    },
                    child: const Text("تسجيل الدخول", style: TextStyle(color: Colors.white, fontSize: 18)),
                  ),
                ),
                const SizedBox(height: 15),
                // زر الانتقال لإنشاء حساب
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SignUpPage()),
                    );
                  },
                  child: const Text("ليس لديك حساب؟ قم بإنشاء حساب جديد"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ------------------- الصفحة 2: إنشاء حساب جديد -------------------
class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("إنشاء حساب جديد")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const Icon(Icons.person_add, size: 80, color: Colors.orange),
                const SizedBox(height: 20),
                TextField(
                  decoration: InputDecoration(
                    labelText: "الاسم الكامل",
                    prefixIcon: const Icon(Icons.person),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
                const SizedBox(height: 15),
                TextField(
                  decoration: InputDecoration(
                    labelText: "رقم الهاتف",
                    prefixIcon: const Icon(Icons.phone),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
                const SizedBox(height: 15),
                TextField(
                  decoration: InputDecoration(
                    labelText: "البريد الإلكتروني",
                    prefixIcon: const Icon(Icons.email),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
                const SizedBox(height: 15),
                TextField(
                  obscureText: true,
                  decoration: InputDecoration(
                    labelText: "كلمة المرور",
                    prefixIcon: const Icon(Icons.lock),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
                    onPressed: () {
                      // العودة لصفحة تسجيل الدخول بعد التسجيل
                      Navigator.pop(context);
                    },
                    child: const Text("إنشاء الحساب", style: TextStyle(color: Colors.white, fontSize: 18)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ------------------- الشاشة الرئيسية (الحاوية للتنقل) -------------------
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  // متغير لتحديد الصفحة الحالية
  int _currentIndex = 0;

  // قائمة الصفحات التي سيتم عرضها بناءً على الاختيار
  final List<Widget> _pages = [
    const HomePage(),      // الصفحة 3
    const OrdersPage(),    // الصفحة 4
    const ProfilePage(),   // الصفحة 5
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("طلباتي"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      // القائمة الجانبية (Drawer)
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: Colors.blueAccent),
              accountName: Text("مستخدم طلباتي"),
              accountEmail: Text("user@talabati.com"),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, color: Colors.blueAccent),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('الرئيسية'),
              onTap: () {
                Navigator.pop(context);
                setState(() => _currentIndex = 0);
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('الإعدادات'),
              onTap: () {
                Navigator.pop(context);
              },
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.exit_to_app, color: Colors.red),
              title: const Text('تسجيل الخروج', style: TextStyle(color: Colors.red)),
              onTap: () {
                // العودة لصفحة تسجيل الدخول
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                );
              },
            ),
          ],
        ),
      ),

      // عرض الصفحة الحالية
      body: _pages[_currentIndex],

      // شريط التنقل السفلي مع الخصائص المطلوبة
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        // خصائص BottomNavigationBar
        type: BottomNavigationBarType.fixed, // يجعل الأيقونات ثابتة إذا كانت أكثر من 3
        backgroundColor: Colors.white,
        selectedItemColor: Colors.blueGrey, // لون العنصر المختار
        unselectedItemColor: Colors.grey, // لون العناصر غير المختارة
        showUnselectedLabels: true, // إظهار النص للعناصر غير المختارة
        elevation: 10, // الظل
        selectedFontSize: 14,
        unselectedFontSize: 12,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'الرئيسية',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag),
            label: 'طلباتي',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'حسابي',
          ),
        ],
      ),
    );
  }
}

// ------------------- الصفحة 3: الرئيسية (المطاعم) -------------------
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 10,
      itemBuilder: (context, index) {
        return Card(
          margin: const EdgeInsets.all(10),
          elevation: 4,
          child: ListTile(
            leading: Container(
              width: 50,
              height: 50,
              color: Colors.orange.shade100,
              child: const Icon(Icons.fastfood, color: Colors.blueAccent),
            ),
            title: Text("مطعم رقم ${index + 1}"),
            subtitle: const Text("وجبات سريعة - تقييم 4.5"),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
          ),
        );
      },
    );
  }
}

// ------------------- الصفحة 4: الطلبات السابقة -------------------
class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        _buildOrderItem("طلب #1023", "تم التوصيل", Colors.green),
        _buildOrderItem("طلب #1024", "جاري التوصيل", Colors.blue),
        _buildOrderItem("طلب #1025", "ملغى", Colors.red),
      ],
    );
  }

  Widget _buildOrderItem(String title, String status, Color color) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: ListTile(
        leading: const Icon(Icons.receipt_long),
        title: Text(title),
        trailing: Text(
          status,
          style: TextStyle(color: color, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

// ------------------- الصفحة 5: الملف الشخصي -------------------
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 30),
        const CircleAvatar(
          radius: 50,
          backgroundColor: Colors.orange,
          child: Icon(Icons.person, size: 50, color: Colors.white),
        ),
        const SizedBox(height: 10),
        const Text("اسم المستخدم", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const Text("mohammaddahloos@.com", style: TextStyle(color: Colors.grey)),
        const SizedBox(height: 30),
        ListTile(
          leading: const Icon(Icons.location_on),
          title: const Text("العناوين المحفوظة"),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: () {},
        ),
        ListTile(
          leading: const Icon(Icons.payment),
          title: const Text("طرق الدفع"),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: () {},
        ),
        ListTile(
          leading: const Icon(Icons.help),
          title: const Text("الدعم الفني"),
          trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          onTap: () {},
        ),
      ],
    );
  }
}
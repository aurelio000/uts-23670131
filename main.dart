import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  static const String title = 'UTS Advance Mobile Programming';
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: title,
      theme: ThemeData(primarySwatch: Colors.indigo),
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => LoginPage(),
        '/dashboard': (context) => DashboardPage(),
        '/profile': (context) => ProfilePage(),
      },
    );
  }
}

// ===================== LOGIN PAGE =====================
class LoginPage extends StatefulWidget {
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _usernameCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  void _login() {
    if (_formKey.currentState!.validate()) {
      Navigator.pushReplacementNamed(context, '/dashboard',
          arguments: {'name': _usernameCtrl.text});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/logo.png', width: 100, height: 100),
                SizedBox(height: 16),
                Text('Selamat Datang',
                    style:
                        TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
                Text('Silakan login untuk melanjutkan',
                    style: TextStyle(color: Colors.grey[600])),
                SizedBox(height: 24),
                TextFormField(
                  controller: _usernameCtrl,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.person),
                    labelText: 'Username / Email',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                  validator: (val) =>
                      val == null || val.isEmpty ? 'Harap isi username' : null,
                ),
                SizedBox(height: 16),
                TextFormField(
                  controller: _passwordCtrl,
                  obscureText: true,
                  decoration: InputDecoration(
                    prefixIcon: Icon(Icons.lock),
                    labelText: 'Password',
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8)),
                  ),
                  validator: (val) =>
                      val == null || val.isEmpty ? 'Harap isi password' : null,
                ),
                SizedBox(height: 24),
                ElevatedButton(
                  onPressed: _login,
                  style: ElevatedButton.styleFrom(
                      minimumSize: Size(double.infinity, 48)),
                  child: Text('Login', style: TextStyle(fontSize: 16)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ===================== DASHBOARD PAGE =====================
class DashboardPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;
    final String name = args?['name'] ?? 'User';

    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard'),
        actions: [
          IconButton(
            icon: Icon(Icons.notifications),
            onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Belum ada notifikasi')),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(16),
              width: double.infinity,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Halo, $name',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  CircleAvatar(child: Icon(Icons.person)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset('assets/banner.png',
                    fit: BoxFit.cover, width: double.infinity, height: 150),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: GridView.count(
                crossAxisCount: 3,
                shrinkWrap: true,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                physics: NeverScrollableScrollPhysics(),
                children: [
                  _MenuItem(
                      icon: Icons.person,
                      label: 'Profil',
                      onTap: () => Navigator.pushNamed(context, '/profile',
                          arguments: {'name': name})),
                  _MenuItem(
                      icon: Icons.list,
                      label: 'Data',
                      onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Menu Data diklik')))),
                  _MenuItem(
                      icon: Icons.settings,
                      label: 'Pengaturan',
                      onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('Menu Pengaturan diklik')))),
                ],
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton.icon(
              icon: Icon(Icons.logout),
              label: Text('Logout'),
              onPressed: () => Navigator.pushReplacementNamed(context, '/'),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _MenuItem(
      {required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.grey[100],
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 34),
              SizedBox(height: 8),
              Text(label,
                  textAlign: TextAlign.center, style: TextStyle(fontSize: 14))
            ],
          ),
        ),
      ),
    );
  }
}

// ===================== PROFILE PAGE =====================
class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;
    final String name = args?['name'] ?? 'User';
    final String nim = '23670131';
    final String email = '$name@example.com';
    final String prodi = 'Informatika';
    final String semester = '5';

    return Scaffold(
      appBar: AppBar(title: Text('Profil')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CircleAvatar(radius: 60, child: Icon(Icons.person, size: 60)),
            SizedBox(height: 12),
            Text(name,
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            SizedBox(height: 4),
            Text('NIM: $nim'),
            Text(email),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(children: [
                  Text('Prodi', style: TextStyle(color: Colors.grey)),
                  Text(prodi, style: TextStyle(fontWeight: FontWeight.bold))
                ]),
                Column(children: [
                  Text('Semester', style: TextStyle(color: Colors.grey)),
                  Text(semester, style: TextStyle(fontWeight: FontWeight.bold))
                ]),
              ],
            ),
            SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: Icon(Icons.arrow_back),
              label: Text('Kembali ke Dashboard'),
            )
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class SinhVien {
  String name;
  int age;
  double gpa;

  SinhVien(this.name, this.age, this.gpa);

  String hienThiThongTin() {
    return 'Tên: $name | Tuổi: $age | GPA: ${gpa.toStringAsFixed(2)}';
  }
}

void hello() {
  debugPrint("Hello Dart");
}

int tinhTong(int a, int b) {
  return a + b;
}

int tinhTongArrow(int a, int b) => a + b;

int tinhTongList(List<int> list) {
  int tong = 0;
  for (int so in list) {
    tong += so;
  }
  return tong;
}

List<int> parseList(String text) {
  final parts = text
      .split(RegExp(r'[,\s]+'))
      .where((e) => e.trim().isNotEmpty)
      .toList();
  return parts.map((e) => int.parse(e)).toList();
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bài tập Dart',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F7FB),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Colors.indigo, width: 1.5),
          ),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class ExerciseItem {
  final String title;
  final String subtitle;
  final IconData icon;
  final Widget page;

  ExerciseItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.page,
  });
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      ExerciseItem(
        title: 'Bài 1',
        subtitle: 'Biến cơ bản',
        icon: Icons.badge_outlined,
        page: const Bai1Page(),
      ),
      ExerciseItem(
        title: 'Bài 2',
        subtitle: 'Phép toán',
        icon: Icons.calculate_outlined,
        page: const Bai2Page(),
      ),
      ExerciseItem(
        title: 'Bài 3',
        subtitle: 'Bool đậu/rớt',
        icon: Icons.rule_outlined,
        page: const Bai3Page(),
      ),
      ExerciseItem(
        title: 'Bài 4',
        subtitle: 'List<int>',
        icon: Icons.format_list_numbered_outlined,
        page: const Bai4Page(),
      ),
      ExerciseItem(
        title: 'Bài 5',
        subtitle: 'Map',
        icon: Icons.account_tree_outlined,
        page: const Bai5Page(),
      ),
      ExerciseItem(
        title: 'Bài 6',
        subtitle: 'Hàm hello()',
        icon: Icons.waving_hand_outlined,
        page: const Bai6Page(),
      ),
      ExerciseItem(
        title: 'Bài 7',
        subtitle: 'Hàm tính tổng',
        icon: Icons.functions_outlined,
        page: const Bai7Page(),
      ),
      ExerciseItem(
        title: 'Bài 8',
        subtitle: 'Arrow function',
        icon: Icons.bolt_outlined,
        page: const Bai8Page(),
      ),
      ExerciseItem(
        title: 'Bài 9',
        subtitle: 'Tổng List',
        icon: Icons.summarize_outlined,
        page: const Bai9Page(),
      ),
      ExerciseItem(
        title: 'Bài 10',
        subtitle: 'Class SinhVien',
        icon: Icons.groups_outlined,
        page: const Bai10Page(),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Trang chủ bài tập Dart'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.indigo.shade500, Colors.blue.shade400],
              ),
              borderRadius: BorderRadius.circular(22),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ứng dụng bài tập Dart',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Chọn từng bài để mở màn hình riêng, nhập dữ liệu và xử lý kết quả trực tiếp.',
                  style: TextStyle(color: Colors.white, height: 1.5),
                ),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              itemCount: items.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                childAspectRatio: 1.12,
              ),
              itemBuilder: (context, index) {
                final item = items[index];
                return InkWell(
                  borderRadius: BorderRadius.circular(22),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => item.page),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleAvatar(
                          radius: 24,
                          backgroundColor: Colors.indigo.shade50,
                          child: Icon(item.icon, color: Colors.indigo),
                        ),
                        const Spacer(),
                        Text(
                          item.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          item.subtitle,
                          style: TextStyle(
                            color: Colors.grey.shade700,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ExerciseScaffold extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final List<Widget> children;

  const ExerciseScaffold({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: Colors.indigo.shade50,
                    child: Icon(icon, color: Colors.indigo),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          description,
                          style: TextStyle(
                            color: Colors.grey.shade700,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }
}

Widget appField(
    String label,
    TextEditingController controller, {
      String? hint,
      TextInputType keyboardType = TextInputType.text,
      IconData? icon,
    }) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: icon != null ? Icon(icon) : null,
      ),
    ),
  );
}

Widget resultBox(String text) {
  return Container(
    width: double.infinity,
    margin: const EdgeInsets.only(top: 12),
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      color: const Color(0xFFF8FAFF),
      border: Border.all(color: const Color(0xFFD6E0FF)),
      borderRadius: BorderRadius.circular(16),
    ),
    child: Text(
      text.isEmpty ? 'Chưa có kết quả' : text,
      style: const TextStyle(fontSize: 15, height: 1.5),
    ),
  );
}

Widget actionButtons({
  required VoidCallback onRun,
  required VoidCallback onClear,
  String runText = 'Thực hiện',
}) {
  return Wrap(
    spacing: 10,
    runSpacing: 10,
    children: [
      ElevatedButton.icon(
        onPressed: onRun,
        icon: const Icon(Icons.play_arrow),
        label: Text(runText),
      ),
      OutlinedButton.icon(
        onPressed: onClear,
        icon: const Icon(Icons.refresh),
        label: const Text('Xóa kết quả'),
      ),
    ],
  );
}

class Bai1Page extends StatefulWidget {
  const Bai1Page({super.key});

  @override
  State<Bai1Page> createState() => _Bai1PageState();
}

class _Bai1PageState extends State<Bai1Page> {
  final name = TextEditingController();
  final age = TextEditingController();
  final gpa = TextEditingController();
  bool graduated = false;
  String result = '';

  @override
  void dispose() {
    name.dispose();
    age.dispose();
    gpa.dispose();
    super.dispose();
  }

  void run() {
    final a = int.tryParse(age.text.trim());
    final g = double.tryParse(gpa.text.trim());

    if (name.text.trim().isEmpty || a == null || g == null) {
      setState(() {
        result = 'Vui lòng nhập đúng tên, tuổi và GPA.';
      });
      return;
    }

    setState(() {
      result = '''
Tên sinh viên: ${name.text.trim()}
Tuổi: $a
Điểm trung bình: ${g.toStringAsFixed(2)}
Trạng thái tốt nghiệp: ${graduated ? "Đã tốt nghiệp" : "Chưa tốt nghiệp"}
''';
    });
  }

  @override
  Widget build(BuildContext context) {
    return ExerciseScaffold(
      title: 'Bài 1: Khai báo và sử dụng biến',
      description: 'Nhập tên, tuổi, GPA và trạng thái tốt nghiệp để hiển thị thông tin.',
      icon: Icons.badge_outlined,
      children: [
        appField('Tên sinh viên', name, icon: Icons.person_outline),
        appField(
          'Tuổi',
          age,
          keyboardType: TextInputType.number,
          icon: Icons.cake_outlined,
        ),
        appField(
          'Điểm trung bình (GPA)',
          gpa,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          icon: Icons.school_outlined,
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: const Text('Trạng thái tốt nghiệp'),
          subtitle: Text(graduated ? 'Đã tốt nghiệp' : 'Chưa tốt nghiệp'),
          value: graduated,
          onChanged: (v) => setState(() => graduated = v),
        ),
        actionButtons(
          onRun: run,
          onClear: () => setState(() => result = ''),
          runText: 'Hiển thị',
        ),
        resultBox(result),
      ],
    );
  }
}

class Bai2Page extends StatefulWidget {
  const Bai2Page({super.key});

  @override
  State<Bai2Page> createState() => _Bai2PageState();
}

class _Bai2PageState extends State<Bai2Page> {
  final soNguyen = TextEditingController();
  final soThuc = TextEditingController();
  String result = '';

  @override
  void dispose() {
    soNguyen.dispose();
    soThuc.dispose();
    super.dispose();
  }

  void run() {
    final a = int.tryParse(soNguyen.text.trim());
    final b = double.tryParse(soThuc.text.trim());

    if (a == null || b == null) {
      setState(() {
        result = 'Vui lòng nhập đúng 1 số nguyên và 1 số thực.';
      });
      return;
    }

    setState(() {
      result = '''
Cộng: $a + $b = ${a + b}
Trừ: $a - $b = ${a - b}
Nhân: $a × $b = ${a * b}
Chia: $a ÷ $b = ${a / b}
''';
    });
  }

  @override
  Widget build(BuildContext context) {
    return ExerciseScaffold(
      title: 'Bài 2: Phép toán với số',
      description: 'Nhập 1 số nguyên và 1 số thực để thực hiện các phép toán cơ bản.',
      icon: Icons.calculate_outlined,
      children: [
        appField(
          'Số nguyên',
          soNguyen,
          keyboardType: TextInputType.number,
          icon: Icons.looks_one_outlined,
        ),
        appField(
          'Số thực',
          soThuc,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          icon: Icons.pin_outlined,
        ),
        actionButtons(
          onRun: run,
          onClear: () => setState(() => result = ''),
          runText: 'Tính toán',
        ),
        resultBox(result),
      ],
    );
  }
}

class Bai3Page extends StatefulWidget {
  const Bai3Page({super.key});

  @override
  State<Bai3Page> createState() => _Bai3PageState();
}

class _Bai3PageState extends State<Bai3Page> {
  final hoTen = TextEditingController();
  final diem = TextEditingController();
  String result = '';

  @override
  void dispose() {
    hoTen.dispose();
    diem.dispose();
    super.dispose();
  }

  void run() {
    final score = double.tryParse(diem.text.trim());

    if (hoTen.text.trim().isEmpty || score == null) {
      setState(() {
        result = 'Vui lòng nhập đúng họ tên và điểm.';
      });
      return;
    }

    final dau = score >= 5;
    setState(() {
      result = '''
Họ tên: ${hoTen.text.trim()}
Điểm: $score
Biến bool kết quả: $dau
Kết luận: ${dau ? "Sinh viên đậu" : "Sinh viên rớt"}
''';
    });
  }

  @override
  Widget build(BuildContext context) {
    return ExerciseScaffold(
      title: 'Bài 3: Kiểm tra điều kiện với bool',
      description: 'Nhập họ tên và điểm để xác định đậu hay rớt.',
      icon: Icons.rule_outlined,
      children: [
        appField('Họ tên', hoTen, icon: Icons.person_outline),
        appField(
          'Điểm',
          diem,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          icon: Icons.grade_outlined,
        ),
        actionButtons(
          onRun: run,
          onClear: () => setState(() => result = ''),
          runText: 'Kiểm tra',
        ),
        resultBox(result),
      ],
    );
  }
}

class Bai4Page extends StatefulWidget {
  const Bai4Page({super.key});

  @override
  State<Bai4Page> createState() => _Bai4PageState();
}

class _Bai4PageState extends State<Bai4Page> {
  final ds = TextEditingController();
  String result = '';

  @override
  void dispose() {
    ds.dispose();
    super.dispose();
  }

  void run() {
    try {
      final list = parseList(ds.text);
      if (list.length != 5) {
        setState(() {
          result = 'Vui lòng nhập đúng 5 số nguyên. Ví dụ: 1, 2, 3, 4, 5';
        });
        return;
      }

      setState(() {
        result = '''
Danh sách: $list
Phần tử đầu tiên: ${list.first}
Phần tử cuối cùng: ${list.last}
Tổng các phần tử: ${tinhTongList(list)}
''';
      });
    } catch (_) {
      setState(() {
        result = 'Dữ liệu không hợp lệ. Ví dụ đúng: 1, 2, 3, 4, 5';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ExerciseScaffold(
      title: 'Bài 4: Làm việc với List',
      description: 'Nhập đúng 5 số nguyên, cách nhau bằng dấu phẩy.',
      icon: Icons.format_list_numbered_outlined,
      children: [
        appField(
          'Danh sách 5 số',
          ds,
          hint: 'Ví dụ: 1, 2, 3, 4, 5',
          icon: Icons.list_alt_outlined,
        ),
        actionButtons(
          onRun: run,
          onClear: () => setState(() => result = ''),
          runText: 'Xử lý List',
        ),
        resultBox(result),
      ],
    );
  }
}

class Bai5Page extends StatefulWidget {
  const Bai5Page({super.key});

  @override
  State<Bai5Page> createState() => _Bai5PageState();
}

class _Bai5PageState extends State<Bai5Page> {
  final name = TextEditingController();
  final age = TextEditingController();
  final gpa = TextEditingController();
  String result = '';

  @override
  void dispose() {
    name.dispose();
    age.dispose();
    gpa.dispose();
    super.dispose();
  }

  void run() {
    final a = int.tryParse(age.text.trim());
    final g = double.tryParse(gpa.text.trim());

    if (name.text.trim().isEmpty || a == null || g == null) {
      setState(() {
        result = 'Vui lòng nhập đúng tên, tuổi và GPA.';
      });
      return;
    }

    final map = {
      "name": name.text.trim(),
      "age": a,
      "gpa": g,
    };

    setState(() {
      result = '''
Toàn bộ Map: $map
Tên: ${map["name"]}
Tuổi: ${map["age"]}
GPA: ${map["gpa"]}
''';
    });
  }

  @override
  Widget build(BuildContext context) {
    return ExerciseScaffold(
      title: 'Bài 5: Làm việc với Map',
      description: 'Nhập thông tin sinh viên và tạo Map key-value.',
      icon: Icons.account_tree_outlined,
      children: [
        appField('Tên sinh viên', name, icon: Icons.person_outline),
        appField(
          'Tuổi',
          age,
          keyboardType: TextInputType.number,
          icon: Icons.cake_outlined,
        ),
        appField(
          'GPA',
          gpa,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          icon: Icons.school_outlined,
        ),
        actionButtons(
          onRun: run,
          onClear: () => setState(() => result = ''),
          runText: 'Tạo Map',
        ),
        resultBox(result),
      ],
    );
  }
}

class Bai6Page extends StatefulWidget {
  const Bai6Page({super.key});

  @override
  State<Bai6Page> createState() => _Bai6PageState();
}

class _Bai6PageState extends State<Bai6Page> {
  String result = '';

  void run() {
    hello();
    setState(() {
      result = 'Hello Dart';
    });
  }

  @override
  Widget build(BuildContext context) {
    return ExerciseScaffold(
      title: 'Bài 6: Hàm không có tham số',
      description: 'Bấm nút để gọi hàm hello().',
      icon: Icons.waving_hand_outlined,
      children: [
        actionButtons(
          onRun: run,
          onClear: () => setState(() => result = ''),
          runText: 'Gọi hello()',
        ),
        resultBox(result),
      ],
    );
  }
}

class Bai7Page extends StatefulWidget {
  const Bai7Page({super.key});

  @override
  State<Bai7Page> createState() => _Bai7PageState();
}

class _Bai7PageState extends State<Bai7Page> {
  final a = TextEditingController();
  final b = TextEditingController();
  String result = '';

  @override
  void dispose() {
    a.dispose();
    b.dispose();
    super.dispose();
  }

  void run() {
    final x = int.tryParse(a.text.trim());
    final y = int.tryParse(b.text.trim());

    if (x == null || y == null) {
      setState(() {
        result = 'Vui lòng nhập đúng 2 số nguyên.';
      });
      return;
    }

    setState(() {
      result = 'tinhTong($x, $y) = ${tinhTong(x, y)}';
    });
  }

  @override
  Widget build(BuildContext context) {
    return ExerciseScaffold(
      title: 'Bài 7: Hàm có tham số và trả về',
      description: 'Nhập 2 số nguyên để tính tổng bằng hàm thường.',
      icon: Icons.functions_outlined,
      children: [
        appField(
          'Số a',
          a,
          keyboardType: TextInputType.number,
          icon: Icons.filter_1_outlined,
        ),
        appField(
          'Số b',
          b,
          keyboardType: TextInputType.number,
          icon: Icons.filter_2_outlined,
        ),
        actionButtons(
          onRun: run,
          onClear: () => setState(() => result = ''),
          runText: 'Tính tổng',
        ),
        resultBox(result),
      ],
    );
  }
}

class Bai8Page extends StatefulWidget {
  const Bai8Page({super.key});

  @override
  State<Bai8Page> createState() => _Bai8PageState();
}

class _Bai8PageState extends State<Bai8Page> {
  final a = TextEditingController();
  final b = TextEditingController();
  String result = '';

  @override
  void dispose() {
    a.dispose();
    b.dispose();
    super.dispose();
  }

  void run() {
    final x = int.tryParse(a.text.trim());
    final y = int.tryParse(b.text.trim());

    if (x == null || y == null) {
      setState(() {
        result = 'Vui lòng nhập đúng 2 số nguyên.';
      });
      return;
    }

    setState(() {
      result = '''
tinhTongArrow($x, $y) = ${tinhTongArrow(x, y)}

Nhận xét:
- Hàm thường: dùng khi có nhiều bước xử lý.
- Arrow function: dùng khi hàm chỉ có 1 biểu thức ngắn gọn.
''';
    });
  }

  @override
  Widget build(BuildContext context) {
    return ExerciseScaffold(
      title: 'Bài 8: Arrow function',
      description: 'Nhập 2 số nguyên để tính tổng bằng arrow function.',
      icon: Icons.bolt_outlined,
      children: [
        appField(
          'Số a',
          a,
          keyboardType: TextInputType.number,
          icon: Icons.filter_1_outlined,
        ),
        appField(
          'Số b',
          b,
          keyboardType: TextInputType.number,
          icon: Icons.filter_2_outlined,
        ),
        actionButtons(
          onRun: run,
          onClear: () => setState(() => result = ''),
          runText: 'Tính bằng arrow',
        ),
        resultBox(result),
      ],
    );
  }
}

class Bai9Page extends StatefulWidget {
  const Bai9Page({super.key});

  @override
  State<Bai9Page> createState() => _Bai9PageState();
}

class _Bai9PageState extends State<Bai9Page> {
  final ds = TextEditingController();
  String result = '';

  @override
  void dispose() {
    ds.dispose();
    super.dispose();
  }

  void run() {
    try {
      final list = parseList(ds.text);
      setState(() {
        result = '''
Danh sách: $list
Tổng danh sách = ${tinhTongList(list)}
''';
      });
    } catch (_) {
      setState(() {
        result = 'Dữ liệu không hợp lệ. Ví dụ đúng: 4, 5, 6, 7';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ExerciseScaffold(
      title: 'Bài 9: Hàm xử lý danh sách',
      description: 'Nhập một danh sách số nguyên để tính tổng.',
      icon: Icons.summarize_outlined,
      children: [
        appField(
          'Danh sách số',
          ds,
          hint: 'Ví dụ: 4, 5, 6, 7',
          icon: Icons.playlist_add_check_circle_outlined,
        ),
        actionButtons(
          onRun: run,
          onClear: () => setState(() => result = ''),
          runText: 'Tính tổng List',
        ),
        resultBox(result),
      ],
    );
  }
}

class Bai10Page extends StatefulWidget {
  const Bai10Page({super.key});

  @override
  State<Bai10Page> createState() => _Bai10PageState();
}

class _Bai10PageState extends State<Bai10Page> {
  final name1 = TextEditingController();
  final age1 = TextEditingController();
  final gpa1 = TextEditingController();
  final name2 = TextEditingController();
  final age2 = TextEditingController();
  final gpa2 = TextEditingController();
  String result = '';

  @override
  void dispose() {
    name1.dispose();
    age1.dispose();
    gpa1.dispose();
    name2.dispose();
    age2.dispose();
    gpa2.dispose();
    super.dispose();
  }

  void run() {
    final a1 = int.tryParse(age1.text.trim());
    final g1 = double.tryParse(gpa1.text.trim());
    final a2 = int.tryParse(age2.text.trim());
    final g2 = double.tryParse(gpa2.text.trim());

    if (name1.text.trim().isEmpty ||
        a1 == null ||
        g1 == null ||
        name2.text.trim().isEmpty ||
        a2 == null ||
        g2 == null) {
      setState(() {
        result = 'Vui lòng nhập đầy đủ thông tin cho 2 sinh viên.';
      });
      return;
    }

    final sv1 = SinhVien(name1.text.trim(), a1, g1);
    final sv2 = SinhVien(name2.text.trim(), a2, g2);

    setState(() {
      result = '''
Sinh viên 1: ${sv1.hienThiThongTin()}
Sinh viên 2: ${sv2.hienThiThongTin()}
''';
    });
  }

  @override
  Widget build(BuildContext context) {
    return ExerciseScaffold(
      title: 'Bài 10: Xây dựng lớp SinhVien',
      description: 'Nhập thông tin của 2 sinh viên rồi tạo đối tượng từ class.',
      icon: Icons.groups_outlined,
      children: [
        const Text(
          'Thông tin sinh viên 1',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 10),
        appField('Tên sinh viên 1', name1, icon: Icons.person_outline),
        appField(
          'Tuổi sinh viên 1',
          age1,
          keyboardType: TextInputType.number,
          icon: Icons.cake_outlined,
        ),
        appField(
          'GPA sinh viên 1',
          gpa1,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          icon: Icons.school_outlined,
        ),
        const SizedBox(height: 6),
        const Text(
          'Thông tin sinh viên 2',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 10),
        appField('Tên sinh viên 2', name2, icon: Icons.person_outline),
        appField(
          'Tuổi sinh viên 2',
          age2,
          keyboardType: TextInputType.number,
          icon: Icons.cake_outlined,
        ),
        appField(
          'GPA sinh viên 2',
          gpa2,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          icon: Icons.school_outlined,
        ),
        actionButtons(
          onRun: run,
          onClear: () => setState(() => result = ''),
          runText: 'Tạo 2 sinh viên',
        ),
        resultBox(result),
      ],
    );
  }
}
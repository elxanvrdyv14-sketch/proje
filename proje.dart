import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main() {
  runApp(TaskManagerApp());
}

// ================= MODELS =================
class User {
  final String id;
  final String name;
  final String email;
  final String role;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.role = 'user',
  });
}

class Task {
  final String id;
  String title;
  String description;
  DateTime dueDate;
  String status;
  final String userId;
  late final String categoryId;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.status,
    required this.userId,
    required this.categoryId,
  });
}

class Category {
  final String id;
  final String name;
  final Color color;

  Category({
    required this.id,
    required this.name,
    required this.color,
  });
}

class Program {
  final String id;
  final String name;
  final String description;
  final String code;
  final List<Task> tasks;

  Program({
    required this.id,
    required this.name,
    required this.description,
    required this.code,
    required this.tasks,
  });
}

// ================= MOCK DATA =================
List<User> mockUsers = [
  User(id: '1', name: 'Ali Yılmaz', email: 'ali@test.com', role: 'user'),
  User(id: '2', name: 'Admin User', email: 'admin@test.com', role: 'admin'),
  User(id: '3', name: 'Ayşe Demir', email: 'ayse@test.com', role: 'user'),
];

List<Task> mockTasks = [
  Task(
    id: '1',
    title: 'Flutter Uygulaması Geliştir',
    description: 'Mock data ile çalışan frontend uygulaması yap',
    dueDate: DateTime.now(),
    status: 'pending',
    userId: '1',
    categoryId: '1',
  ),
  Task(
    id: '2',
    title: 'Toplantıya Katıl',
    description: 'Saat 14:00\'da proje toplantısı',
    dueDate: DateTime.now().add(Duration(days: 1)),
    status: 'completed',
    userId: '1',
    categoryId: '2',
  ),
  Task(
    id: '3',
    title: 'Raporu Tamamla',
    description: 'Aylık raporu gönder',
    dueDate: DateTime.now().add(Duration(days: -1)),
    status: 'pending',
    userId: '1',
    categoryId: '3',
  ),
  Task(
    id: '4',
    title: 'Admin Task 1',
    description: 'Admin için örnek görev',
    dueDate: DateTime.now(),
    status: 'pending',
    userId: '2',
    categoryId: '1',
  ),
];

List<Category> mockCategories = [
  Category(id: '1', name: 'İş', color: Colors.blue),
  Category(id: '2', name: 'Kişisel', color: Colors.green),
  Category(id: '3', name: 'Acil', color: Colors.red),
  Category(id: '4', name: 'Eğlence', color: Colors.purple),
];

List<Program> mockPrograms = [
  Program(
    id: '1',
    name: 'Yazılım Geliştirme Programı',
    description: 'Flutter ve backend geliştirme programı',
    code: 'ABC123',
    tasks: mockTasks.sublist(0, 2),
  ),
  Program(
    id: '2',
    name: 'Yönetici Programı',
    description: 'Yöneticiler için özel program',
    code: 'ADMIN99',
    tasks: [mockTasks[3]],
  ),
];

// ================= GLOBAL STATE =================
User? currentUser;

// ================= MAIN APP =================
class TaskManagerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Task Manager',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// ================= SPLASH SCREEN =================
class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToHome();
  }

  void _navigateToHome() async {
    await Future.delayed(Duration(seconds: 2));

    // Varsayılan kullanıcı olarak user giriş yapılmış gibi davran
    currentUser = mockUsers[0];

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => DashboardScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.task_alt,
              size: 100,
              color: Colors.white,
            ),
            SizedBox(height: 20),
            Text(
              'Task Manager',
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 10),
            Text(
              'Frontend Demo Uygulaması',
              style: TextStyle(
                color: Colors.white.withOpacity(0.8),
              ),
            ),
            SizedBox(height: 40),
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= DASHBOARD SCREEN =================
class DashboardScreen extends StatefulWidget {
  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  DateTime _selectedDate = DateTime.now();
  int _selectedIndex = 0;
  bool _isAdminView = false;

  void _toggleAdminView() {
    setState(() {
      _isAdminView = !_isAdminView;
      if (_isAdminView) {
        currentUser = mockUsers[1]; // Admin kullanıcısı
      } else {
        currentUser = mockUsers[0]; // Normal kullanıcı
      }
    });
  }

  List<Task> get _filteredTasks {
    return mockTasks.where((task) {
      if (_isAdminView) {
        return true; // Admin tüm taskları görür
      }
      return task.userId == currentUser?.id;
    }).toList();
  }

  Widget _buildUserTasks() {
    final userTasks = _filteredTasks.where((t) => t.userId == currentUser?.id).toList();

    if (userTasks.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.task_alt_outlined, size: 60, color: Colors.grey[300]),
            SizedBox(height: 16),
            Text(
              'Henüz göreviniz yok',
              style: TextStyle(color: Colors.grey[600]),
            ),
            SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: _addNewTask,
              icon: Icon(Icons.add),
              label: Text('Yeni Görev Ekle'),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: userTasks.length,
      itemBuilder: (context, index) {
        final task = userTasks[index];
        final category = mockCategories.firstWhere(
              (cat) => cat.id == task.categoryId,
          orElse: () => Category(id: '', name: '', color: Colors.grey),
        );

        return Card(
          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: ListTile(
            leading: Checkbox(
              value: task.status == 'completed',
              onChanged: (value) {
                setState(() {
                  task.status = value == true ? 'completed' : 'pending';
                });
              },
            ),
            title: Text(
              task.title,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                decoration: task.status == 'completed'
                    ? TextDecoration.lineThrough
                    : null,
              ),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 4),
                Text(
                  task.description,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 12),
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: category.color,
                        shape: BoxShape.circle,
                      ),
                    ),
                    SizedBox(width: 6),
                    Text(
                      category.name,
                      style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                    ),
                    Spacer(),
                    Text(
                      DateFormat('dd.MM.yyyy').format(task.dueDate),
                      style: TextStyle(fontSize: 11, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ],
            ),
            trailing: IconButton(
              icon: Icon(Icons.more_vert),
              onPressed: () {
                _showTaskOptions(context, task);
              },
            ),
            onTap: () {
              _showTaskDetail(task);
            },
          ),
        );
      },
    );
  }

  Widget _buildAdminView() {
    return ListView.builder(
      itemCount: mockUsers.length,
      itemBuilder: (context, index) {
        final user = mockUsers[index];
        final userTasks = mockTasks.where((t) => t.userId == user.id).toList();
        final completedTasks = userTasks.where((t) => t.status == 'completed').length;

        return Card(
          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: user.role == 'admin' ? Colors.red[100] : Colors.blue[100],
              child: Text(user.name[0]),
            ),
            title: Text(user.name),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 4),
                Text(user.email),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.task_alt, size: 14, color: Colors.grey),
                    SizedBox(width: 4),
                    Text('$completedTasks/${userTasks.length} tamamlandı'),
                  ],
                ),
              ],
            ),
            trailing: Chip(
              label: Text(user.role.toUpperCase()),
              backgroundColor: user.role == 'admin' ? Colors.red[100] : Colors.blue[100],
              labelStyle: TextStyle(
                color: user.role == 'admin' ? Colors.red[800] : Colors.blue[800],
                fontSize: 10,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildProgramsView() {
    return ListView.builder(
      itemCount: mockPrograms.length,
      itemBuilder: (context, index) {
        final program = mockPrograms[index];
        return Card(
          margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: ListTile(
            leading: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(Icons.group_work, color: Colors.blue),
            ),
            title: Text(program.name),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 4),
                Text(program.description),
                SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.task_alt, size: 14, color: Colors.grey),
                    SizedBox(width: 4),
                    Text('${program.tasks.length} görev'),
                    SizedBox(width: 16),
                    Icon(Icons.code, size: 14, color: Colors.grey),
                    SizedBox(width: 4),
                    Text('Kod: ${program.code}'),
                  ],
                ),
              ],
            ),
            trailing: Icon(Icons.arrow_forward_ios, size: 16),
          ),
        );
      },
    );
  }

  Widget _buildCategoriesView() {
    return GridView.builder(
      padding: EdgeInsets.all(16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
      ),
      itemCount: mockCategories.length,
      itemBuilder: (context, index) {
        final category = mockCategories[index];
        final categoryTasks = mockTasks.where((t) => t.categoryId == category.id).toList();
        final completedTasks = categoryTasks.where((t) => t.status == 'completed').length;

        return Card(
          elevation: 3,
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: category.color.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.category, color: category.color),
                ),
                SizedBox(height: 12),
                Text(
                  category.name,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  '${categoryTasks.length} görev',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
                SizedBox(height: 4),
                if (categoryTasks.isNotEmpty)
                  LinearProgressIndicator(
                    value: completedTasks / categoryTasks.length,
                    backgroundColor: Colors.grey[200],
                    color: category.color,
                    minHeight: 4,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showTaskOptions(BuildContext context, Task task) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: Icon(Icons.edit),
              title: Text('Düzenle'),
              onTap: () {
                Navigator.pop(context);
                _editTask(task);
              },
            ),
            ListTile(
              leading: Icon(Icons.copy),
              title: Text('Kopyala'),
              onTap: () {
                Navigator.pop(context);
                _copyTask(task);
              },
            ),
            ListTile(
              leading: Icon(Icons.delete, color: Colors.red),
              title: Text('Sil', style: TextStyle(color: Colors.red)),
              onTap: () {
                Navigator.pop(context);
                _deleteTask(task);
              },
            ),
          ],
        );
      },
    );
  }

  void _showTaskDetail(Task task) {
    final category = mockCategories.firstWhere(
          (cat) => cat.id == task.categoryId,
      orElse: () => Category(id: '', name: '', color: Colors.grey),
    );

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(task.title),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                task.description,
                style: TextStyle(fontSize: 14),
              ),
              SizedBox(height: 16),
              Row(
                children: [
                  Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      color: category.color,
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: 8),
                  Text(category.name),
                ],
              ),
              SizedBox(height: 8),
              Row(
                children: [
                  Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                  SizedBox(width: 8),
                  Text(DateFormat('dd.MM.yyyy').format(task.dueDate)),
                ],
              ),
              SizedBox(height: 8),
              Row(
                children: [
                  Icon(
                    task.status == 'completed' ? Icons.check_circle : Icons.pending_actions,
                    size: 16,
                    color: task.status == 'completed' ? Colors.green : Colors.orange,
                  ),
                  SizedBox(width: 8),
                  Text(task.status == 'completed' ? 'Tamamlandı' : 'Bekliyor'),
                ],
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Kapat'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              _editTask(task);
            },
            child: Text('Düzenle'),
          ),
        ],
      ),
    );
  }

  void _addNewTask() {
    final newTaskId = (mockTasks.length + 1).toString();
    final newTask = Task(
      id: newTaskId,
      title: 'Yeni Görev',
      description: 'Bu yeni bir görevdir',
      dueDate: DateTime.now().add(Duration(days: 7)),
      status: 'pending',
      userId: currentUser?.id ?? '1',
      categoryId: '1',
    );

    setState(() {
      mockTasks.add(newTask);
    });

    _showTaskDetail(newTask);
  }

  void _editTask(Task task) {
    final titleController = TextEditingController(text: task.title);
    final descController = TextEditingController(text: task.description);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Görevi Düzenle'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: titleController,
                decoration: InputDecoration(
                  labelText: 'Başlık',
                  border: OutlineInputBorder(),
                ),
              ),
              SizedBox(height: 16),
              TextField(
                controller: descController,
                decoration: InputDecoration(
                  labelText: 'Açıklama',
                  border: OutlineInputBorder(),
                ),
                maxLines: 3,
              ),
              SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: task.categoryId,
                decoration: InputDecoration(
                  labelText: 'Kategori',
                  border: OutlineInputBorder(),
                ),
                items: mockCategories.map((category) {
                  return DropdownMenuItem(
                    value: category.id,
                    child: Row(
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: category.color,
                            shape: BoxShape.circle,
                          ),
                        ),
                        SizedBox(width: 8),
                        Text(category.name),
                      ],
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  task.categoryId = value!;
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('İptal'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                task.title = titleController.text;
                task.description = descController.text;
              });
              Navigator.pop(context);
            },
            child: Text('Kaydet'),
          ),
        ],
      ),
    );
  }

  void _copyTask(Task task) {
    final newTaskId = (mockTasks.length + 1).toString();
    final copiedTask = Task(
      id: newTaskId,
      title: '${task.title} (Kopya)',
      description: task.description,
      dueDate: task.dueDate.add(Duration(days: 1)),
      status: 'pending',
      userId: currentUser?.id ?? '1',
      categoryId: task.categoryId,
    );

    setState(() {
      mockTasks.add(copiedTask);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Görev kopyalandı'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _deleteTask(Task task) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Görevi Sil'),
        content: Text('"${task.title}" görevini silmek istediğinize emin misiniz?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('İptal'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                mockTasks.removeWhere((t) => t.id == task.id);
              });
              Navigator.pop(context);
            },
            child: Text('Sil'),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Task Manager'),
        actions: [
          IconButton(
            icon: Icon(_isAdminView ? Icons.person : Icons.admin_panel_settings),
            onPressed: _toggleAdminView,
            tooltip: _isAdminView ? 'Kullanıcı Görünümü' : 'Admin Görünümü',
          ),
          IconButton(
            icon: Icon(Icons.add),
            onPressed: _addNewTask,
            tooltip: 'Yeni Görev',
          ),
        ],
      ),
      body: _selectedIndex == 0
          ? (_isAdminView ? _buildAdminView() : _buildUserTasks())
          : _selectedIndex == 1
          ? _buildCategoriesView()
          : _buildProgramsView(),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: Icon(_isAdminView ? Icons.admin_panel_settings : Icons.task_alt),
            label: _isAdminView ? 'Admin' : 'Görevler',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.category),
            label: 'Kategoriler',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.group_work),
            label: 'Programlar',
          ),
        ],
      ),
    );
  }
}

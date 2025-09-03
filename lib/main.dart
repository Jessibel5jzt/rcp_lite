import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:english_words/english_words.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/app_localizations.dart';
import 'dart:async';
import 'dart:math';

// 计时记录数据类
class TimerRecord {
  final DateTime startTime;
  final DateTime endTime;
  final int duration; // 持续时间（秒）
  final String description;

  TimerRecord({
    required this.startTime,
    required this.endTime,
    required this.duration,
    this.description = '',
  });

  String get formattedDuration {
    int hours = duration ~/ 3600;
    int minutes = (duration % 3600) ~/ 60;
    int seconds = duration % 60;
    return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  String get formattedDate {
    return '${startTime.year}-${startTime.month.toString().padLeft(2, '0')}-${startTime.day.toString().padLeft(2, '0')}';
  }

  String get formattedStartTime {
    return '${startTime.hour.toString().padLeft(2, '0')}:${startTime.minute.toString().padLeft(2, '0')}';
  }

  String get formattedEndTime {
    return '${endTime.hour.toString().padLeft(2, '0')}:${endTime.minute.toString().padLeft(2, '0')}';
  }
}

void main() {
  runApp(const MyApp());
}

// 扩展的状态管理类 - 包含更多功能
class AppState extends ChangeNotifier {
  var currentWord = WordPair.random();
  var favoriteWords = <WordPair>[];
  int counter = 0;
  bool isDarkMode = false;
  
  // 语言设置
  Locale currentLocale = const Locale('zh', 'CN');
  
  // 新增功能状态
  String userName = 'Flutter 学习者';
  String userEmail = 'learner@flutter.dev';
  bool notifications = true;
  double fontSize = 16.0;
  Color accentColor = Colors.blue;
  List<String> todoList = [];
  List<String> completedTodos = [];
  int dailyGoal = 10;
  int todayClicks = 0;
  DateTime lastActiveDate = DateTime.now();
  
  // 统计数据
  int totalWordsGenerated = 0;
  int appUsageDays = 1;
  DateTime firstLaunchDate = DateTime.now();
  
  // 定时器相关
  Timer? _timer;
  int timerSeconds = 0;
  bool isTimerRunning = false;
  DateTime? timerStartTime;
  List<TimerRecord> timerRecords = [];

  // 语言切换方法
  void changeLanguage(Locale locale) {
    currentLocale = locale;
    // 根据语言调整默认用户名
    if (locale.languageCode == 'zh') {
      if (userName == 'Flutter Learner') {
        userName = 'Flutter 学习者';
      }
    } else {
      if (userName == 'Flutter 学习者') {
        userName = 'Flutter Learner';
      }
    }
    notifyListeners();
  }

  void getNext() {
    currentWord = WordPair.random();
    totalWordsGenerated++;
    notifyListeners();
  }

  void toggleFavorite() {
    if (favoriteWords.contains(currentWord)) {
      favoriteWords.remove(currentWord);
    } else {
      favoriteWords.add(currentWord);
    }
    notifyListeners();
  }

  void incrementCounter() {
    counter++;
    todayClicks++;
    _checkDailyGoal();
    notifyListeners();
  }

  void toggleTheme() {
    isDarkMode = !isDarkMode;
    notifyListeners();
  }

  void removeFavorite(WordPair word) {
    favoriteWords.remove(word);
    notifyListeners();
  }

  // 新增方法 - 用户信息管理
  void updateUserInfo(String name, String email) {
    userName = name;
    userEmail = email;
    notifyListeners();
  }

  void toggleNotifications() {
    notifications = !notifications;
    notifyListeners();
  }

  void updateFontSize(double size) {
    fontSize = size;
    notifyListeners();
  }

  void updateAccentColor(Color color) {
    accentColor = color;
    notifyListeners();
  }

  // TODO 列表管理
  void addTodo(String todo) {
    if (todo.isNotEmpty) {
      todoList.add(todo);
      notifyListeners();
    }
  }

  void removeTodo(String todo) {
    todoList.remove(todo);
    notifyListeners();
  }

  void completeTodo(String todo) {
    if (todoList.contains(todo)) {
      todoList.remove(todo);
      completedTodos.add(todo);
      notifyListeners();
    }
  }

  void uncompleTeTodo(String todo) {
    if (completedTodos.contains(todo)) {
      completedTodos.remove(todo);
      todoList.add(todo);
      notifyListeners();
    }
  }

  void clearCompletedTodos() {
    completedTodos.clear();
    notifyListeners();
  }

  // 每日目标检查
  void _checkDailyGoal() {
    if (todayClicks >= dailyGoal) {
      // 达成每日目标的逻辑可以在这里添加
    }
  }

  void updateDailyGoal(int goal) {
    dailyGoal = goal;
    notifyListeners();
  }

  void resetDailyProgress() {
    todayClicks = 0;
    lastActiveDate = DateTime.now();
    notifyListeners();
  }

  // 定时器功能
  void startTimer() {
    if (!isTimerRunning) {
      isTimerRunning = true;
      timerStartTime = DateTime.now();
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        timerSeconds++;
        notifyListeners();
      });
      notifyListeners();
    }
  }

  void stopTimer() {
    if (isTimerRunning && timerStartTime != null && timerSeconds > 0) {
      isTimerRunning = false;
      _timer?.cancel();
      
      // 保存计时记录（无描述）
      final endTime = DateTime.now();
      final record = TimerRecord(
        startTime: timerStartTime!,
        endTime: endTime,
        duration: timerSeconds,
        description: '', // 默认无描述，后续可以通过对话框添加
      );
      timerRecords.add(record);
      
      notifyListeners();
    } else if (isTimerRunning) {
      isTimerRunning = false;
      _timer?.cancel();
      notifyListeners();
    }
  }

  void resetTimer() {
    // 如果正在运行，先停止并保存记录
    if (isTimerRunning) {
      stopTimer();
      // 为重置操作添加描述
      if (timerRecords.isNotEmpty) {
        final lastIndex = timerRecords.length - 1;
        updateTimerRecordDescription(lastIndex, 'Reset');
      }
    }
    timerSeconds = 0;
    timerStartTime = null;
    notifyListeners();
  }

  // 计时记录管理
  void deleteTimerRecord(int index) {
    if (index >= 0 && index < timerRecords.length) {
      timerRecords.removeAt(index);
      notifyListeners();
    }
  }

  void clearAllTimerRecords() {
    timerRecords.clear();
    notifyListeners();
  }

  void updateTimerRecordDescription(int index, String description) {
    if (index >= 0 && index < timerRecords.length) {
      final record = timerRecords[index];
      timerRecords[index] = TimerRecord(
        startTime: record.startTime,
        endTime: record.endTime,
        duration: record.duration,
        description: description,
      );
      notifyListeners();
    }
  }

  // 获取今日计时记录
  List<TimerRecord> get todayTimerRecords {
    final today = DateTime.now();
    return timerRecords.where((record) {
      return record.startTime.year == today.year &&
             record.startTime.month == today.month &&
             record.startTime.day == today.day;
    }).toList();
  }

  // 获取总计时时间
  int get totalTimerDuration {
    return timerRecords.fold(0, (sum, record) => sum + record.duration);
  }

  String get formattedTime {
    int hours = timerSeconds ~/ 3600;
    int minutes = (timerSeconds % 3600) ~/ 60;
    int seconds = timerSeconds % 60;
    return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  // 获取随机励志文本
  String getMotivationalQuote(AppLocalizations localizations) {
    final quotes = [
      localizations.motivationalQuote1,
      localizations.motivationalQuote2,
      localizations.motivationalQuote3,
      localizations.motivationalQuote4,
      localizations.motivationalQuote5,
      localizations.motivationalQuote6,
      localizations.todayMotivation,
    ];
    return quotes[Random().nextInt(quotes.length)];
  }

  // 获取应用使用统计
  Map<String, dynamic> getStats(AppLocalizations localizations) {
    return {
      localizations.favoriteWords: favoriteWords.length,
      localizations.clicksTotal: counter,
      localizations.clicksToday: todayClicks,
      localizations.wordsGenerated: totalWordsGenerated,
      localizations.todoItems: todoList.length,
      localizations.completedItems: completedTodos.length,
      localizations.usageDays: appUsageDays,
    };
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AppState(),
      child: Consumer<AppState>(
        builder: (context, appState, child) {
          return MaterialApp(
            title: 'Flutter Learning Demo',
            
            // 国际化配置
            localizationsDelegates: [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [
              Locale('en', 'US'),
              Locale('zh', 'CN'),
            ],
            locale: appState.currentLocale,
            
            theme: appState.isDarkMode
                ? ThemeData.dark(useMaterial3: true).copyWith(
                    colorScheme: ColorScheme.fromSeed(
                      seedColor: appState.accentColor,
                      brightness: Brightness.dark,
                    ),
                  )
                : ThemeData(
                    useMaterial3: true,
                    colorScheme: ColorScheme.fromSeed(
                      seedColor: appState.accentColor,
                    ),
                  ),
            home: const MainPage(),
          );
        },
      ),
    );
  }
}

// 主页面 - 扩展为6个页面
class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  var selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final localizations = AppLocalizations.of(context)!;
    
    Widget page;
    switch (selectedIndex) {
      case 0:
        page = const HomePage();
        break;
      case 1:
        page = const FavoritesPage();
        break;
      case 2:
        page = const CounterPage();
        break;
      case 3:
        page = TodoPage();
        break;
      case 4:
        page = StatsPage();
        break;
      case 5:
        page = const SettingsPage();
        break;
      default:
        throw UnimplementedError(localizations.pageNotImplemented(selectedIndex));
    }

    return Scaffold(
      body: Row(
        children: [
          SafeArea(
            child: NavigationRail(
              extended: MediaQuery.of(context).size.width > 800,
              destinations: [
                NavigationRailDestination(
                  icon: const Icon(Icons.home),
                  label: Text(localizations.home),
                ),
                NavigationRailDestination(
                  icon: const Icon(Icons.favorite),
                  label: Text(localizations.favorites),
                ),
                NavigationRailDestination(
                  icon: const Icon(Icons.add_circle),
                  label: Text(localizations.counter),
                ),
                NavigationRailDestination(
                  icon: const Icon(Icons.checklist),
                  label: Text(localizations.todo),
                ),
                NavigationRailDestination(
                  icon: const Icon(Icons.analytics),
                  label: Text(localizations.stats),
                ),
                NavigationRailDestination(
                  icon: const Icon(Icons.settings),
                  label: Text(localizations.settings),
                ),
              ],
              selectedIndex: selectedIndex,
              onDestinationSelected: (value) {
                setState(() {
                  selectedIndex = value;
                });
              },
              backgroundColor: Theme.of(context).colorScheme.surface,
            ),
          ),
          Expanded(
            child: Container(
              color: Theme.of(context).colorScheme.primaryContainer.withOpacity(0.1),
              child: page,
            ),
          ),
        ],
      ),
      // 添加浮动操作按钮 - 快速操作
      floatingActionButton: _buildFloatingActionButton(selectedIndex, appState, context),
    );
  }

  Widget? _buildFloatingActionButton(int pageIndex, AppState appState, BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    switch (pageIndex) {
      case 0: // 首页
        return FloatingActionButton.extended(
          onPressed: () => appState.getNext(),
          icon: const Icon(Icons.refresh),
          label: Text(localizations.randomWord),
        );
      case 2: // 计数器页面
        return FloatingActionButton(
          onPressed: () => appState.incrementCounter(),
          child: const Icon(Icons.add),
        );
      case 3: // 待办页面
        return FloatingActionButton(
          onPressed: () => _showAddTodoDialog(context, appState),
          child: const Icon(Icons.add),
        );
      default:
        return null;
    }
  }

  void _showAddTodoDialog(BuildContext context, AppState appState) {
    final controller = TextEditingController();
    final localizations = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(localizations.addTodo),
        content: TextField(
          controller: controller,
          decoration: InputDecoration(
            hintText: localizations.todoPlaceholder,
            border: const OutlineInputBorder(),
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(localizations.cancel),
          ),
          FilledButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                appState.addTodo(controller.text);
                Navigator.pop(context);
              }
            },
            child: Text(localizations.add),
          ),
        ],
      ),
    );
  }
}

// 首页 - 增强版单词生成器
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    var appState = context.watch<AppState>();
    var word = appState.currentWord;
    var localizations = AppLocalizations.of(context)!;

    IconData icon;
    if (appState.favoriteWords.contains(word)) {
      icon = Icons.favorite;
    } else {
      icon = Icons.favorite_border;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.wordGenerator),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.lightbulb),
            onPressed: () => _showMotivationalDialog(context, appState),
            tooltip: localizations.motivationalQuote,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 励志卡片
            Card(
              color: Theme.of(context).colorScheme.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const Icon(Icons.star, size: 24),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        appState.getMotivationalQuote(localizations),
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            
            // 主单词卡片
            Card(
              elevation: 8,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(32),
                child: Column(
                  children: [
                    Text(
                      word.asLowerCase,
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                            color: appState.accentColor,
                            fontWeight: FontWeight.bold,
                            fontSize: appState.fontSize + 24,
                          ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      word.asPascalCase,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7),
                            fontSize: appState.fontSize + 4,
                          ),
                    ),
                    const SizedBox(height: 24),
                    
                    // 操作按钮
                    Wrap(
                      spacing: 12,
                      runSpacing: 12,
                      alignment: WrapAlignment.center,
                      children: [
                        ElevatedButton.icon(
                          onPressed: () => appState.toggleFavorite(),
                          icon: Icon(icon),
                          label: Text(appState.favoriteWords.contains(word) ? localizations.favorited : localizations.favorite),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: appState.favoriteWords.contains(word) 
                                ? Colors.red.withOpacity(0.1) 
                                : null,
                          ),
                        ),
                        ElevatedButton.icon(
                          onPressed: () => appState.getNext(),
                          icon: const Icon(Icons.refresh),
                          label: Text(localizations.next),
                        ),
                        ElevatedButton.icon(
                          onPressed: () => _shareWord(context, word),
                          icon: const Icon(Icons.share),
                          label: Text(localizations.share),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            // 统计信息卡片
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    context,
                    localizations.favoriteWords,
                    appState.favoriteWords.length.toString(),
                    Icons.favorite,
                    Colors.red,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    context,
                    localizations.wordsGenerated,
                    appState.totalWordsGenerated.toString(),
                    Icons.refresh,
                    appState.accentColor,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 20),
            
            // 最近收藏预览
            if (appState.favoriteWords.isNotEmpty) ...[
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        localizations.recentFavorites,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 8),
                      Wrap(
                        spacing: 8,
                        children: appState.favoriteWords
                            .take(5)
                            .map((word) => Chip(
                                  label: Text(word.asLowerCase),
                                  avatar: const Icon(Icons.favorite, size: 16),
                                ))
                            .toList(),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(BuildContext context, String title, String value, 
      IconData icon, Color color) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 8),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: color,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            Text(
              title,
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  void _showMotivationalDialog(BuildContext context, AppState appState) {
    final localizations = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(localizations.motivationalQuote),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.psychology, size: 64, color: Colors.orange),
            const SizedBox(height: 16),
            Text(
              appState.getMotivationalQuote(localizations),
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(localizations.close),
          ),
        ],
      ),
    );
  }

  void _shareWord(BuildContext context, WordPair word) {
    final localizations = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(localizations.share),
        content: Text('${localizations.share}: ${word.asLowerCase}'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(localizations.cancel),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(localizations.wordCopied(word.asLowerCase)),
                  action: SnackBarAction(
                    label: localizations.close,
                    onPressed: () {},
                  ),
                ),
              );
            },
            child: Text(localizations.copy),
          ),
        ],
      ),
    );
  }
}

// 待办事项页面 - 全新功能
class TodoPage extends StatelessWidget {
  TodoPage({super.key});

  @override
  Widget build(BuildContext context) {
    var appState = context.watch<AppState>();
    var localizations = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text('${localizations.todoList} (${appState.todoList.length})'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          if (appState.completedTodos.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.delete_sweep),
              onPressed: () => _showClearCompletedDialog(context, appState),
              tooltip: localizations.clearCompleted,
            ),
        ],
      ),
      body: appState.todoList.isEmpty && appState.completedTodos.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.checklist, size: 64, color: Colors.grey),
                  const SizedBox(height: 16),
                  Text(
                    localizations.noTodos,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ],
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // 未完成的待办事项
                if (appState.todoList.isNotEmpty) ...[
                  Text(
                    localizations.pendingWithCount(appState.todoList.length),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 8),
                  ...appState.todoList.map((todo) => Card(
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        child: ListTile(
                          leading: IconButton(
                            icon: const Icon(Icons.circle_outlined),
                            onPressed: () => appState.completeTodo(todo),
                          ),
                          title: Text(todo),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () => _showDeleteDialog(context, appState, todo, false),
                          ),
                        ),
                      )),
                ],
                
                // 已完成的待办事项
                if (appState.completedTodos.isNotEmpty) ...[
                  const SizedBox(height: 24),
                  Text(
                    localizations.completedWithCount(appState.completedTodos.length),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                  ),
                  const SizedBox(height: 8),
                  ...appState.completedTodos.map((todo) => Card(
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        color: Colors.green.withOpacity(0.1),
                        child: ListTile(
                          leading: IconButton(
                            icon: const Icon(Icons.check_circle, color: Colors.green),
                            onPressed: () => appState.uncompleTeTodo(todo),
                          ),
                          title: Text(
                            todo,
                            style: const TextStyle(
                              decoration: TextDecoration.lineThrough,
                              color: Colors.grey,
                            ),
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () => _showDeleteDialog(context, appState, todo, true),
                          ),
                        ),
                      )),
                ],
                
                // 统计信息
                const SizedBox(height: 24),
                Card(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildTodoStat(
                              context,
                              localizations.pending,
                              appState.todoList.length.toString(),
                              Icons.radio_button_unchecked,
                              Colors.orange,
                            ),
                            _buildTodoStat(
                              context,
                              localizations.completed,
                              appState.completedTodos.length.toString(),
                              Icons.check_circle,
                              Colors.green,
                            ),
                            _buildTodoStat(
                              context,
                              localizations.total,
                              (appState.todoList.length + appState.completedTodos.length).toString(),
                              Icons.list,
                              Theme.of(context).colorScheme.primary,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildTodoStat(BuildContext context, String label, String value, 
      IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: color,
                fontWeight: FontWeight.bold,
              ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }

  void _showDeleteDialog(BuildContext context, AppState appState, 
      String todo, bool isCompleted) {
    final localizations = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(localizations.deleteTodo),
        content: Text(localizations.deleteTodoConfirm(todo)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(localizations.cancel),
          ),
          FilledButton(
            onPressed: () {
              if (isCompleted) {
                appState.completedTodos.remove(todo);
              } else {
                appState.removeTodo(todo);
              }
              Navigator.pop(context);
            },
            child: Text(localizations.delete),
          ),
        ],
      ),
    );
  }

  void _showClearCompletedDialog(BuildContext context, AppState appState) {
    final localizations = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(localizations.clearCompleted),
        content: Text(localizations.clearCompletedConfirm(appState.completedTodos.length)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(localizations.cancel),
          ),
          FilledButton(
            onPressed: () {
              appState.clearCompletedTodos();
              Navigator.pop(context);
            },
            child: Text(localizations.clearAll),
          ),
        ],
      ),
    );
  }
}

// 统计页面 - 数据分析
class StatsPage extends StatelessWidget {
  StatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    var appState = context.watch<AppState>();
    var localizations = AppLocalizations.of(context)!;
    var stats = appState.getStats(localizations);

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.statisticsAnalysis),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(localizations.statsDataRefreshed)),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 今日进度
            Card(
              color: appState.accentColor.withOpacity(0.1),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      localizations.todayProgress,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                localizations.todayClicksProgress(appState.todayClicks, appState.dailyGoal),
                                style: Theme.of(context).textTheme.bodyLarge,
                              ),
                              const SizedBox(height: 8),
                              LinearProgressIndicator(
                                value: appState.todayClicks / appState.dailyGoal,
                                backgroundColor: Colors.grey.withOpacity(0.3),
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  appState.todayClicks >= appState.dailyGoal 
                                      ? Colors.green 
                                      : appState.accentColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),
                        if (appState.todayClicks >= appState.dailyGoal)
                          const Icon(Icons.check_circle, color: Colors.green, size: 32),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 16),
            
            // 定时器
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      localizations.studyTimer,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      appState.formattedTime,
                      style: Theme.of(context).textTheme.displayMedium?.copyWith(
                            fontFamily: 'monospace',
                            fontWeight: FontWeight.bold,
                            color: appState.accentColor,
                          ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ElevatedButton.icon(
                          onPressed: appState.isTimerRunning ? null : appState.startTimer,
                          icon: const Icon(Icons.play_arrow),
                          label: Text(localizations.start),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton.icon(
                          onPressed: appState.isTimerRunning ? () {
                            // 立即停止计时器并保存基本记录
                            final duration = appState.timerSeconds;
                            final startTime = appState.timerStartTime;
                            appState.stopTimer(); // 立即停止
                            
                            // 然后显示添加描述的对话框
                            _showAddDescriptionDialog(context, appState, localizations, duration, startTime!);
                          } : null,
                          icon: const Icon(Icons.pause),
                          label: Text(localizations.pause),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton.icon(
                          onPressed: appState.resetTimer,
                          icon: const Icon(Icons.stop),
                          label: Text(localizations.reset),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        TextButton.icon(
                          onPressed: () {
                            _showTimerRecordsDialog(context, appState, localizations);
                          },
                          icon: const Icon(Icons.history),
                          label: Text('${localizations.records} (${appState.timerRecords.length})'),
                        ),
                        const SizedBox(width: 16),
                        if (appState.timerRecords.isNotEmpty)
                          Text(
                            '${localizations.totalTime}: ${_formatDuration(appState.totalTimerDuration)}',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 16),
            
            // 统计网格
            Text(
              localizations.appStatistics,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              childAspectRatio: 1.3,
              mainAxisSpacing: 8,
              crossAxisSpacing: 8,
              children: stats.entries.map((entry) {
                IconData getIconForStat(String key) {
                  if (key == localizations.favoriteWords) return Icons.favorite;
                  if (key == localizations.clicksTotal) return Icons.touch_app;
                  if (key == localizations.clicksToday) return Icons.today;
                  if (key == localizations.generatedWords) return Icons.refresh;
                  if (key == localizations.todoItems) return Icons.checklist;
                  if (key == localizations.completedItems) return Icons.check_circle;
                  if (key == localizations.usageDays) return Icons.calendar_today;
                  return Icons.bar_chart;
                }
                
                final colors = [
                  Colors.red, Colors.blue, Colors.green, Colors.orange,
                  Colors.purple, Colors.teal, Colors.indigo,
                ];
                
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          getIconForStat(entry.key),
                          size: 28,
                          color: colors[stats.keys.toList().indexOf(entry.key) % colors.length],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          entry.value.toString(),
                          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: colors[stats.keys.toList().indexOf(entry.key) % colors.length],
                              ),
                        ),
                        Text(
                          entry.key,
                          style: Theme.of(context).textTheme.bodySmall,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  // 格式化持续时间
  String _formatDuration(int seconds) {
    int hours = seconds ~/ 3600;
    int minutes = (seconds % 3600) ~/ 60;
    int secs = seconds % 60;
    return '${hours.toString().padLeft(2, '0')}:${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  // 显示添加描述对话框（计时器已停止）
  void _showAddDescriptionDialog(BuildContext context, AppState appState, AppLocalizations localizations, int duration, DateTime startTime) {
    final TextEditingController descriptionController = TextEditingController();
    
    showDialog(
      context: context,
      barrierDismissible: false, // 防止意外关闭
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(localizations.saveRecord),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('${localizations.duration}: ${_formatDuration(duration)}'),
              const SizedBox(height: 16),
              TextField(
                controller: descriptionController,
                decoration: InputDecoration(
                  labelText: localizations.description,
                  hintText: localizations.descriptionPlaceholder,
                  border: const OutlineInputBorder(),
                ),
                maxLines: 2,
                autofocus: true,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                // 保存没有描述的记录
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(localizations.saveRecord)),
                );
              },
              child: Text(localizations.cancel),
            ),
            ElevatedButton(
              onPressed: () {
                // 更新最后一条记录的描述
                if (appState.timerRecords.isNotEmpty) {
                  final lastIndex = appState.timerRecords.length - 1;
                  appState.updateTimerRecordDescription(lastIndex, descriptionController.text.trim());
                }
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(localizations.saveRecord)),
                );
              },
              child: Text(localizations.save),
            ),
          ],
        );
      },
    );
  }

  // 显示计时记录对话框
  void _showTimerRecordsDialog(BuildContext context, AppState appState, AppLocalizations localizations) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          insetPadding: const EdgeInsets.all(16),
          child: SizedBox(
            width: double.maxFinite,
            height: MediaQuery.of(context).size.height * 0.8,
            child: Column(
              children: [
                AppBar(
                  title: Text(localizations.timerRecords),
                  automaticallyImplyLeading: false,
                  actions: [
                    if (appState.timerRecords.isNotEmpty)
                      IconButton(
                        icon: const Icon(Icons.delete_sweep),
                        onPressed: () {
                          _showClearAllRecordsDialog(context, appState, localizations);
                        },
                      ),
                    IconButton(
                      icon: const Icon(Icons.close),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
                Expanded(
                  child: appState.timerRecords.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.timer_off,
                                size: 64,
                                color: Colors.grey.shade400,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                localizations.noRecords,
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                      color: Colors.grey.shade600,
                                    ),
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: appState.timerRecords.length,
                          itemBuilder: (context, index) {
                            final record = appState.timerRecords[appState.timerRecords.length - 1 - index];
                            return Card(
                              margin: const EdgeInsets.only(bottom: 8),
                              child: ListTile(
                                leading: CircleAvatar(
                                  backgroundColor: Colors.blue.shade100,
                                  child: Icon(
                                    Icons.timer,
                                    color: Colors.blue.shade700,
                                  ),
                                ),
                                title: Text(
                                  record.description.isEmpty 
                                      ? '${localizations.duration}: ${record.formattedDuration}'
                                      : record.description,
                                  style: const TextStyle(fontWeight: FontWeight.bold),
                                ),
                                subtitle: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('${localizations.duration}: ${record.formattedDuration}'),
                                    Text('${record.formattedDate} ${record.formattedStartTime} - ${record.formattedEndTime}'),
                                  ],
                                ),
                                trailing: IconButton(
                                  icon: const Icon(Icons.delete, color: Colors.red),
                                  onPressed: () {
                                    _showDeleteRecordDialog(context, appState, localizations, appState.timerRecords.length - 1 - index);
                                  },
                                ),
                                onTap: () {
                                  _showEditDescriptionDialog(context, appState, localizations, appState.timerRecords.length - 1 - index);
                                },
                              ),
                            );
                          },
                        ),
                ),
                if (appState.timerRecords.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      border: Border(top: BorderSide(color: Colors.grey.shade300)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${localizations.records}: ${appState.timerRecords.length}',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          '${localizations.totalTime}: ${_formatDuration(appState.totalTimerDuration)}',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Colors.blue.shade700,
                              ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  // 显示删除记录对话框
  void _showDeleteRecordDialog(BuildContext context, AppState appState, AppLocalizations localizations, int index) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(localizations.deleteRecord),
          content: Text(localizations.deleteRecordConfirm),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(localizations.cancel),
            ),
            ElevatedButton(
              onPressed: () {
                appState.deleteTimerRecord(index);
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(localizations.recordDeleted)),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: Text(localizations.delete),
            ),
          ],
        );
      },
    );
  }

  // 显示清空所有记录对话框
  void _showClearAllRecordsDialog(BuildContext context, AppState appState, AppLocalizations localizations) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(localizations.clearAllRecords),
          content: Text(localizations.clearAllRecordsConfirm),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(localizations.cancel),
            ),
            ElevatedButton(
              onPressed: () {
                appState.clearAllTimerRecords();
                Navigator.of(context).pop();
                Navigator.of(context).pop(); // 关闭记录对话框
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(localizations.allRecordsCleared)),
                );
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: Text(localizations.clearAll),
            ),
          ],
        );
      },
    );
  }

  // 显示编辑描述对话框
  void _showEditDescriptionDialog(BuildContext context, AppState appState, AppLocalizations localizations, int index) {
    final TextEditingController controller = TextEditingController(
      text: appState.timerRecords[index].description,
    );
    
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(localizations.addDescription),
          content: TextField(
            controller: controller,
            decoration: InputDecoration(
              labelText: localizations.description,
              hintText: localizations.descriptionPlaceholder,
              border: const OutlineInputBorder(),
            ),
            maxLines: 2,
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(localizations.cancel),
            ),
            ElevatedButton(
              onPressed: () {
                appState.updateTimerRecordDescription(index, controller.text.trim());
                Navigator.of(context).pop();
              },
              child: Text(localizations.save),
            ),
          ],
        );
      },
    );
  }
}
// 收藏页面 - 增强版
class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    var appState = context.watch<AppState>();
    var localizations = AppLocalizations.of(context)!;

    if (appState.favoriteWords.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: Text(localizations.favoritesList),
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.favorite_border, size: 64, color: Colors.grey),
              const SizedBox(height: 16),
              Text(
                localizations.noFavorites,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('${localizations.favoritesList} (${appState.favoriteWords.length})'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              switch (value) {
                case 'clear_all':
                  _showClearAllDialog(context, appState);
                  break;
                case 'export':
                  _exportFavorites(context, appState);
                  break;
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'export',
                child: Row(
                  children: [
                    const Icon(Icons.download),
                    const SizedBox(width: 8),
                    Text(localizations.exportList),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'clear_all',
                child: Row(
                  children: [
                    const Icon(Icons.clear_all),
                    const SizedBox(width: 8),
                    Text(localizations.clearAll),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          // 搜索框
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: localizations.searchFavorites,
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Theme.of(context).colorScheme.surface,
              ),
              onChanged: (value) {
                // 这里可以添加搜索功能
              },
            ),
          ),
          
          // 收藏列表
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: appState.favoriteWords.length,
              itemBuilder: (context, index) {
                var word = appState.favoriteWords[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 4),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: appState.accentColor.withOpacity(0.2),
                      child: Text(
                        word.asLowerCase[0].toUpperCase(),
                        style: TextStyle(
                          color: appState.accentColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    title: Text(
                      word.asLowerCase,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(word.asPascalCase),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.copy),
                          onPressed: () => _copyWord(context, word),
                          tooltip: localizations.copy,
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () => _showDeleteDialog(context, appState, word),
                          tooltip: localizations.delete,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          
          // 底部统计
          Card(
            margin: const EdgeInsets.all(16),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.favorite, color: Colors.red),
                      const SizedBox(height: 4),
                      Text(
                        appState.favoriteWords.length.toString(),
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: Colors.red,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      Text(localizations.favoriteVocabulary),
                    ],
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.refresh, color: appState.accentColor),
                      const SizedBox(height: 4),
                      Text(
                        appState.totalWordsGenerated.toString(),
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: appState.accentColor,
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      Text(localizations.generatedTotal),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _copyWord(BuildContext context, WordPair word) {
    final localizations = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(localizations.wordCopied(word.asLowerCase)),
        action: SnackBarAction(
          label: localizations.close,
          onPressed: () {},
        ),
      ),
    );
  }

  void _showDeleteDialog(BuildContext context, AppState appState, WordPair word) {
    final localizations = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(localizations.deleteFavorite),
        content: Text(localizations.deleteFavoriteConfirm(word.asLowerCase)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(localizations.cancel),
          ),
          FilledButton(
            onPressed: () {
              appState.removeFavorite(word);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(localizations.wordCopied(word.asLowerCase)),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            child: Text(localizations.delete),
          ),
        ],
      ),
    );
  }

  void _showClearAllDialog(BuildContext context, AppState appState) {
    final localizations = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(localizations.clearAll),
        content: Text(localizations.clearAllConfirm(appState.favoriteWords.length)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(localizations.cancel),
          ),
          FilledButton(
            onPressed: () {
              appState.favoriteWords.clear();
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(localizations.favoritesCleared),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            child: Text(localizations.clearAll),
          ),
        ],
      ),
    );
  }

  void _exportFavorites(BuildContext context, AppState appState) {
    final localizations = AppLocalizations.of(context)!;
    final wordList = appState.favoriteWords.map((w) => w.asLowerCase).join(', ');
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(localizations.exportList),
        content: SingleChildScrollView(
          child: Text(wordList),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(localizations.close),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(localizations.dataCopied),
                ),
              );
            },
            child: Text(localizations.copy),
          ),
        ],
      ),
    );
  }
}

// 计数器页面 - 增强版
class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    var appState = context.watch<AppState>();
    var localizations = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.smartCounter),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          IconButton(
            icon: const Icon(Icons.analytics),
            onPressed: () => _showStatsDialog(context, appState),
            tooltip: localizations.counterStats,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 今日目标卡片
            Card(
              color: appState.todayClicks >= appState.dailyGoal 
                  ? Colors.green.withOpacity(0.1)
                  : appState.accentColor.withOpacity(0.1),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(
                          appState.todayClicks >= appState.dailyGoal 
                              ? Icons.check_circle 
                              : Icons.track_changes,
                          color: appState.todayClicks >= appState.dailyGoal 
                              ? Colors.green 
                              : appState.accentColor,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '${localizations.dailyGoal}: ${appState.todayClicks}/${appState.dailyGoal}',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const Spacer(),
                        if (appState.todayClicks >= appState.dailyGoal)
                          Text(localizations.goalAchieved, style: const TextStyle(color: Colors.green)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    LinearProgressIndicator(
                      value: (appState.todayClicks / appState.dailyGoal).clamp(0.0, 1.0),
                      backgroundColor: Colors.grey.withOpacity(0.3),
                      valueColor: AlwaysStoppedAnimation<Color>(
                        appState.todayClicks >= appState.dailyGoal 
                            ? Colors.green 
                            : appState.accentColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // 主计数器卡片
            Card(
              elevation: 12,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(32),
                child: Column(
                  children: [
                    Text(
                      localizations.totalClickCount,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      '${appState.counter}',
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                            color: appState.accentColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 72,
                          ),
                    ),
                    const SizedBox(height: 24),
                    
                    // 操作按钮
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        FloatingActionButton.large(
                          onPressed: () => appState.incrementCounter(),
                          tooltip: localizations.increase,
                          backgroundColor: appState.accentColor,
                          child: const Icon(Icons.add, size: 32),
                        ),
                        const SizedBox(width: 20),
                        FloatingActionButton(
                          onPressed: () {
                            if (appState.counter > 0) {
                              appState.counter--;
                            }
                          },
                          tooltip: localizations.decrease,
                          child: const Icon(Icons.remove),
                        ),
                        const SizedBox(width: 20),
                        FloatingActionButton(
                          onPressed: () => _showResetDialog(context, appState),
                          tooltip: localizations.reset,
                          child: const Icon(Icons.refresh),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // 统计信息
            Row(
              children: [
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          const Icon(Icons.today, color: Colors.blue, size: 28),
                          const SizedBox(height: 8),
                          Text(
                            '${appState.todayClicks}',
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  color: Colors.blue,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          Text(localizations.clicksToday),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          const Icon(Icons.calendar_today, color: Colors.green, size: 28),
                          const SizedBox(height: 8),
                          Text(
                            '${appState.appUsageDays}',
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  color: Colors.green,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          Text(localizations.usageDays),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 16),
            
            // 设置每日目标
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      localizations.dailyGoalSettings,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: Slider(
                            value: appState.dailyGoal.toDouble(),
                            min: 5,
                            max: 100,
                            divisions: 19,
                            label: appState.dailyGoal.toString(),
                            onChanged: (value) {
                              appState.updateDailyGoal(value.round());
                            },
                          ),
                        ),
                        const SizedBox(width: 16),
                        Text(
                          '${appState.dailyGoal}',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: appState.accentColor,
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showStatsDialog(BuildContext context, AppState appState) {
    final localizations = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(localizations.counterStats),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildStatRow(localizations.totalClicks, appState.counter.toString()),
            _buildStatRow(localizations.todaysClicks, appState.todayClicks.toString()),
            _buildStatRow(localizations.dailyGoal, appState.dailyGoal.toString()),
            _buildStatRow(localizations.usageDays, appState.appUsageDays.toString()),
            _buildStatRow(localizations.average, (appState.counter / appState.appUsageDays).toStringAsFixed(1)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(localizations.close),
          ),
        ],
      ),
    );
  }

  Widget _buildStatRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  void _showResetDialog(BuildContext context, AppState appState) {
    final localizations = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(localizations.resetCounter),
        content: Text(localizations.resetCounterConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(localizations.cancel),
          ),
          FilledButton(
            onPressed: () {
              appState.counter = 0;
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(localizations.counterReset)),
              );
            },
            child: Text(localizations.reset),
          ),
        ],
      ),
    );
  }
}

// 设置页面 - 功能完整版
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    var appState = context.watch<AppState>();
    var localizations = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.settings),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 用户信息卡片
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundColor: appState.accentColor.withOpacity(0.2),
                    child: Text(
                      appState.userName[0].toUpperCase(),
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: appState.accentColor,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    appState.userName,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  Text(
                    appState.userEmail,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey,
                        ),
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    onPressed: () => _showEditProfileDialog(context, appState),
                    icon: const Icon(Icons.edit),
                    label: Text(localizations.editProfile),
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 16),
          
          // 外观设置
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(
                    appState.isDarkMode ? Icons.dark_mode : Icons.light_mode,
                  ),
                  title: Text(localizations.darkMode),
                  trailing: Switch(
                    value: appState.isDarkMode,
                    onChanged: (value) => appState.toggleTheme(),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.format_size),
                  title: Text(localizations.fontSize),
                  subtitle: Text('${appState.fontSize.round()}px'),
                  trailing: SizedBox(
                    width: 150,
                    child: Slider(
                      value: appState.fontSize,
                      min: 12,
                      max: 24,
                      divisions: 12,
                      onChanged: (value) => appState.updateFontSize(value),
                    ),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.palette, color: appState.accentColor),
                  title: Text(localizations.themeColor),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () => _showColorPicker(context, appState),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.language),
                  title: Text(localizations.language),
                  subtitle: Text(appState.currentLocale.languageCode == 'zh' ? localizations.chinese : 'English'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () => _showLanguagePicker(context, appState),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // 应用设置
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.notifications),
                  title: Text(localizations.pushNotifications),
                  trailing: Switch(
                    value: appState.notifications,
                    onChanged: (value) => appState.toggleNotifications(),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.track_changes),
                  title: Text(localizations.dailyGoal),
                  subtitle: Text('${appState.dailyGoal} ${localizations.clicksGoal}'),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () => _showDailyGoalDialog(context, appState),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.refresh),
                  title: Text(localizations.resetDailyProgress),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () => _showResetDailyDialog(context, appState),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // 数据管理
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.download),
                  title: Text(localizations.exportData),
                  subtitle: Text(localizations.exportAllData),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () => _exportData(context, appState),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.delete_forever, color: Colors.red),
                  title: Text(localizations.clearAllData),
                  subtitle: Text(localizations.irreversibleAction),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () => _showClearDataDialog(context, appState),
                ),
              ],
            ),
          ),
          
          const SizedBox(height: 16),
          
          // 关于应用
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.info),
                  title: Text(localizations.versionInfo),
                  subtitle: Text(localizations.version),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.code),
                  title: Text(localizations.framework),
                  subtitle: Text(localizations.frameworkInfo),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.help),
                  title: Text(localizations.help),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () => _showHelpDialog(context),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.star),
                  title: Text(localizations.giveRating),
                  trailing: const Icon(Icons.arrow_forward_ios),
                  onTap: () => _showRatingDialog(context),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showEditProfileDialog(BuildContext context, AppState appState) {
    final localizations = AppLocalizations.of(context)!;
    final nameController = TextEditingController(text: appState.userName);
    final emailController = TextEditingController(text: appState.userEmail);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(localizations.editProfile),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: localizations.name,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: localizations.email,
                border: const OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(localizations.cancel),
          ),
          FilledButton(
            onPressed: () {
              appState.updateUserInfo(nameController.text, emailController.text);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(localizations.profileUpdated)),
              );
            },
            child: Text(localizations.save),
          ),
        ],
      ),
    );
  }

  void _showColorPicker(BuildContext context, AppState appState) {
    final localizations = AppLocalizations.of(context)!;
    final colors = [
      Colors.blue, Colors.red, Colors.green, Colors.orange,
      Colors.purple, Colors.teal, Colors.indigo, Colors.pink,
    ];

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(localizations.selectThemeColor),
        content: Wrap(
          spacing: 8,
          children: colors.map((color) => GestureDetector(
            onTap: () {
              appState.updateAccentColor(color);
              Navigator.pop(context);
            },
            child: Container(
              width: 40,
              height: 40,
              margin: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
                border: appState.accentColor == color
                    ? Border.all(color: Colors.white, width: 3)
                    : null,
              ),
              child: appState.accentColor == color
                  ? const Icon(Icons.check, color: Colors.white)
                  : null,
            ),
          )).toList(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(localizations.close),
          ),
        ],
      ),
    );
  }

  void _showLanguagePicker(BuildContext context, AppState appState) {
    final localizations = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(localizations.selectLanguage),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Text('🇨🇳'),
              title: Text(localizations.chinese),
              trailing: appState.currentLocale.languageCode == 'zh'
                  ? const Icon(Icons.check, color: Colors.green)
                  : null,
              onTap: () {
                appState.changeLanguage(const Locale('zh'));
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Text('🇺🇸'),
              title: const Text('English'),
              trailing: appState.currentLocale.languageCode == 'en'
                  ? const Icon(Icons.check, color: Colors.green)
                  : null,
              onTap: () {
                appState.changeLanguage(const Locale('en'));
                Navigator.pop(context);
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(localizations.close),
          ),
        ],
      ),
    );
  }

  void _showDailyGoalDialog(BuildContext context, AppState appState) {
    final localizations = AppLocalizations.of(context)!;
    int tempGoal = appState.dailyGoal;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: Text(localizations.setDailyGoal),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(localizations.goalClicks(tempGoal)),
              Slider(
                value: tempGoal.toDouble(),
                min: 5,
                max: 100,
                divisions: 19,
                onChanged: (value) {
                  setState(() {
                    tempGoal = value.round();
                  });
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(localizations.cancel),
            ),
            FilledButton(
              onPressed: () {
                appState.updateDailyGoal(tempGoal);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(localizations.dailyGoalSet(tempGoal))),
                );
              },
              child: Text(localizations.save),
            ),
          ],
        ),
      ),
    );
  }

  void _showResetDailyDialog(BuildContext context, AppState appState) {
    final localizations = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(localizations.resetDailyProgressTitle),
        content: Text(localizations.resetDailyProgressConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(localizations.cancel),
          ),
          FilledButton(
            onPressed: () {
              appState.resetDailyProgress();
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(localizations.dailyProgressReset)),
              );
            },
            child: Text(localizations.reset),
          ),
        ],
      ),
    );
  }

  void _exportData(BuildContext context, AppState appState) {
    final localizations = AppLocalizations.of(context)!;
    final data = {
      localizations.name: appState.userName,
      localizations.email: appState.userEmail,
      localizations.totalClicks: appState.counter,
      localizations.todaysClicks: appState.todayClicks,
      localizations.favoriteWords: appState.favoriteWords.length,
      localizations.wordsGenerated: appState.totalWordsGenerated,
      localizations.todoItems: appState.todoList.length,
      localizations.completedItems: appState.completedTodos.length,
    };

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(localizations.exportData),
        content: SingleChildScrollView(
          child: Text(data.entries.map((e) => '${e.key}: ${e.value}').join('\n')),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(localizations.close),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(localizations.dataCopied)),
              );
            },
            child: Text(localizations.copy),
          ),
        ],
      ),
    );
  }

  void _showClearDataDialog(BuildContext context, AppState appState) {
    final localizations = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(localizations.clearAllData),
        content: Text(localizations.clearDataConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(localizations.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              // 重置所有数据
              appState.favoriteWords.clear();
              appState.todoList.clear();
              appState.completedTodos.clear();
              appState.counter = 0;
              appState.todayClicks = 0;
              appState.totalWordsGenerated = 0;
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(localizations.allDataCleared)),
              );
            },
            child: Text(localizations.confirmClear),
          ),
        ],
      ),
    );
  }

  void _showHelpDialog(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(localizations.help),
        content: SingleChildScrollView(
          child: Text(localizations.helpContent),
        ),
        actions: [
          FilledButton(
            onPressed: () => Navigator.pop(context),
            child: Text(localizations.close),
          ),
        ],
      ),
    );
  }

  void _showRatingDialog(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(localizations.rateApp),
        content: Text(localizations.ratingMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(localizations.rateLater),
          ),
          FilledButton.icon(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(localizations.thankYou),
                  duration: const Duration(seconds: 3),
                ),
              );
            },
            icon: const Icon(Icons.star),
            label: Text(localizations.giveRating),
          ),
        ],
      ),
    );
  }
}

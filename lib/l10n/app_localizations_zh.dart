// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'Flutter 学习演示';

  @override
  String get home => '首页';

  @override
  String get favorites => '收藏';

  @override
  String get counter => '计数器';

  @override
  String get todo => '待办';

  @override
  String get stats => '统计';

  @override
  String get settings => '设置';

  @override
  String get wordGenerator => '智能单词生成器';

  @override
  String get randomWord => '随机单词';

  @override
  String get next => '下一个';

  @override
  String get favorite => '收藏';

  @override
  String get favorited => '已收藏';

  @override
  String get share => '分享';

  @override
  String get copy => '复制';

  @override
  String get delete => '删除';

  @override
  String get cancel => '取消';

  @override
  String get confirm => '确认';

  @override
  String get save => '保存';

  @override
  String get close => '关闭';

  @override
  String get export => '导出';

  @override
  String get help => '帮助';

  @override
  String get about => '关于';

  @override
  String get motivationalQuote => '今日励志 💪';

  @override
  String get todayMotivation => '今天也要加油哦！💪';

  @override
  String get recentFavorites => '最近收藏';

  @override
  String get favoritesList => '收藏列表';

  @override
  String get noFavorites => '还没有收藏任何单词\n去首页生成一些单词并收藏吧！';

  @override
  String get searchFavorites => '搜索收藏的单词...';

  @override
  String get clearAll => '清空列表';

  @override
  String get exportList => '导出列表';

  @override
  String get deleteFavorite => '删除收藏';

  @override
  String deleteFavoriteConfirm(Object word) {
    return '确定要删除 \"$word\" 吗？';
  }

  @override
  String clearAllConfirm(Object count) {
    return '确定要清空所有 $count 个收藏的单词吗？此操作不可撤销。';
  }

  @override
  String get favoritesCleared => '收藏列表已清空';

  @override
  String wordCopied(Object word) {
    return '已复制 \"$word\" 到剪贴板';
  }

  @override
  String get smartCounter => '智能计数器';

  @override
  String get totalClicks => '总点击次数';

  @override
  String get todaysClicks => '今日点击';

  @override
  String get dailyGoal => '每日目标';

  @override
  String get goalAchieved => '🎉 已达成！';

  @override
  String get usageDays => '使用天数';

  @override
  String get average => '平均值';

  @override
  String get counterStats => '计数器统计';

  @override
  String get resetCounter => '重置计数器';

  @override
  String get resetCounterConfirm => '确定要将计数器重置为0吗？';

  @override
  String get counterReset => '计数器已重置';

  @override
  String get todoList => '待办事项';

  @override
  String get addTodo => '添加待办';

  @override
  String get todoPlaceholder => '输入待办事项...';

  @override
  String get add => '添加';

  @override
  String get noTodos => '还没有待办事项\n点击右下角按钮添加一个吧！';

  @override
  String get pending => '待完成';

  @override
  String get completed => '已完成';

  @override
  String get total => '总计';

  @override
  String get clearCompleted => '清除已完成';

  @override
  String get deleteTodo => '删除待办事项';

  @override
  String deleteTodoConfirm(Object todo) {
    return '确定要删除 \"$todo\" 吗？';
  }

  @override
  String clearCompletedConfirm(Object count) {
    return '确定要清除所有 $count 个已完成的待办事项吗？';
  }

  @override
  String get completedTodosCleared => '已完成的待办事项已清除';

  @override
  String get statisticsAnalysis => '统计分析';

  @override
  String get todayProgress => '今日进度';

  @override
  String get studyTimer => '学习计时器';

  @override
  String get start => '开始';

  @override
  String get pause => '暂停';

  @override
  String get reset => '重置';

  @override
  String get appStatistics => '应用统计';

  @override
  String get favoriteWords => '收藏单词';

  @override
  String get clicksTotal => '点击总数';

  @override
  String get clicksToday => '今日点击';

  @override
  String get wordsGenerated => '生成单词';

  @override
  String get todoItems => '待办事项';

  @override
  String get completedItems => '已完成';

  @override
  String get darkMode => '深色模式';

  @override
  String get fontSize => '字体大小';

  @override
  String get themeColor => '主题色彩';

  @override
  String get notifications => '推送通知';

  @override
  String get editProfile => '编辑资料';

  @override
  String get name => '姓名';

  @override
  String get email => '邮箱';

  @override
  String get profileUpdated => '资料更新成功';

  @override
  String get selectThemeColor => '选择主题色彩';

  @override
  String get setDailyGoal => '设置每日目标';

  @override
  String get goal => '目标';

  @override
  String get clicks => '次点击';

  @override
  String dailyGoalSet(Object goal) {
    return '每日目标已设置为 $goal 次';
  }

  @override
  String get resetDailyProgress => '重置今日进度';

  @override
  String get resetDailyConfirm => '确定要重置今日的点击进度吗？';

  @override
  String get dailyProgressReset => '今日进度已重置';

  @override
  String get exportData => '导出数据';

  @override
  String get dataCopied => '数据已复制到剪贴板';

  @override
  String get clearAllData => '清除所有数据';

  @override
  String get clearDataConfirm => '确定要清除所有应用数据吗？此操作不可撤销！';

  @override
  String get confirmClear => '确认清除';

  @override
  String get allDataCleared => '所有数据已清除';

  @override
  String get versionInfo => '版本信息';

  @override
  String get version => 'v1.0.0 - Flutter 演示';

  @override
  String get framework => '开发框架';

  @override
  String get frameworkInfo => 'Flutter 3.x + Material Design 3';

  @override
  String get giveRating => '给个好评';

  @override
  String get rateApp => '给好评 ⭐';

  @override
  String get ratingMessage =>
      '感谢使用我们的Flutter演示应用！\n\n这个应用展示了Flutter开发的核心功能：\n• 状态管理 (Provider)\n• 导航系统\n• Material Design 3\n• 响应式布局\n• 用户交互\n\n如果您觉得这个应用对学习Flutter有帮助，请给我们一个好评！';

  @override
  String get rateLater => '稍后再说';

  @override
  String get thankYou => '感谢您的支持！⭐⭐⭐⭐⭐';

  @override
  String get helpContent =>
      '🏠 首页 - 随机单词生成器\n• 点击\"下一个\"生成新单词\n• 点击\"收藏\"保存喜欢的单词\n• 查看励志语句保持学习动力\n\n❤️ 收藏 - 管理收藏的单词\n• 查看所有收藏的单词\n• 复制单词到剪贴板\n• 批量管理收藏列表\n\n🔢 计数器 - 点击计数功能\n• 记录总点击次数\n• 设置每日目标\n• 查看使用统计\n\n✅ 待办 - 任务管理\n• 添加和管理待办事项\n• 标记完成状态\n• 查看完成统计\n\n📊 统计 - 数据分析\n• 查看应用使用数据\n• 学习时间计时器\n• 每日目标进度\n\n⚙️ 设置 - 个性化配置\n• 切换深色/浅色主题\n• 调整字体大小\n• 选择主题色彩\n• 管理用户资料';

  @override
  String get language => '语言';

  @override
  String get languageSelection => '语言选择';

  @override
  String get increase => 'Increase';

  @override
  String get decrease => 'Decrease';

  @override
  String get totalClickCount => '总点击次数';

  @override
  String get chinese => '中文';

  @override
  String get english => 'English';

  @override
  String get languageChanged => '语言切换成功';

  @override
  String get statsDataRefreshed => '统计数据已刷新';

  @override
  String get favoriteVocabulary => '收藏词汇';

  @override
  String get generatedWords => 'Generated Words';

  @override
  String get generatedTotal => '生成总数';

  @override
  String get pushNotifications => '推送通知';

  @override
  String get clicksGoal => '次点击';

  @override
  String get exportAllData => '导出所有应用数据';

  @override
  String get irreversibleAction => '不可撤销操作';

  @override
  String get selectLanguage => '选择语言';

  @override
  String goalClicks(int count) {
    return '目标: $count 次点击';
  }

  @override
  String get resetDailyProgressTitle => '重置今日进度';

  @override
  String get resetDailyProgressConfirm => '确定要重置今日的点击进度吗？';

  @override
  String get defaultUsername => 'Flutter 学习者';

  @override
  String get motivationalQuote1 => '今天也要加油哦！💪';

  @override
  String get motivationalQuote2 => '学习让生活更美好 ✨';

  @override
  String get motivationalQuote3 => '每一次点击都是进步 🚀';

  @override
  String get motivationalQuote4 => '保持好奇心，持续学习 📚';

  @override
  String get motivationalQuote5 => '代码改变世界 🌍';

  @override
  String get motivationalQuote6 => 'Flutter 让开发更简单 💙';

  @override
  String get dailyGoalSettings => '每日目标设置';

  @override
  String pageNotImplemented(int index) {
    return '没有为索引 $index 实现页面';
  }

  @override
  String pendingWithCount(int count) {
    return '待完成 ($count)';
  }

  @override
  String completedWithCount(int count) {
    return '已完成 ($count)';
  }

  @override
  String todayClicksProgress(int current, int goal) {
    return '今日点击: $current/$goal';
  }

  @override
  String get records => '记录';

  @override
  String get totalTime => '总时长';

  @override
  String get timerRecords => '计时记录';

  @override
  String get noRecords => '暂无记录';

  @override
  String get addDescription => '添加描述';

  @override
  String get description => '描述';

  @override
  String get descriptionPlaceholder => '输入计时描述...';

  @override
  String get startTime => '开始时间';

  @override
  String get endTime => '结束时间';

  @override
  String get duration => '持续时间';

  @override
  String get deleteRecord => '删除记录';

  @override
  String get deleteRecordConfirm => '确定要删除这条记录吗？';

  @override
  String get recordDeleted => '记录已删除';

  @override
  String get clearAllRecords => '清空所有记录';

  @override
  String get clearAllRecordsConfirm => '确定要清空所有计时记录吗？此操作不可撤销。';

  @override
  String get allRecordsCleared => '所有记录已清空';

  @override
  String get saveRecord => '保存记录';

  @override
  String get stopTimer => '停止计时';
}

// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Flutter Learning Demo';

  @override
  String get home => 'Home';

  @override
  String get favorites => 'Favorites';

  @override
  String get counter => 'Counter';

  @override
  String get todo => 'Todo';

  @override
  String get stats => 'Stats';

  @override
  String get settings => 'Settings';

  @override
  String get wordGenerator => 'Smart Word Generator';

  @override
  String get randomWord => 'Random Word';

  @override
  String get next => 'Next';

  @override
  String get favorite => 'Favorite';

  @override
  String get favorited => 'Favorited';

  @override
  String get share => 'Share';

  @override
  String get copy => 'Copy';

  @override
  String get delete => 'Delete';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get save => 'Save';

  @override
  String get close => 'Close';

  @override
  String get export => 'Export';

  @override
  String get help => 'Help';

  @override
  String get about => 'About';

  @override
  String get motivationalQuote => 'Daily Motivation 💪';

  @override
  String get todayMotivation => 'Keep going today! 💪';

  @override
  String get recentFavorites => 'Recent Favorites';

  @override
  String get favoritesList => 'Favorites List';

  @override
  String get noFavorites =>
      'No favorites yet\nGo generate some words and favorite them!';

  @override
  String get searchFavorites => 'Search favorites...';

  @override
  String get clearAll => 'Clear All';

  @override
  String get exportList => 'Export List';

  @override
  String get deleteFavorite => 'Delete Favorite';

  @override
  String deleteFavoriteConfirm(Object word) {
    return 'Are you sure you want to delete \"$word\"?';
  }

  @override
  String clearAllConfirm(Object count) {
    return 'Are you sure you want to clear all $count favorites? This action cannot be undone.';
  }

  @override
  String get favoritesCleared => 'Favorites cleared';

  @override
  String wordCopied(Object word) {
    return 'Copied \"$word\" to clipboard';
  }

  @override
  String get smartCounter => 'Smart Counter';

  @override
  String get totalClicks => 'Total Clicks';

  @override
  String get todaysClicks => 'Today\'s Clicks';

  @override
  String get dailyGoal => 'Daily Goal';

  @override
  String get goalAchieved => '🎉 Achieved!';

  @override
  String get usageDays => 'Usage Days';

  @override
  String get average => 'Average';

  @override
  String get counterStats => 'Counter Statistics';

  @override
  String get resetCounter => 'Reset Counter';

  @override
  String get resetCounterConfirm =>
      'Are you sure you want to reset the counter to 0?';

  @override
  String get counterReset => 'Counter reset';

  @override
  String get todoList => 'Todo List';

  @override
  String get addTodo => 'Add Todo';

  @override
  String get todoPlaceholder => 'Enter todo item...';

  @override
  String get add => 'Add';

  @override
  String get noTodos => 'No todos yet\nTap the + button to add one!';

  @override
  String get pending => 'Pending';

  @override
  String get completed => 'Completed';

  @override
  String get total => 'Total';

  @override
  String get clearCompleted => 'Clear Completed';

  @override
  String get deleteTodo => 'Delete Todo';

  @override
  String deleteTodoConfirm(Object todo) {
    return 'Are you sure you want to delete \"$todo\"?';
  }

  @override
  String clearCompletedConfirm(Object count) {
    return 'Are you sure you want to clear all $count completed todos?';
  }

  @override
  String get completedTodosCleared => 'Completed todos cleared';

  @override
  String get statisticsAnalysis => 'Statistics Analysis';

  @override
  String get todayProgress => 'Today\'s Progress';

  @override
  String get studyTimer => 'Study Timer';

  @override
  String get start => 'Start';

  @override
  String get pause => 'Pause';

  @override
  String get reset => 'Reset';

  @override
  String get appStatistics => 'App Statistics';

  @override
  String get favoriteWords => 'Favorite Words';

  @override
  String get clicksTotal => 'Total Clicks';

  @override
  String get clicksToday => 'Today\'s Clicks';

  @override
  String get wordsGenerated => 'Words Generated';

  @override
  String get todoItems => 'Todo Items';

  @override
  String get completedItems => 'Completed';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get fontSize => 'Font Size';

  @override
  String get themeColor => 'Theme Color';

  @override
  String get notifications => 'Push Notifications';

  @override
  String get editProfile => 'Edit Profile';

  @override
  String get name => 'Name';

  @override
  String get email => 'Email';

  @override
  String get profileUpdated => 'Profile updated successfully';

  @override
  String get selectThemeColor => 'Select Theme Color';

  @override
  String get setDailyGoal => 'Set Daily Goal';

  @override
  String get goal => 'Goal';

  @override
  String get clicks => 'clicks';

  @override
  String dailyGoalSet(Object goal) {
    return 'Daily goal set to $goal clicks';
  }

  @override
  String get resetDailyProgress => 'Reset Daily Progress';

  @override
  String get resetDailyConfirm =>
      'Are you sure you want to reset today\'s click progress?';

  @override
  String get dailyProgressReset => 'Daily progress reset';

  @override
  String get exportData => 'Export Data';

  @override
  String get dataCopied => 'Data copied to clipboard';

  @override
  String get clearAllData => 'Clear All Data';

  @override
  String get clearDataConfirm =>
      'Are you sure you want to clear all app data? This action cannot be undone!';

  @override
  String get confirmClear => 'Confirm Clear';

  @override
  String get allDataCleared => 'All data cleared';

  @override
  String get versionInfo => 'Version Info';

  @override
  String get version => 'v1.0.0 - Flutter Demo';

  @override
  String get framework => 'Development Framework';

  @override
  String get frameworkInfo => 'Flutter 3.x + Material Design 3';

  @override
  String get giveRating => 'Give Rating';

  @override
  String get rateApp => 'Rate App ⭐';

  @override
  String get ratingMessage =>
      'Thank you for using our Flutter Demo app!\n\nThis app demonstrates core Flutter features:\n• State Management (Provider)\n• Navigation System\n• Material Design 3\n• Responsive Layout\n• User Interaction\n\nIf you find this app helpful for learning Flutter, please give us a rating!';

  @override
  String get rateLater => 'Rate Later';

  @override
  String get thankYou => 'Thank you for your support! ⭐⭐⭐⭐⭐';

  @override
  String get helpContent =>
      '🏠 Home - Random Word Generator\n• Tap \"Next\" to generate new words\n• Tap \"Favorite\" to save words\n• View motivational quotes\n\n❤️ Favorites - Word Management\n• View all favorite words\n• Copy words to clipboard\n• Batch manage favorites\n\n🔢 Counter - Click Counter\n• Track total clicks\n• Set daily goals\n• View usage stats\n\n✅ Todo - Task Management\n• Add and manage todos\n• Mark completion status\n• View completion stats\n\n📊 Stats - Data Analysis\n• View app usage data\n• Study timer\n• Daily goal progress\n\n⚙️ Settings - Personalization\n• Switch dark/light theme\n• Adjust font size\n• Select theme colors\n• Manage user profile';

  @override
  String get language => 'Language';

  @override
  String get languageSelection => 'Language Selection';

  @override
  String get increase => 'Increase';

  @override
  String get decrease => 'Decrease';

  @override
  String get totalClickCount => 'Total Click Count';

  @override
  String get chinese => 'Chinese';

  @override
  String get english => 'English';

  @override
  String get languageChanged => 'Language changed successfully';

  @override
  String get statsDataRefreshed => 'Statistics data refreshed';

  @override
  String get favoriteVocabulary => 'Favorite Vocabulary';

  @override
  String get generatedWords => 'Generated Words';

  @override
  String get generatedTotal => 'Generated Total';

  @override
  String get pushNotifications => 'Push Notifications';

  @override
  String get clicksGoal => 'clicks';

  @override
  String get exportAllData => 'Export all app data';

  @override
  String get irreversibleAction => 'Irreversible action';

  @override
  String get selectLanguage => 'Select Language';

  @override
  String goalClicks(int count) {
    return 'Goal: $count clicks';
  }

  @override
  String get resetDailyProgressTitle => 'Reset Daily Progress';

  @override
  String get resetDailyProgressConfirm =>
      'Are you sure you want to reset today\'s click progress?';

  @override
  String get defaultUsername => 'Flutter Learner';

  @override
  String get motivationalQuote1 => 'Keep going today! 💪';

  @override
  String get motivationalQuote2 => 'Learning makes life better ✨';

  @override
  String get motivationalQuote3 => 'Every click is progress 🚀';

  @override
  String get motivationalQuote4 => 'Stay curious, keep learning 📚';

  @override
  String get motivationalQuote5 => 'Code changes the world 🌍';

  @override
  String get motivationalQuote6 => 'Flutter makes development easier 💙';

  @override
  String get dailyGoalSettings => 'Daily Goal Settings';

  @override
  String pageNotImplemented(int index) {
    return 'No page implemented for index $index';
  }

  @override
  String pendingWithCount(int count) {
    return 'Pending ($count)';
  }

  @override
  String completedWithCount(int count) {
    return 'Completed ($count)';
  }

  @override
  String todayClicksProgress(int current, int goal) {
    return 'Today\'s clicks: $current/$goal';
  }

  @override
  String get records => 'Records';

  @override
  String get totalTime => 'Total Time';

  @override
  String get timerRecords => 'Timer Records';

  @override
  String get noRecords => 'No records yet';

  @override
  String get addDescription => 'Add Description';

  @override
  String get description => 'Description';

  @override
  String get descriptionPlaceholder => 'Enter timer description...';

  @override
  String get startTime => 'Start Time';

  @override
  String get endTime => 'End Time';

  @override
  String get duration => 'Duration';

  @override
  String get deleteRecord => 'Delete Record';

  @override
  String get deleteRecordConfirm =>
      'Are you sure you want to delete this record?';

  @override
  String get recordDeleted => 'Record deleted';

  @override
  String get clearAllRecords => 'Clear All Records';

  @override
  String get clearAllRecordsConfirm =>
      'Are you sure you want to clear all timer records? This action cannot be undone.';

  @override
  String get allRecordsCleared => 'All records cleared';

  @override
  String get saveRecord => 'Save Record';

  @override
  String get stopTimer => 'Stop Timer';
}

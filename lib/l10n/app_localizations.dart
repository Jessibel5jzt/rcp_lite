import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('zh')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Flutter Learning Demo'**
  String get appTitle;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @favorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favorites;

  /// No description provided for @counter.
  ///
  /// In en, this message translates to:
  /// **'Counter'**
  String get counter;

  /// No description provided for @todo.
  ///
  /// In en, this message translates to:
  /// **'Todo'**
  String get todo;

  /// No description provided for @stats.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get stats;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @wordGenerator.
  ///
  /// In en, this message translates to:
  /// **'Smart Word Generator'**
  String get wordGenerator;

  /// No description provided for @randomWord.
  ///
  /// In en, this message translates to:
  /// **'Random Word'**
  String get randomWord;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @favorite.
  ///
  /// In en, this message translates to:
  /// **'Favorite'**
  String get favorite;

  /// No description provided for @favorited.
  ///
  /// In en, this message translates to:
  /// **'Favorited'**
  String get favorited;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @copy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copy;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @export.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get export;

  /// No description provided for @help.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get help;

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @motivationalQuote.
  ///
  /// In en, this message translates to:
  /// **'Daily Motivation 💪'**
  String get motivationalQuote;

  /// No description provided for @todayMotivation.
  ///
  /// In en, this message translates to:
  /// **'Keep going today! 💪'**
  String get todayMotivation;

  /// No description provided for @recentFavorites.
  ///
  /// In en, this message translates to:
  /// **'Recent Favorites'**
  String get recentFavorites;

  /// No description provided for @favoritesList.
  ///
  /// In en, this message translates to:
  /// **'Favorites List'**
  String get favoritesList;

  /// No description provided for @noFavorites.
  ///
  /// In en, this message translates to:
  /// **'No favorites yet\nGo generate some words and favorite them!'**
  String get noFavorites;

  /// No description provided for @searchFavorites.
  ///
  /// In en, this message translates to:
  /// **'Search favorites...'**
  String get searchFavorites;

  /// No description provided for @clearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear All'**
  String get clearAll;

  /// No description provided for @exportList.
  ///
  /// In en, this message translates to:
  /// **'Export List'**
  String get exportList;

  /// No description provided for @deleteFavorite.
  ///
  /// In en, this message translates to:
  /// **'Delete Favorite'**
  String get deleteFavorite;

  /// No description provided for @deleteFavoriteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{word}\"?'**
  String deleteFavoriteConfirm(Object word);

  /// No description provided for @clearAllConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to clear all {count} favorites? This action cannot be undone.'**
  String clearAllConfirm(Object count);

  /// No description provided for @favoritesCleared.
  ///
  /// In en, this message translates to:
  /// **'Favorites cleared'**
  String get favoritesCleared;

  /// No description provided for @wordCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied \"{word}\" to clipboard'**
  String wordCopied(Object word);

  /// No description provided for @smartCounter.
  ///
  /// In en, this message translates to:
  /// **'Smart Counter'**
  String get smartCounter;

  /// No description provided for @totalClicks.
  ///
  /// In en, this message translates to:
  /// **'Total Clicks'**
  String get totalClicks;

  /// No description provided for @todaysClicks.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Clicks'**
  String get todaysClicks;

  /// No description provided for @dailyGoal.
  ///
  /// In en, this message translates to:
  /// **'Daily Goal'**
  String get dailyGoal;

  /// No description provided for @goalAchieved.
  ///
  /// In en, this message translates to:
  /// **'🎉 Achieved!'**
  String get goalAchieved;

  /// No description provided for @usageDays.
  ///
  /// In en, this message translates to:
  /// **'Usage Days'**
  String get usageDays;

  /// No description provided for @average.
  ///
  /// In en, this message translates to:
  /// **'Average'**
  String get average;

  /// No description provided for @counterStats.
  ///
  /// In en, this message translates to:
  /// **'Counter Statistics'**
  String get counterStats;

  /// No description provided for @resetCounter.
  ///
  /// In en, this message translates to:
  /// **'Reset Counter'**
  String get resetCounter;

  /// No description provided for @resetCounterConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to reset the counter to 0?'**
  String get resetCounterConfirm;

  /// No description provided for @counterReset.
  ///
  /// In en, this message translates to:
  /// **'Counter reset'**
  String get counterReset;

  /// No description provided for @todoList.
  ///
  /// In en, this message translates to:
  /// **'Todo List'**
  String get todoList;

  /// No description provided for @addTodo.
  ///
  /// In en, this message translates to:
  /// **'Add Todo'**
  String get addTodo;

  /// No description provided for @todoPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Enter todo item...'**
  String get todoPlaceholder;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @noTodos.
  ///
  /// In en, this message translates to:
  /// **'No todos yet\nTap the + button to add one!'**
  String get noTodos;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @clearCompleted.
  ///
  /// In en, this message translates to:
  /// **'Clear Completed'**
  String get clearCompleted;

  /// No description provided for @deleteTodo.
  ///
  /// In en, this message translates to:
  /// **'Delete Todo'**
  String get deleteTodo;

  /// No description provided for @deleteTodoConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{todo}\"?'**
  String deleteTodoConfirm(Object todo);

  /// No description provided for @clearCompletedConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to clear all {count} completed todos?'**
  String clearCompletedConfirm(Object count);

  /// No description provided for @completedTodosCleared.
  ///
  /// In en, this message translates to:
  /// **'Completed todos cleared'**
  String get completedTodosCleared;

  /// No description provided for @statisticsAnalysis.
  ///
  /// In en, this message translates to:
  /// **'Statistics Analysis'**
  String get statisticsAnalysis;

  /// No description provided for @todayProgress.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Progress'**
  String get todayProgress;

  /// No description provided for @studyTimer.
  ///
  /// In en, this message translates to:
  /// **'Study Timer'**
  String get studyTimer;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// No description provided for @pause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pause;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @appStatistics.
  ///
  /// In en, this message translates to:
  /// **'App Statistics'**
  String get appStatistics;

  /// No description provided for @favoriteWords.
  ///
  /// In en, this message translates to:
  /// **'Favorite Words'**
  String get favoriteWords;

  /// No description provided for @clicksTotal.
  ///
  /// In en, this message translates to:
  /// **'Total Clicks'**
  String get clicksTotal;

  /// No description provided for @clicksToday.
  ///
  /// In en, this message translates to:
  /// **'Today\'s Clicks'**
  String get clicksToday;

  /// No description provided for @wordsGenerated.
  ///
  /// In en, this message translates to:
  /// **'Words Generated'**
  String get wordsGenerated;

  /// No description provided for @todoItems.
  ///
  /// In en, this message translates to:
  /// **'Todo Items'**
  String get todoItems;

  /// No description provided for @completedItems.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completedItems;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @fontSize.
  ///
  /// In en, this message translates to:
  /// **'Font Size'**
  String get fontSize;

  /// No description provided for @themeColor.
  ///
  /// In en, this message translates to:
  /// **'Theme Color'**
  String get themeColor;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Push Notifications'**
  String get notifications;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfile;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @profileUpdated.
  ///
  /// In en, this message translates to:
  /// **'Profile updated successfully'**
  String get profileUpdated;

  /// No description provided for @selectThemeColor.
  ///
  /// In en, this message translates to:
  /// **'Select Theme Color'**
  String get selectThemeColor;

  /// No description provided for @setDailyGoal.
  ///
  /// In en, this message translates to:
  /// **'Set Daily Goal'**
  String get setDailyGoal;

  /// No description provided for @goal.
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get goal;

  /// No description provided for @clicks.
  ///
  /// In en, this message translates to:
  /// **'clicks'**
  String get clicks;

  /// No description provided for @dailyGoalSet.
  ///
  /// In en, this message translates to:
  /// **'Daily goal set to {goal} clicks'**
  String dailyGoalSet(Object goal);

  /// No description provided for @resetDailyProgress.
  ///
  /// In en, this message translates to:
  /// **'Reset Daily Progress'**
  String get resetDailyProgress;

  /// No description provided for @resetDailyConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to reset today\'s click progress?'**
  String get resetDailyConfirm;

  /// No description provided for @dailyProgressReset.
  ///
  /// In en, this message translates to:
  /// **'Daily progress reset'**
  String get dailyProgressReset;

  /// No description provided for @exportData.
  ///
  /// In en, this message translates to:
  /// **'Export Data'**
  String get exportData;

  /// No description provided for @dataCopied.
  ///
  /// In en, this message translates to:
  /// **'Data copied to clipboard'**
  String get dataCopied;

  /// No description provided for @clearAllData.
  ///
  /// In en, this message translates to:
  /// **'Clear All Data'**
  String get clearAllData;

  /// No description provided for @clearDataConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to clear all app data? This action cannot be undone!'**
  String get clearDataConfirm;

  /// No description provided for @confirmClear.
  ///
  /// In en, this message translates to:
  /// **'Confirm Clear'**
  String get confirmClear;

  /// No description provided for @allDataCleared.
  ///
  /// In en, this message translates to:
  /// **'All data cleared'**
  String get allDataCleared;

  /// No description provided for @versionInfo.
  ///
  /// In en, this message translates to:
  /// **'Version Info'**
  String get versionInfo;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'v1.0.0 - Flutter Demo'**
  String get version;

  /// No description provided for @framework.
  ///
  /// In en, this message translates to:
  /// **'Development Framework'**
  String get framework;

  /// No description provided for @frameworkInfo.
  ///
  /// In en, this message translates to:
  /// **'Flutter 3.x + Material Design 3'**
  String get frameworkInfo;

  /// No description provided for @giveRating.
  ///
  /// In en, this message translates to:
  /// **'Give Rating'**
  String get giveRating;

  /// No description provided for @rateApp.
  ///
  /// In en, this message translates to:
  /// **'Rate App ⭐'**
  String get rateApp;

  /// No description provided for @ratingMessage.
  ///
  /// In en, this message translates to:
  /// **'Thank you for using our Flutter Demo app!\n\nThis app demonstrates core Flutter features:\n• State Management (Provider)\n• Navigation System\n• Material Design 3\n• Responsive Layout\n• User Interaction\n\nIf you find this app helpful for learning Flutter, please give us a rating!'**
  String get ratingMessage;

  /// No description provided for @rateLater.
  ///
  /// In en, this message translates to:
  /// **'Rate Later'**
  String get rateLater;

  /// No description provided for @thankYou.
  ///
  /// In en, this message translates to:
  /// **'Thank you for your support! ⭐⭐⭐⭐⭐'**
  String get thankYou;

  /// No description provided for @helpContent.
  ///
  /// In en, this message translates to:
  /// **'🏠 Home - Random Word Generator\n• Tap \"Next\" to generate new words\n• Tap \"Favorite\" to save words\n• View motivational quotes\n\n❤️ Favorites - Word Management\n• View all favorite words\n• Copy words to clipboard\n• Batch manage favorites\n\n🔢 Counter - Click Counter\n• Track total clicks\n• Set daily goals\n• View usage stats\n\n✅ Todo - Task Management\n• Add and manage todos\n• Mark completion status\n• View completion stats\n\n📊 Stats - Data Analysis\n• View app usage data\n• Study timer\n• Daily goal progress\n\n⚙️ Settings - Personalization\n• Switch dark/light theme\n• Adjust font size\n• Select theme colors\n• Manage user profile'**
  String get helpContent;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageSelection.
  ///
  /// In en, this message translates to:
  /// **'Language Selection'**
  String get languageSelection;

  /// No description provided for @increase.
  ///
  /// In en, this message translates to:
  /// **'Increase'**
  String get increase;

  /// No description provided for @decrease.
  ///
  /// In en, this message translates to:
  /// **'Decrease'**
  String get decrease;

  /// No description provided for @totalClickCount.
  ///
  /// In en, this message translates to:
  /// **'Total Click Count'**
  String get totalClickCount;

  /// No description provided for @chinese.
  ///
  /// In en, this message translates to:
  /// **'Chinese'**
  String get chinese;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @languageChanged.
  ///
  /// In en, this message translates to:
  /// **'Language changed successfully'**
  String get languageChanged;

  /// No description provided for @statsDataRefreshed.
  ///
  /// In en, this message translates to:
  /// **'Statistics data refreshed'**
  String get statsDataRefreshed;

  /// No description provided for @favoriteVocabulary.
  ///
  /// In en, this message translates to:
  /// **'Favorite Vocabulary'**
  String get favoriteVocabulary;

  /// No description provided for @generatedWords.
  ///
  /// In en, this message translates to:
  /// **'Generated Words'**
  String get generatedWords;

  /// No description provided for @generatedTotal.
  ///
  /// In en, this message translates to:
  /// **'Generated Total'**
  String get generatedTotal;

  /// No description provided for @pushNotifications.
  ///
  /// In en, this message translates to:
  /// **'Push Notifications'**
  String get pushNotifications;

  /// No description provided for @clicksGoal.
  ///
  /// In en, this message translates to:
  /// **'clicks'**
  String get clicksGoal;

  /// No description provided for @exportAllData.
  ///
  /// In en, this message translates to:
  /// **'Export all app data'**
  String get exportAllData;

  /// No description provided for @irreversibleAction.
  ///
  /// In en, this message translates to:
  /// **'Irreversible action'**
  String get irreversibleAction;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguage;

  /// No description provided for @goalClicks.
  ///
  /// In en, this message translates to:
  /// **'Goal: {count} clicks'**
  String goalClicks(int count);

  /// No description provided for @resetDailyProgressTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset Daily Progress'**
  String get resetDailyProgressTitle;

  /// No description provided for @resetDailyProgressConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to reset today\'s click progress?'**
  String get resetDailyProgressConfirm;

  /// No description provided for @defaultUsername.
  ///
  /// In en, this message translates to:
  /// **'Flutter Learner'**
  String get defaultUsername;

  /// No description provided for @motivationalQuote1.
  ///
  /// In en, this message translates to:
  /// **'Keep going today! 💪'**
  String get motivationalQuote1;

  /// No description provided for @motivationalQuote2.
  ///
  /// In en, this message translates to:
  /// **'Learning makes life better ✨'**
  String get motivationalQuote2;

  /// No description provided for @motivationalQuote3.
  ///
  /// In en, this message translates to:
  /// **'Every click is progress 🚀'**
  String get motivationalQuote3;

  /// No description provided for @motivationalQuote4.
  ///
  /// In en, this message translates to:
  /// **'Stay curious, keep learning 📚'**
  String get motivationalQuote4;

  /// No description provided for @motivationalQuote5.
  ///
  /// In en, this message translates to:
  /// **'Code changes the world 🌍'**
  String get motivationalQuote5;

  /// No description provided for @motivationalQuote6.
  ///
  /// In en, this message translates to:
  /// **'Flutter makes development easier 💙'**
  String get motivationalQuote6;

  /// No description provided for @dailyGoalSettings.
  ///
  /// In en, this message translates to:
  /// **'Daily Goal Settings'**
  String get dailyGoalSettings;

  /// No description provided for @pageNotImplemented.
  ///
  /// In en, this message translates to:
  /// **'No page implemented for index {index}'**
  String pageNotImplemented(int index);

  /// No description provided for @pendingWithCount.
  ///
  /// In en, this message translates to:
  /// **'Pending ({count})'**
  String pendingWithCount(int count);

  /// No description provided for @completedWithCount.
  ///
  /// In en, this message translates to:
  /// **'Completed ({count})'**
  String completedWithCount(int count);

  /// No description provided for @todayClicksProgress.
  ///
  /// In en, this message translates to:
  /// **'Today\'s clicks: {current}/{goal}'**
  String todayClicksProgress(int current, int goal);

  /// No description provided for @records.
  ///
  /// In en, this message translates to:
  /// **'Records'**
  String get records;

  /// No description provided for @totalTime.
  ///
  /// In en, this message translates to:
  /// **'Total Time'**
  String get totalTime;

  /// No description provided for @timerRecords.
  ///
  /// In en, this message translates to:
  /// **'Timer Records'**
  String get timerRecords;

  /// No description provided for @noRecords.
  ///
  /// In en, this message translates to:
  /// **'No records yet'**
  String get noRecords;

  /// No description provided for @addDescription.
  ///
  /// In en, this message translates to:
  /// **'Add Description'**
  String get addDescription;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @descriptionPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Enter timer description...'**
  String get descriptionPlaceholder;

  /// No description provided for @startTime.
  ///
  /// In en, this message translates to:
  /// **'Start Time'**
  String get startTime;

  /// No description provided for @endTime.
  ///
  /// In en, this message translates to:
  /// **'End Time'**
  String get endTime;

  /// No description provided for @duration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get duration;

  /// No description provided for @deleteRecord.
  ///
  /// In en, this message translates to:
  /// **'Delete Record'**
  String get deleteRecord;

  /// No description provided for @deleteRecordConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this record?'**
  String get deleteRecordConfirm;

  /// No description provided for @recordDeleted.
  ///
  /// In en, this message translates to:
  /// **'Record deleted'**
  String get recordDeleted;

  /// No description provided for @clearAllRecords.
  ///
  /// In en, this message translates to:
  /// **'Clear All Records'**
  String get clearAllRecords;

  /// No description provided for @clearAllRecordsConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to clear all timer records? This action cannot be undone.'**
  String get clearAllRecordsConfirm;

  /// No description provided for @allRecordsCleared.
  ///
  /// In en, this message translates to:
  /// **'All records cleared'**
  String get allRecordsCleared;

  /// No description provided for @saveRecord.
  ///
  /// In en, this message translates to:
  /// **'Save Record'**
  String get saveRecord;

  /// No description provided for @stopTimer.
  ///
  /// In en, this message translates to:
  /// **'Stop Timer'**
  String get stopTimer;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'zh'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}

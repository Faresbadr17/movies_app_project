import 'package:flutter/material.dart';

abstract class AppStrings {
  static const String langEn = 'en';
  static const String langAr = 'ar';

  static const Map<String, Map<String, String>> _localizedValues = {
    langEn: {
      // عامة
      'app_title': 'Movies App',
      'genre_all': 'All',
      'search_hint': 'Search for movies...',


      // Auth
      'login_title': 'Login',
      'login_button': 'Login',
      'email': 'Email',
      'password': 'Password',
      'confirm_password': 'Confirm Password',
      'forget_password': 'Forget Password ?',
      'reset_password': 'Reset Password',
      'change_password': 'Change Password',
      'new_password': 'New Password',
      'old_password': 'Old Password',
      'verify_email': 'Verify Email',
      'dont_have_account': 'Don\'t Have Account ? ',
      'have_account': 'Already Have Account ? ',
      'create_account': 'Create Account',
      'register_title': 'Register',
      'create_one': 'Create One',
      'login_with_google': 'Login With Google',
      'registration_success': 'Registration successful!',
      'registration_failed': 'Registration failed',

      // Profile
      'profile_title': 'Profile',
      'edit_profile': 'Edit Profile',
      'delete_account': 'Delete Account',
      'watch_list': 'Watch List',
      'history': 'History',
      'pick_avatar': 'Pick Avatar',
      'name': 'Name',
      'phone': 'Phone Number',
      "exit":"Exit",


      // Genres
      'genre_action': 'Action',
      'genre_adventure': 'Adventure',
      'genre_animation': 'Animation',
      'genre_biography': 'Biography',
      'genre_comedy': 'Comedy',
      'genre_crime': 'Crime',
      'genre_documentary': 'Documentary',
      'genre_drama': 'Drama',
      'genre_family': 'Family',
      'genre_fantasy': 'Fantasy',
      'genre_film-noir': 'Film-Noir',
      'genre_history': 'History',
      'genre_horror': 'Horror',
      'genre_music': 'Music',
      'genre_musical': 'Musical',
      'genre_mystery': 'Mystery',
      'genre_romance': 'Romance',
      'genre_sci-fi': 'Sci-Fi',
      'genre_sport': 'Sport',
      'genre_thriller': 'Thriller',
      'genre_war': 'War',
      'genre_western': 'Western',

      // Home / Movies
      'see_more': 'see more',
      'home_title': 'Home',
      'browse_title': 'Browse',
      'search_title': 'Search',
      'favorites': 'Favorites',
      'similar': 'Similar',
      'summary': 'Summary',
      'cast': 'Cast',
      'genres': 'Genres',
      'watch': 'Watch',
      'no_movies_found': 'No movies found',
      'error_loading_movies': 'Error loading movies',
      'retry': 'Retry',

      // Onboarding / Landing
      'onboarding_1_title': 'Discover Movies',
      'onboarding_1_desc':
          'Explore a vast collection of movies in all qualities and genres. Find your next favorite film with ease.',
      'onboarding_2_title': 'Explore All Genres',
      'onboarding_2_desc':
          'Discover movies from every genre, in all available qualities. Find something new and exciting to watch every day.',
      'onboarding_3_title': 'Create Watchlists',
      'onboarding_3_desc':
          'Save movies to your watchlist to keep track of what you want to watch next.',
      'onboarding_4_title': 'Rate, Review, and Learn',
      'onboarding_4_desc':
          'Share your thoughts on the movies you\'ve watched and help others discover great movies.',
      'onboarding_5_title': 'Start Watching Now',
      'onboarding_next': 'Next',
      'onboarding_back': 'Back',
      'onboarding_finish': 'Finish',

      // Landing / Start
      'landing_title': 'Find Your Next Favorite Movie Here',
      'landing_subtitle':
          'Get access to a huge library of movies to suit all tastes. You will surely like it.',
      'explore_now': 'Explore Now',
    },
    langAr: {
      // عامة
      'app_title': 'تطبيق الأفلام',
      'genre_all': 'الكل',
      'search_hint': 'ابحث عن فيلم...',
      // Auth
      'login_title': 'تسجيل الدخول',
      'login_button': 'تسجيل الدخول',
      'email': 'البريد الإلكتروني',
      'password': 'كلمة المرور',
      'confirm_password': 'تأكيد كلمة المرور',
      'forget_password': 'نسيت كلمة المرور ؟',
      'reset_password': 'إعادة تعيين كلمة المرور',
      'change_password': 'تغيير كلمة المرور',
      'new_password': 'كلمة المرور الجديدة',
      'old_password': 'كلمة المرور القديمة',
      'verify_email': 'تأكيد البريد الإلكتروني',
      'dont_have_account': 'ليس لديك حساب ؟ ',
      'have_account': 'لديك حساب بالفعل ؟ ',
      'create_account': 'إنشاء حساب',
      'register_title': 'إنشاء حساب جديد',
      'create_one': 'إنشاء واحد',
      'login_with_google': 'تسجيل الدخول بجوجل',
      'registration_success': 'تم التسجيل بنجاح!',
      'registration_failed': 'فشل التسجيل',


      // Profile
      'profile_title': 'الملف الشخصي',
      'edit_profile': 'تعديل الحساب',
      'delete_account': 'حذف الحساب',
      'watch_list': 'قائمة المشاهدة',
      'history': 'السجل',
      'pick_avatar': 'اختيار صورة',
      'name': 'الاسم',
      'phone': 'رقم الهاتف',
      "exit":"خروج",

      // Genres
      'genre_action': 'أكشن',
      'genre_adventure': 'مغامرة',
      'genre_animation': 'رسوم متحركة',
      'genre_biography': 'سيرة ذاتية',
      'genre_comedy': 'كوميديا',
      'genre_crime': 'جريمة',
      'genre_documentary': 'وثائقي',
      'genre_drama': 'دراما',
      'genre_family': 'عائلي',
      'genre_fantasy': 'خيال',
      'genre_film-noir': 'فيلم نوار',
      'genre_history': 'تاريخي',
      'genre_horror': 'رعب',
      'genre_music': 'موسيقى',
      'genre_musical': 'موسيقي',
      'genre_mystery': 'غموض',
      'genre_romance': 'رومانسي',
      'genre_sci-fi': 'خيال علمي',
      'genre_sport': 'رياضي',
      'genre_thriller': 'إثارة',
      'genre_war': 'حرب',
      'genre_western': 'غربي',

      // Home / Movies
      'home_title': 'الرئيسية',
      'see_more': 'عرض المزيد',
      'browse_title': 'تصفّح',
      'search_title': 'بحث',
      'favorites': 'المفضلة',
      'similar': 'مشابهة',
      'summary': 'الملخص',
      'cast': 'طاقم التمثيل',
      'genres': 'الأنواع',
      'watch': 'مشاهدة',
      'no_movies_found': 'لا يوجد أفلام',
      'error_loading_movies': 'حدث خطأ أثناء تحميل الأفلام',
      'retry': 'إعادة المحاولة',

      // Onboarding / Landing
      'onboarding_1_title': 'اكتشف الأفلام',
      'onboarding_1_desc':
          'استكشف مجموعة ضخمة من الأفلام بجميع الجودات والأنواع وابحث عن فيلمك المفضل بسهولة.',
      'onboarding_2_title': 'استكشف كل الأنواع',
      'onboarding_2_desc':
          'اكتشف الأفلام من كل الأنواع وبجميع الجودات المتاحة لتجد شيئًا جديدًا تشاهده كل يوم.',
      'onboarding_3_title': 'أنشئ قائمة مشاهدة',
      'onboarding_3_desc':
          'احفظ الأفلام في قائمة المشاهدة لتسهيل الوصول إليها لاحقًا.',
      'onboarding_4_title': 'قيّم وشارك رأيك',
      'onboarding_4_desc':
          'شارك رأيك في الأفلام وساعد غيرك يكتشفوا أفلام قوية.',
      'onboarding_5_title': 'ابدأ المشاهدة الآن',
      'onboarding_next': 'التالي',
      'onboarding_back': 'السابق',
      'onboarding_finish': 'إنهاء',

      // Landing / Start
      'landing_title': 'اعثر على فيلمك المفضل القادم',
      'landing_subtitle':
          'احصل على وصول لمكتبة ضخمة من الأفلام تناسب كل الأذواق. بالتأكيد هتعجبك.',
      'explore_now': 'اكتشف الآن',
    },
  };

  static String get(String key, String languageCode) {
    final langMap = _localizedValues[languageCode];
    if (langMap != null && langMap.containsKey(key)) {
      return langMap[key]!;
    }

    final enMap = _localizedValues[langEn];
    if (enMap != null && enMap.containsKey(key)) {
      return enMap[key]!;
    }

    return key;
  }

  static Locale localeFromCode(String code) {
    return Locale(code);
  }
}

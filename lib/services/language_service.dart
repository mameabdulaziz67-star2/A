import 'package:flutter/material.dart';

class LanguageService extends ChangeNotifier {
  static final LanguageService instance = LanguageService._();
  LanguageService._();

  String _lang = 'English';
  String get lang => _lang;

  void setLanguage(String lang) {
    _lang = lang;
    notifyListeners();
  }

  String t(String key) =>
      _translations[_lang]?[key] ?? _translations['English']![key] ?? key;

  static const _translations = {
    'English': {
      'welcome': 'Welcome to telebirr SuperApp!',
      'all_in_one': 'All-in-One',
      'login': 'Login',
      'mobile_number': 'Mobile Number',
      'enter_mobile': 'Enter Mobile Number',
      'next': 'Next',
      'no_account': "Don't have an account?",
      'create_account': 'Create New Account',
      'terms': 'Terms and Conditions',
      'copyright': '@2026 Ethio telecom. All rights reserved 1.2.9',
      'version': 'version',
      'balance': 'Balance (ETB)',
      'endekise': 'Endekise (ETB)',
      'reward': 'Reward (ETB)',
      'send_money': 'Send Money',
      'cash_in_out': 'Cash In/Out',
      'airtime': 'Airtime/Buy Package',
      'transfer_bank': 'Transfer to Bank',
      'scan_qr': 'Scan QR',
      'language': 'English',
      'notifications': 'Notifications',
    },
    'Amharic': {
      'welcome': 'እንኳን ወደ telebirr SuperApp! ደህና መጡ',
      'all_in_one': 'ሁሉም በአንድ',
      'login': 'ግባ',
      'mobile_number': 'ስልክ ቁጥር',
      'enter_mobile': 'ስልክ ቁጥር ያስገቡ',
      'next': 'ቀጣይ',
      'no_account': 'መለያ የለዎትም?',
      'create_account': 'አዲስ መለያ ይፍጠሩ',
      'terms': 'ውሎች እና ሁኔታዎች',
      'copyright': '@2026 ኢትዮ ቴሌኮም። መብቱ በህግ የተጠበቀ ነው 1.2.9',
      'version': 'ስሪት',
      'balance': 'ቀሪ ሂሳብ (ብር)',
      'endekise': 'እንደኪሴ (ብር)',
      'reward': 'ሽልማት (ብር)',
      'send_money': 'ገንዘብ ላክ',
      'cash_in_out': 'ገንዘብ አስገባ/አውጣ',
      'airtime': 'አየር ሰዓት/ፓኬጅ ግዛ',
      'transfer_bank': 'ወደ ባንክ ዘውር',
      'scan_qr': 'QR ቃኝ',
      'language': 'አማርኛ',
      'notifications': 'ማሳወቂያዎች',
    },
    'Oromic': {
      'welcome': 'Baga nagaan dhuftan telebirr SuperApp!',
      'all_in_one': 'Hundumaa tokkotti',
      'login': 'Seeni',
      'mobile_number': 'Lakkoofsa Bilbilaa',
      'enter_mobile': 'Lakkoofsa bilbilaa galchi',
      'next': 'Itti aanaa',
      'no_account': 'Herrega hin qabduu?',
      'create_account': 'Herrega haaraa banaa',
      'terms': 'Haala fi Ulaagaalee',
      'copyright': '@2026 Ethio Telecom. Mirgi seeraan eegameera 1.2.9',
      'version': 'Versiyon',
      'balance': 'Balansi (ETB)',
      'endekise': 'Endekise (ETB)',
      'reward': 'Badhaasa (ETB)',
      'send_money': 'Maallaqaa ergi',
      'cash_in_out': 'Maallaqaa galchi/baasi',
      'airtime': 'Airtime/Paakeejii bitu',
      'transfer_bank': 'Gara Baankii dabarsi',
      'scan_qr': 'QR Scan godhi',
      'language': 'Afaan Oromoo',
      'notifications': 'Beeksisaa',
    },
    'AF Somali': {
      'welcome': 'Ku soo dhawow telebirr SuperApp!',
      'all_in_one': 'Wax walba mid ah',
      'login': 'Gal',
      'mobile_number': 'Lambarka Telefoonka',
      'enter_mobile': 'Geli lambarka telefoonka',
      'next': 'Xiga',
      'no_account': 'Akoon ma lihid?',
      'create_account': 'Samee akoon cusub',
      'terms': 'Shuruudaha iyo Xaaladaha',
      'copyright': '@2026 Ethio Telecom. Xuquuqda way dhowran tahay 1.2.9',
      'version': 'Nooca',
      'balance': 'Haraaga (ETB)',
      'endekise': 'Endekise (ETB)',
      'reward': 'Abaalmarinta (ETB)',
      'send_money': 'Dir lacag',
      'cash_in_out': 'Lacag geli/bixi',
      'airtime': 'Airtime/Xidmo iibso',
      'transfer_bank': 'U wareji bangiga',
      'scan_qr': 'Sawir QR',
      'language': 'Af Soomaali',
      'notifications': 'Ogeysiisyo',
    },
  };
}

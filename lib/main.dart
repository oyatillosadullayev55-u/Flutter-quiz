import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ---- core/app_colors.dart ----
class AppColors {
  AppColors._();

  static const background = Color(0xFFCBD6F7);
  static const header = Color(0xFF86AAF6);
  static const primary = Color(0xFF5B8DEF);
  static const textDark = Color(0xFF1E2A4A);
  static const textLight = Color(0xFF7A86A8);
  static const white = Colors.white;

  static const pink = Color(0xFFFFC9D2);
  static const pinkDark = Color(0xFFFF5A74);
  static const mint = Color(0xFFC8F5EA);
  static const mintDark = Color(0xFF2EC4A0);
  static const yellow = Color(0xFFFFEBB5);
  static const yellowDark = Color(0xFFFFB400);
  static const lavender = Color(0xFFC3CBF7);
  static const indigo = Color(0xFF5560E8);

  static const quizRed = [Color(0xFFFF8A8A), Color(0xFFFF5A74)];
  static const quizGreen = [Color(0xFF6EE7B7), Color(0xFF22B8A0)];
  static const quizBlue = [Color(0xFF8DB4FF), Color(0xFF6A94F2)];
  static const premium = [Color(0xFF5FE3B0), Color(0xFF1FC4A8)];
}

// ---- models/question.dart ----
class Question {
  final String text;
  final List<String> options;
  final int correct;

  const Question(this.text, this.options, this.correct);
}

// ---- models/quiz.dart ----
class Quiz {
  final String id;
  final int number;
  final String title;
  final String category;
  final List<Color> colors;
  final IconData icon;
  final bool premium;

  const Quiz({
    required this.id,
    required this.number,
    required this.title,
    required this.category,
    required this.colors,
    required this.icon,
    this.premium = false,
  });
}

// ---- data/questions.dart ----
class TopicData {
  final String id;
  final int number;
  final String title;
  final List<Question> questions;

  const TopicData(this.id, this.number, this.title, this.questions);
}

const List<TopicData> allTopics = [
  TopicData('t1', 1, 'Flutter nima?', [
    Question('Flutter qaysi kompaniya tomonidan ishlab chiqilgan?', [
      'Microsoft',
      'Google',
      'Apple',
      'Meta',
    ], 1),
    Question('Flutter nima?', [
      'Dasturlash tili',
      'Ma\'lumotlar bazasi',
      'Operatsion tizim',
      'Ochiq manbali UI toolkit',
    ], 3),
    Question('Flutter qaysi tamoyilga asoslanadi?', [
      'Har platforma uchun alohida kod',
      'Faqat Android uchun kod',
      'Bir kod - ko\'p platforma',
      'Faqat veb uchun kod',
    ], 2),
    Question(
      'Flutter yordamida qaysi platformalar uchun ilova yaratish mumkin?',
      [
        'Android, iOS, veb, desktop, embedded',
        'Faqat Android',
        'Faqat iOS',
        'Faqat veb',
      ],
      0,
    ),
    Question('Hot Reload nima qiladi?', [
      'Ilovani butunlay o\'chiradi',
      'Kodni avtomatik yozadi',
      'Koddagi o\'zgarishlarni ilovada darhol ko\'rsatadi',
      'Ilovani internetga joylaydi',
    ], 2),
    Question('Flutter ilovalari qaysi tilda yoziladi?', [
      'Dart',
      'Swift',
      'Java',
      'Python',
    ], 0),
    Question(
      'Flutter\'da matn, tugma va rasm kabi har bir narsa nima hisoblanadi?',
      ['Package', 'Library', 'Widget', 'Plugin'],
      2,
    ),
    Question('Material va Cupertino nima?', [
      'Dasturlash tillari',
      'Matn muharrirlari',
      'Ma\'lumotlar bazalari',
      'Android va iOS uslubidagi komponentlar to\'plami',
    ], 3),
    Question('Flutter engine nima vazifani bajaradi?', [
      'Faqat internetdan ma\'lumot oladi',
      'Ilovani qurilma tizimi bilan bog\'laydi',
      'Faqat rang beradi',
      'Kod yozib beradi',
    ], 1),
    Question('Flutter\'dan kim foydalanishi mumkin?', [
      'Faqat pullik litsenziya egalari',
      'Faqat universitetlar',
      'Har kim (ochiq manba)',
      'Faqat Google xodimlari',
    ], 2),
    Question('Flutter va Dart o\'rtasidagi bog\'liqlik qaysi?', [
      'Ikkalasi ham operatsion tizim',
      'Flutter - UI framework, Dart - dasturlash tili',
      'Ikkalasi ham ma\'lumotlar bazasi',
      'Flutter - til, Dart - framework',
    ], 1),
    Question('Dart dasturi qaysi funksiyadan ish boshlaydi?', [
      'init()',
      'void main()',
      'build()',
      'runApp()',
    ], 1),
    Question('Flutter\'ning yuqori tezligi nimaga asoslangan?', [
      'Faqat brauzerda ishlaydi',
      'Faqat veb texnologiyalariga',
      'Dart tilida yozilgan va nativega kompilyatsiya qilinadi',
      'Faqat server orqali ishlaydi',
    ], 2),
    Question('Flutter\'da UI ni quradigan metod qaysi?', [
      'setState()',
      'build()',
      'main()',
      'dispose()',
    ], 1),
  ]),
  TopicData('t2', 2, 'Flutterda birinchi dastur', [
    Question('Har bir Flutter ilovasi qaysi funksiyadan boshlanadi?', [
      'build()',
      'runApp()',
      'void main()',
      'Scaffold',
    ], 2),
    Question('runApp() nima qiladi?', [
      'Rasm yuklaydi',
      'Matn yozadi',
      'Ilovani to\'xtatadi',
      'Ilovani ishga tushiradi',
    ], 3),
    Question('MaterialApp nima uchun kerak?', [
      'Ma\'lumot saqlash uchun',
      'Faqat matn chiqarish uchun',
      'Faqat rasm ko\'rsatish uchun',
      'Material Design ilovalari uchun asos',
    ], 3),
    Question('Scaffold nimani ifodalaydi?', [
      'Faqat tugma',
      'Faqat animatsiya',
      'Faqat rang',
      'Sahifa tuzilmasini (AppBar, Body, Drawer, FAB)',
    ], 3),
    Question('AppBar nimaga o\'xshaydi?', [
      'Pastki menyuga',
      'Dialog oynasiga',
      'Yon panelga',
      'Ilovaning yuqori satriga',
    ], 3),
    Question('Center vidjeti nima qiladi?', [
      'Child\'ni o\'chiradi',
      'Child\'ni kattalashtiradi',
      'Child vidjetini markazlashtiradi',
      'Child\'ni aylantiradi',
    ], 2),
    Question('Text vidjetining vazifasi nima?', [
      'Rasm ko\'rsatish',
      'Tugma yaratish',
      'Matn yozish',
      'Ro\'yxat yaratish',
    ], 2),
    Question('Scaffold\'ning body parametri nimani bildiradi?', [
      'Yon menyuni',
      'Sahifaning asosiy tarkibini',
      'Pastki panelni',
      'Faqat sarlavhani',
    ], 1),
    Question('Birinchi dasturda AppBar sarlavhasida qaysi matn bor?', [
      'Salom, Flutter!',
      'Flutter Demo',
      'Hello World',
      'Bu mening birinchi ilovam',
    ], 0),
    Question('Oddiy MyApp klassi qaysi klassdan meros oladi?', [
      'StatefulWidget',
      'StatelessWidget',
      'Container',
      'State',
    ], 1),
    Question('MaterialApp\'dagi home parametri nimani bildiradi?', [
      'Ilovaning bosh sahifasini',
      'Rangini',
      'Tilini',
      'Ilova nomini',
    ], 0),
    Question('Material Design qaysi kompaniyaning dizayn tizimi?', [
      'Microsoft',
      'Google',
      'Adobe',
      'Apple',
    ], 1),
    Question('Scaffold\'ning appBar parametriga qaysi vidjet beriladi?', [
      'Text faqat',
      'Column',
      'Center',
      'AppBar',
    ], 3),
  ]),
  TopicData('t3', 3, 'Text', [
    Question('Text vidjeti nima uchun ishlatiladi?', [
      'Tugma yaratish',
      'Ekranga matn chiqarish',
      'Ro\'yxat yaratish',
      'Rasm chiqarish',
    ], 1),
    Question('Matn rangi, hajmi va qalinligini qaysi parametr belgilaydi?', [
      'style',
      'textAlign',
      'maxLines',
      'overflow',
    ], 0),
    Question('TextStyle ichida shrift hajmi qaysi parametr?', [
      'fontSize',
      'color',
      'letterSpacing',
      'fontWeight',
    ], 0),
    Question('Qalin shrift uchun nima yoziladi?', [
      'FontStyle.italic',
      'FontWeight.bold',
      'TextAlign.center',
      'TextOverflow.ellipsis',
    ], 1),
    Question('Qiyshaygan (kursiv) shrift uchun nima yoziladi?', [
      'TextDecoration.underline',
      'FontStyle.italic',
      'FontWeight.bold',
      'TextAlign.justify',
    ], 1),
    Question('Harflar orasidagi bo\'shliqni qaysi parametr boshqaradi?', [
      'softWrap',
      'maxLines',
      'fontSize',
      'letterSpacing',
    ], 3),
    Question('Matn tagiga chiziq chizish uchun nima ishlatiladi?', [
      'TextAlign.justify',
      'FontStyle.italic',
      'FontWeight.bold',
      'TextDecoration.underline',
    ], 3),
    Question('Matnni o\'rtaga tekislash uchun nima yoziladi?', [
      'textAlign: TextAlign.center',
      'fontSize: 0',
      'maxLines: 1',
      'softWrap: true',
    ], 0),
    Question('Matn sig\'masa oxiriga uch nuqta qo\'yish uchun?', [
      'TextAlign.end',
      'TextOverflow.ellipsis',
      'TextOverflow.clip',
      'TextOverflow.fade',
    ], 1),
    Question('maxLines nimani bildiradi?', [
      'Matn maksimal necha qatorda ko\'rinishini',
      'Matn rangini',
      'Shrift hajmini',
      'Matn tilini',
    ], 0),
    Question('softWrap nima qiladi?', [
      'Matn avtomatik yangi satrga o\'tishini boshqaradi',
      'Soya beradi',
      'Burchakni yumaloqlaydi',
      'Rang beradi',
    ], 0),
    Question('Matnda yangi qatorga o\'tish belgisi qaysi?', [
      '@',
      '\\n',
      '//',
      '\\t',
    ], 1),
    Question('TextAlign qiymatlari qaysilar?', [
      'ellipsis, clip, fade',
      'bold, italic, normal',
      'left, right, center, justify',
      'red, green, blue',
    ], 2),
    Question('Matn rangini qayerga yozish kerak?', [
      'textAlign ichiga',
      'style: TextStyle(color: ...) ichiga',
      'Scaffold ichiga',
      'maxLines ichiga',
    ], 1),
  ]),
  TopicData('t4', 4, 'Container', [
    Question('Container nima?', [
      'Ko\'p maqsadli universal UI vidjet (quti)',
      'Dasturlash tili',
      'Ma\'lumotlar bazasi',
      'Faqat matn vidjeti',
    ], 0),
    Question('width va height nimani bildiradi?', [
      'Rang va shaklni',
      'Kenglik va balandlikni',
      'Ichki va tashqi bo\'shliqni',
      'Soya va burchakni',
    ], 1),
    Question('Ichki bo\'shliq qaysi parametr bilan beriladi?', [
      'alignment',
      'padding',
      'margin',
      'decoration',
    ], 1),
    Question('Tashqi bo\'shliq qaysi parametr bilan beriladi?', [
      'color',
      'child',
      'margin',
      'padding',
    ], 2),
    Question('alignment parametri nima qiladi?', [
      'Ichidagi vidjetni joylashtiradi',
      'Rang beradi',
      'Soya qo\'shadi',
      'O\'lcham beradi',
    ], 0),
    Question(
      'To\'liq bezak sozlamasi (radius, gradient, border, shadow) qaysi parametrda?',
      ['width', 'decoration', 'alignment', 'child'],
      1,
    ),
    Question('Yumaloq burchak uchun BoxDecoration\'da nima ishlatiladi?', [
      'borderRadius',
      'gradient',
      'boxShadow',
      'border',
    ], 0),
    Question('Chiziqli chegara qaysi parametr orqali beriladi?', [
      'alignment',
      'border',
      'child',
      'borderRadius',
    ], 1),
    Question('Soya qo\'shish uchun nima ishlatiladi?', [
      'margin',
      'gradient',
      'padding',
      'boxShadow',
    ], 3),
    Question('Ranglar o\'tishini (gradient) berish uchun nima ishlatiladi?', [
      'BoxShadow',
      'Border.all',
      'LinearGradient',
      'EdgeInsets',
    ], 2),
    Question('EdgeInsets.all(16) nimani bildiradi?', [
      'Hamma tomondan 16 bo\'shliq',
      'Faqat tepadan',
      'Faqat gorizontal',
      'Faqat chap tomondan',
    ], 0),
    Question(
      'EdgeInsets.symmetric(horizontal: 20, vertical: 10) nimani bildiradi?',
      [
        'Hamma tomondan 30',
        'Faqat o\'ngdan 20',
        'Chap-o\'ng 10, tepa-past 20',
        'Chap-o\'ng 20, tepa-past 10',
      ],
      3,
    ),
    Question('MediaQuery.of(context).size.width * 0.9 nimani beradi?', [
      'Ekran kengligining 90 foizini',
      '0.9 piksel',
      '90 piksel',
      'Ekran balandligining 90 foizini',
    ], 0),
    Question('Padding va margin farqi nimada?', [
      'Ikkalasi ham rang beradi',
      'Farqi yo\'q',
      'padding - tashqi, margin - ichki',
      'padding - ichki, margin - tashqi bo\'shliq',
    ], 3),
    Question('Container\'ning child parametri nima?', [
      'Soya',
      'Ichiga joylashadigan vidjet',
      'Burchak',
      'Tashqi bo\'shliq',
    ], 1),
  ]),
  TopicData('t5', 5, 'Row va Column', [
    Question('Row vidjeti elementlarni qanday joylashtiradi?', [
      'Yonma-yon (gorizontal)',
      'Aylana bo\'ylab',
      'Diagonal',
      'Ustma-ust',
    ], 0),
    Question('Column vidjeti elementlarni qanday joylashtiradi?', [
      'Ustma-ust (vertikal)',
      'Yonma-yon',
      'Diagonal',
      'Aylana bo\'ylab',
    ], 0),
    Question('mainAxisAlignment nimani boshqaradi?', [
      'Ikkinchi o\'q bo\'yicha joylashuvni',
      'O\'lchamni',
      'Asosiy o\'q bo\'yicha joylashuvni',
      'Rangni',
    ], 2),
    Question('crossAxisAlignment nimani boshqaradi?', [
      'Ikkinchi o\'q bo\'yicha joylashuvni',
      'Shriftni',
      'Soyani',
      'Asosiy o\'qni',
    ], 0),
    Question('MainAxisAlignment.spaceBetween nima qiladi?', [
      'Oraliqlar bir xil, bosh va oxirda bo\'shliq yo\'q',
      'Hammasini oxiriga yig\'adi',
      'Har joyda, bosh va oxirda ham teng bo\'shliq',
      'Hammasini boshiga yig\'adi',
    ], 0),
    Question('MainAxisAlignment.spaceEvenly nima qiladi?', [
      'Faqat oxirga yig\'adi',
      'Oraliqsiz joylaydi',
      'Har joyda teng bo\'shliq qoldiradi',
      'Faqat markazga yig\'adi',
    ], 2),
    Question('MainAxisAlignment.center nima qiladi?', [
      'Tasodifiy joylaydi',
      'O\'rtada joylashtiradi',
      'Oxiridan joylaydi',
      'Boshidan joylaydi',
    ], 1),
    Question(
      'Column\'da crossAxisAlignment.start elementlarni qayerga tekislaydi?',
      ['Chap tomonga', 'O\'ng tomonga', 'Pastga', 'Yuqoriga'],
      0,
    ),
    Question('Row ichida elementlar sig\'masa nima bo\'ladi?', [
      'Avtomatik kichrayadi',
      'Ustma-ust tushadi',
      'Yo\'qoladi',
      'Xatolik (overflow) chiqadi',
    ], 3),
    Question('Row/Column sig\'may qolganda yechim qaysi?', [
      'setState',
      'SingleChildScrollView, Expanded yoki Flexible',
      'print',
      'dispose',
    ], 1),
    Question('Column ichida SizedBox(height: 20) nima uchun?', [
      'Rasm chiqarish',
      'Rang berish',
      'Vertikal bo\'shliq qoldirish',
      'Matn yozish',
    ], 2),
    Question('Row va Column nima uchun ishlatiladi?', [
      'Animatsiya uchun',
      'Layout (tartib) yaratish uchun',
      'Internetga ulanish uchun',
      'Ma\'lumot saqlash uchun',
    ], 1),
    Question('Row\'da uchta ikonka spaceAround bilan nima bo\'ladi?', [
      'Ustma-ust joylashadi',
      'Yo\'qoladi',
      'Faqat bittasi ko\'rinadi',
      'Yonma-yon, atrofida bo\'shliq bilan joylashadi',
    ], 3),
    Question('children parametriga nima beriladi?', [
      'Vidjetlar ro\'yxati',
      'Bitta rang',
      'Funksiya',
      'Faqat matn',
    ], 0),
  ]),
  TopicData('t6', 6, 'Expanded', [
    Question('Expanded nima qiladi?', [
      'Rang beradi',
      'Bo\'sh joyni teng yoki nisbatda taqsimlaydi',
      'Matn yozadi',
      'Rasm yuklaydi',
    ], 1),
    Question('Expanded qaysi vidjetlar ichida ishlaydi?', [
      'Faqat Stack',
      'Row, Column, Flex',
      'Faqat Text',
      'Faqat Container',
    ], 1),
    Question('flex parametri nimani boshqaradi?', [
      'Soyani',
      'Burchakni',
      'Qaysi child qancha joy egallashini',
      'Rangni',
    ], 2),
    Question('flex\'ning standart qiymati qancha?', ['1', '10', '0', '2'], 0),
    Question('flex 1, 2, 1 bo\'lsa, ikkinchisi necha foiz joy oladi?', [
      '50%',
      '40%',
      '25%',
      '75%',
    ], 0),
    Question('flex 1, 2, 1 bo\'lsa, birinchisi necha foiz joy oladi?', [
      '25%',
      '10%',
      '33%',
      '50%',
    ], 0),
    Question('flex 1, 2, 1 bo\'lsa, yig\'indi necha qism?', [
      '2',
      '3',
      '5',
      '4',
    ], 3),
    Question('Expanded qaysi widgetning oddiyroq shakli?', [
      'Flexible',
      'Wrap',
      'Container',
      'Stack',
    ], 0),
    Question('Scroll kerak bo\'lganda qaysi usul tavsiya etiladi?', [
      'Expanded ichida SingleChildScrollView',
      'Container ichida Container',
      'Hech narsa',
      'Expanded ichida Expanded',
    ], 0),
    Question('Faqat kerakli joyni egallashi uchun nima ishlatiladi?', [
      'Flexible yoki SizedBox',
      'Stack',
      'flex: 100',
      'Expanded',
    ], 0),
    Question(
      'Row ichida uchta Expanded (flex 1) bo\'lsa, har biri qancha joy oladi?',
      ['50%', 'Taxminan 33%', '100%', '25%'],
      1,
    ),
    Question('Expanded asosan qachon foydali?', [
      'Navigatsiyada',
      'Rasm yuklashda',
      'Bo\'sh joyni bir nechta vidjet orasida bo\'lishda',
      'Matn rangini o\'zgartirishda',
    ], 2),
    Question('Expanded Stack ichida ishlatilsa nima bo\'ladi?', [
      'Hech narsa bo\'lmaydi',
      'Ishlamaydi (faqat Flex oilasida ishlaydi)',
      'Rang o\'zgaradi',
      'Yaxshi ishlaydi',
    ], 1),
  ]),
  TopicData('t7', 7, 'Stack va Wrap', [
    Question('Stack vidjeti nima qiladi?', [
      'Faqat scroll qiladi',
      'Yonma-yon joylashtiradi',
      'Vidjetlarni ustma-ust joylashtiradi',
      'Faqat matn chiqaradi',
    ], 2),
    Question('Stack\'da birinchi yozilgan vidjet qayerda bo\'ladi?', [
      'Ko\'rinmaydi',
      'Eng yuqorida',
      'O\'rtada',
      'Eng pastda (orqa fon)',
    ], 3),
    Question('Positioned nima uchun kerak?', [
      'Soya berish',
      'Rang berish',
      'Scroll qilish',
      'Stack ichida elementning aniq joyini belgilash',
    ], 3),
    Question('Positioned parametrlari qaysilar?', [
      'flex, spacing',
      'width, height',
      'color, border',
      'top, bottom, left, right',
    ], 3),
    Question('Stack alignment\'ning standart qiymati qaysi?', [
      'topRight',
      'topLeft',
      'bottomRight',
      'center',
    ], 1),
    Question('Wrap nima qiladi?', [
      'Joy yetmasa elementlarni yangi qatorga o\'tkazadi',
      'Ustma-ust joylashtiradi',
      'Aylantiradi',
      'Rang beradi',
    ], 0),
    Question('Wrap\'dagi spacing nimani bildiradi?', [
      'Soyani',
      'Vertikal bo\'shliqni',
      'Elementlar orasidagi gorizontal bo\'shliqni',
      'Rangni',
    ], 2),
    Question('Wrap\'dagi runSpacing nimani bildiradi?', [
      'Burchakni',
      'Qatorlar orasidagi vertikal bo\'shliqni',
      'Gorizontal bo\'shliqni',
      'Soyani',
    ], 1),
    Question('Wrap direction\'ning standart qiymati?', [
      'Axis.horizontal',
      'Axis.vertical',
      'Yo\'q',
      'Axis.diagonal',
    ], 0),
    Question(
      'Teglar, chiplar va tugmalar to\'plami uchun qaysi vidjet qulay?',
      ['Wrap', 'Opacity', 'Stack', 'Positioned'],
      0,
    ),
    Question('Rasm ustiga matn chiqarish uchun nima ishlatiladi?', [
      'Opacity',
      'Wrap',
      'ListView',
      'Stack',
    ], 3),
    Question('Avatar ustida onlayn belgisi qanday qilinadi?', [
      'Wrap bilan',
      'Stack va Positioned bilan',
      'Opacity bilan',
      'GridView bilan',
    ], 1),
    Question('Wrap\'da 5 ta container, 3 tasi sig\'sa qolganlari?', [
      'Yo\'qoladi',
      'Xato chiqadi',
      'Keyingi qatorga o\'tadi',
      'Ustma-ust tushadi',
    ], 2),
  ]),
  TopicData('t8', 8, 'Component va Screen', [
    Question('Component (Widget) nima?', [
      'Ma\'lumotlar bazasi',
      'To\'liq sahifa',
      'Mustaqil UI bo\'lagi',
      'Dasturlash tili',
    ], 2),
    Question('Screen (Page) nima?', [
      'Rang',
      'Bitta tugma',
      'To\'liq sahifa',
      'Bitta matn',
    ], 2),
    Question('Quyidagilardan qaysi biri komponentga misol?', [
      'CustomButton',
      'LoginScreen',
      'ProfilePage',
      'HomeScreen',
    ], 0),
    Question('Quyidagilardan qaysi biri screen\'ga misol?', [
      'HomeScreen',
      'ProductCard',
      'CustomTile',
      'CustomButton',
    ], 0),
    Question('Screen ichida odatda qaysi vidjet bo\'ladi?', [
      'Faqat Text',
      'Scaffold',
      'Faqat Icon',
      'Hech narsa',
    ], 1),
    Question('Qaysi biri ko\'p joyda qayta ishlatiladi?', [
      'Component',
      'pubspec.yaml',
      'main.dart',
      'Screen',
    ], 0),
    Question('Loyihani tartibli saqlash uchun papkalar qaysilar?', [
      '/web va /linux',
      '/build va /test',
      '/android va /ios',
      '/screens va /components',
    ], 3),
    Question('custom_button.dart fayli odatda qaysi papkada turadi?', [
      '/screens',
      '/android',
      '/components',
      '/test',
    ], 2),
    Question('CustomButton\'ga title va onPressed qanday beriladi?', [
      'dispose orqali',
      'Final maydonlar va konstruktor orqali',
      'print orqali',
      'Global o\'zgaruvchi orqali',
    ], 1),
    Question('VoidCallback nima?', [
      'Son turi',
      'Rang turi',
      'Parametrsiz va qiymat qaytarmaydigan funksiya turi',
      'Matn turi',
    ], 2),
    Question('Screen ichida nimalar bo\'ladi?', [
      'Faqat rang',
      'Hech narsa',
      'Ko\'p komponentlar',
      'Faqat bitta matn',
    ], 2),
    Question('Component kengligi odatda qanday?', [
      'To\'liq ekran',
      'Faqat butun ekran',
      'Bitta tugma yoki kartacha kabi kichik',
      'Cheksiz',
    ], 2),
    Question('Screen odatda necha marta ishlatiladi?', [
      'Ko\'pincha 1 marta',
      'Har sekundda',
      'Hech qachon',
      'Yuzlab marta',
    ], 0),
  ]),
  TopicData('t9', 9, 'StatelessWidget va StatefulWidget', [
    Question('StatelessWidget qanday widget?', [
      'Faqat internetli',
      'O\'zgarmas holatli',
      'O\'zgaruvchan holatli',
      'Faqat animatsiyali',
    ], 1),
    Question('StatefulWidget qanday widget?', [
      'Faqat rasmli',
      'Faqat matnli',
      'O\'zgarmas holatli',
      'O\'zgaruvchan holatli',
    ], 3),
    Question('setState() nima qiladi?', [
      'Holatni yangilab, UI ni qayta chizadi',
      'Ilovani yopadi',
      'Matnni o\'chiradi',
      'Rasm yuklaydi',
    ], 0),
    Question('Qaysi widgetda setState() ishlatiladi?', [
      'Text',
      'StatelessWidget',
      'Icon',
      'StatefulWidget',
    ], 3),
    Question('StatelessWidget\'ga misol qaysi?', [
      'Logo, sarlavha',
      'Timer',
      'Counter, forma',
      'Checkbox',
    ], 0),
    Question('StatefulWidget\'ga misol qaysi?', [
      'Oddiy matn',
      'Counter, forma',
      'Logo',
      'Sarlavha',
    ], 1),
    Question('StatefulWidget doim qaysi klass bilan birga ishlaydi?', [
      'AppBar',
      'Container',
      'Scaffold',
      'State',
    ], 3),
    Question('createState() nima qiladi?', [
      'Rang beradi',
      'Ilovani yopadi',
      'State obyektini yaratadi',
      'Rasm yuklaydi',
    ], 2),
    Question('Counter ilovada tugma bosilganda nima qilinadi?', [
      'setState ichida counter++',
      'main\'ni qayta yozish',
      'build ichida print',
      'dispose chaqirish',
    ], 0),
    Question('O\'zgaruvchan int counter = 0; qayerda e\'lon qilinadi?', [
      'AppBar ichida',
      'pubspec.yaml ichida',
      'State klassi ichida',
      'Text ichida',
    ], 2),
    Question('Stateless\'da holat o\'zgarishi mumkinmi?', [
      'Ha, avtomatik',
      'Faqat Android\'da',
      'Faqat iOS\'da',
      'Yo\'q, setState() yo\'q',
    ], 3),
    Question('Stateful vidjetda UI qachon yangilanadi?', [
      'setState() chaqirilganda',
      'Faqat yopilganda',
      'Hech qachon',
      'Faqat ilova ochilganda',
    ], 0),
    Question('Statefulning "Holat" xususiyati qanday?', [
      'O\'zgaruvchan',
      'Doimiy',
      'Faqat bir marta',
      'Yo\'q',
    ], 0),
  ]),
  TopicData('t10', 10, 'Buttons', [
    Question('ElevatedButton qanday tugma?', [
      'Faqat matnli yassi tugma',
      'Ko\'rinmas tugma',
      'Ko\'tarilgan, orqa fon rangi bor tugma',
      'Faqat ikonkali tugma',
    ], 2),
    Question('OutlinedButton qanday tugma?', [
      'Faqat fonli tugma',
      'Soyali tugma',
      'Chegara (kontur) bilan tugma',
      'Faqat ikonkali tugma',
    ], 2),
    Question('TextButton qanday tugma?', [
      '3D tugma',
      'Soyali tugma',
      'Yassi, fonsiz matnli tugma',
      'Gradientli tugma',
    ], 2),
    Question('IconButton nima?', [
      'Rasm',
      'Ro\'yxat',
      'Faqat Icon bilan tugma',
      'Faqat matnli tugma',
    ], 2),
    Question('Tugmani nofaol qilish uchun nima qilinadi?', [
      'onPressed: () {}',
      'onPressed: null',
      'child: null',
      'color: null',
    ], 1),
    Question('Tugma matni qaysi parametrda beriladi?', [
      'onPressed',
      'style',
      'child',
      'icon',
    ], 2),
    Question(
      'ElevatedButton.styleFrom(backgroundColor: ...) nimani o\'zgartiradi?',
      ['Ikonkani', 'Matnni', 'Tugma fon rangini', 'Shriftni'],
      2,
    ),
    Question('Tugma burchagini yumaloq qilish uchun nima ishlatiladi?', [
      'alignment',
      'shape: RoundedRectangleBorder',
      'color',
      'width',
    ], 1),
    Question('onPressed nima?', [
      'Tugma bosilganda ishlaydigan funksiya',
      'Tugma o\'lchami',
      'Tugma shakli',
      'Tugma rangi',
    ], 0),
    Question('CustomGradientButton\'da bosishni nima aniqlaydi?', [
      'Stack',
      'Opacity',
      'GestureDetector',
      'Wrap',
    ], 2),
    Question('LinearGradient\'dagi colors nimani bildiradi?', [
      'Bo\'shliqni',
      'Soyani',
      'Gradient ranglari ro\'yxatini',
      'Burchakni',
    ], 2),
    Question('Tugmalarni teng oraliqda joylash uchun nima ishlatiladi?', [
      'MainAxisAlignment.spaceEvenly',
      'FontWeight.bold',
      'Axis.vertical',
      'TextAlign.center',
    ], 0),
    Question('Nofaol tugma qanday ko\'rinadi?', [
      'Qizil',
      'Kulrang va bosilmaydi',
      'Yashil',
      'Yo\'qoladi',
    ], 1),
    Question('Icons.favorite qaysi ikonka?', [
      'Sozlamalar',
      'Yurak',
      'Uy',
      'Qidiruv',
    ], 1),
  ]),
  TopicData('t11', 11, 'SafeArea va Timer amaliyoti', [
    Question('SafeArea nima uchun ishlatiladi?', [
      'Rasm yuklash',
      'Rang berish',
      'Matn yozish',
      'Interfeysni ekranning xavfli hududlaridan saqlash',
    ], 3),
    Question('Xavfli hududlarga qaysilar kiradi?', [
      'Soya, burchak',
      'Notch, status bar, home indicator',
      'Tugma, matn',
      'Rang, shrift',
    ], 1),
    Question('SafeArea\'dagi top parametri nimani bildiradi?', [
      'Yuqori hududni hisobga olishni',
      'Pastki hududni',
      'O\'ng tomonni',
      'Chap tomonni',
    ], 0),
    Question('SafeArea\'dagi minimum parametri nima?', [
      'Soya',
      'Burchak',
      'Rang',
      'Qo\'shimcha chekka (EdgeInsets)',
    ], 3),
    Question('Scaffold ichida SafeArea qayerga o\'raladi?', [
      'Faqat main()\'ni',
      'Faqat AppBar\'ni',
      'Faqat pubspec\'ni',
      'body qismini',
    ], 3),
    Question('AppBar bor sahifada SafeArea kerakmi?', [
      'Odatda kerak emas',
      'Faqat iOS\'da',
      'Hech qachon ishlamaydi',
      'Doim kerak',
    ], 0),
    Question('Qaysi qurilmalarda SafeArea ayniqsa foydali?', [
      'Faqat soatda',
      'Notchli (iPhone X, 11, 12, 13 va yangi Android)',
      'Faqat eski telefonlarda',
      'Faqat televizorda',
    ], 1),
    Question('SafeArea(left: false, right: false) nimani bildiradi?', [
      'Barcha tomon hisobga olinadi',
      'Chap va o\'ng tomon hisobga olinmaydi',
      'Faqat past hisobga olinadi',
      'Faqat tepa hisobga olinadi',
    ], 1),
    Question('Timer.periodic nima qiladi?', [
      'Bir marta ishlaydi',
      'Rasm yuklaydi',
      'Belgilangan oraliqda takrorlanuvchi taymer yaratadi',
      'Matn yozadi',
    ], 2),
    Question('Timer uchun qaysi kutubxona import qilinadi?', [
      'dart:math',
      'dart:io',
      'dart:convert',
      'dart:async',
    ], 3),
    Question('Taymerni to\'xtatish uchun nima chaqiriladi?', [
      'vaqt.reset()',
      'vaqt?.cancel()',
      'vaqt.start()',
      'vaqt.add()',
    ], 1),
    Question('_formatTime() funksiyasi nima qiladi?', [
      'Rangni o\'zgartiradi',
      'Sekundni mm:ss formatiga o\'giradi',
      'Ilovani yopadi',
      'Rasm yuklaydi',
    ], 1),
    Question('padLeft(2, \'0\') nima qiladi?', [
      'Matnni teskari qiladi',
      '5 ni 05 ko\'rinishiga keltiradi',
      'Raqamni 2 ga ko\'paytiradi',
      'Matnni o\'chiradi',
    ], 1),
    Question('totalSeconds ~/ 60 nimani beradi?', [
      'Butun daqiqalarni',
      'Millisekundlarni',
      'Soatlarni',
      'Qoldiq sekundlarni',
    ], 0),
    Question('totalSeconds % 60 nimani beradi?', [
      'Soatlarni',
      'Qoldiq sekundlarni',
      'Kunlarni',
      'Daqiqalarni',
    ], 1),
    Question('Timer ilovada if (harakatami) return; nima uchun?', [
      'Ikkinchi marta Start bosilganda qayta taymer yaratmaslik uchun',
      'Ilovani yopish uchun',
      'Matn uchun',
      'Rang uchun',
    ], 0),
    Question('_resetTimer() nima qiladi?', [
      'Rangni o\'zgartiradi',
      'Taymerni to\'xtatib, seconds ni 0 ga tushiradi',
      'Hech narsa',
      'Taymerni tezlashtiradi',
    ], 1),
    Question('Timer ilovasi nega StatefulWidget?', [
      'Soniyalar o\'zgarib turadi',
      'Matn yo\'q',
      'Rang o\'zgarmaydi',
      'Tugma yo\'q',
    ], 0),
  ]),
  TopicData('t12', 12, 'Image', [
    Question('Image.asset nima uchun ishlatiladi?', [
      'Rasmni o\'chirish',
      'Internetdan rasm yuklash',
      'Rasm chizish',
      'Loyiha ichidagi fayldan rasm chiqarish',
    ], 3),
    Question('Image.network nima uchun ishlatiladi?', [
      'Internetdan rasm chiqarish',
      'Video ko\'rsatish',
      'Rasmni saqlash',
      'Loyiha ichidagi rasm',
    ], 0),
    Question('Asset rasmlar qaysi faylda ro\'yxatga olinadi?', [
      'main.dart',
      'pubspec.yaml',
      'analysis_options.yaml',
      'README.md',
    ], 1),
    Question('pubspec.yaml\'da rasm papkasi qaysi bo\'limda yoziladi?', [
      'dependencies:',
      'dev_dependencies:',
      'flutter: assets:',
      'environment:',
    ], 2),
    Question('fit: BoxFit.cover nima qiladi?', [
      'Rasm rangini o\'zgartiradi',
      'Rasmni o\'chiradi',
      'Rasmni berilgan joyni to\'ldirib sig\'diradi',
      'Rasmni aylantiradi',
    ], 2),
    Question('loadingBuilder nima uchun?', [
      'Rasmni o\'chirish',
      'Rasm rangini o\'zgartirish',
      'Rasmni saqlash',
      'Yuklanish jarayonida indikator ko\'rsatish',
    ], 3),
    Question('errorBuilder nima uchun?', [
      'Rasmni saqlash',
      'Rasmni siqish',
      'Rasmni kattalashtirish',
      'Rasm yuklanmasa xatolik vidjetini ko\'rsatish',
    ], 3),
    Question('Image.asset internet talab qiladimi?', [
      'Yo\'q',
      'Faqat 5G',
      'Ha',
      'Faqat Wi-Fi',
    ], 0),
    Question('Image.network internet talab qiladimi?', [
      'Faqat offline',
      'Yo\'q',
      'Hech qachon',
      'Ha',
    ], 3),
    Question('Qaysi biri tezroq yuklanadi?', [
      'Image.network',
      'Hech biri',
      'Image.asset',
      'Ikkalasi bir xil',
    ], 2),
    Question('loadingProgress == null bo\'lsa nima qaytariladi?', [
      'child (rasm yuklangan)',
      'CircularProgressIndicator',
      'null',
      'Text',
    ], 0),
    Question('CircularProgressIndicator nima?', [
      'Rasm',
      'Tugma',
      'Yuklanish (aylanuvchi) indikatori',
      'Matn',
    ], 2),
    Question('Asset rasmlar odatda qayerda saqlanadi?', [
      'test/',
      'android/',
      'assets/images/',
      'lib/main.dart',
    ], 2),
    Question('Image.asset\'dagi width va height nimani bildiradi?', [
      'Rasm kengligi va balandligi',
      'Soya',
      'Rang',
      'Burchak',
    ], 0),
  ]),
  TopicData('t13', 13, 'Opacity va DecoratedBox', [
    Question('Opacity nima qiladi?', [
      'Soya beradi',
      'Rang beradi',
      'Burchak beradi',
      'Vidjetga shaffoflik beradi',
    ], 3),
    Question('Opacity qiymati qaysi oraliqda bo\'ladi?', [
      '0 dan 100 gacha',
      '-1 dan 1 gacha',
      '0.0 dan 1.0 gacha',
      '1 dan 10 gacha',
    ], 2),
    Question('opacity: 0.0 nimani bildiradi?', [
      'Yarim shaffof',
      'To\'liq ko\'rinadi',
      'Butunlay ko\'rinmas',
      'Qizil',
    ], 2),
    Question('opacity: 1.0 nimani bildiradi?', [
      'Ko\'rinmas',
      'To\'liq ko\'rinadi',
      '30% ko\'rinadi',
      'Yarim shaffof',
    ], 1),
    Question('opacity: 0.5 nimani bildiradi?', [
      '5% ko\'rinadi',
      '50% shaffof',
      'To\'liq ko\'rinadi',
      'Ko\'rinmas',
    ], 1),
    Question('opacity: 0.3 nimani bildiradi?', [
      'To\'liq ko\'rinadi',
      '30% ko\'rinadi',
      'Ko\'rinmas',
      '70% ko\'rinadi',
    ], 1),
    Question('DecoratedBox nima uchun ishlatiladi?', [
      'Fon, gradient, radius, border, shadow qo\'shish',
      'Shaffoflik berish',
      'Internetga ulanish',
      'Matn yozish',
    ], 0),
    Question('DecoratedBox\'ning asosiy parametri qaysi?', [
      'flex',
      'spacing',
      'decoration',
      'opacity',
    ], 2),
    Question('decoration parametriga nima beriladi?', [
      'TextStyle',
      'Opacity',
      'BoxDecoration',
      'EdgeInsets',
    ], 2),
    Question('Opacity va DecoratedBox farqi nimada?', [
      'Opacity - shaffoflik, DecoratedBox - bezak',
      'Farqi yo\'q',
      'Opacity - bezak, DecoratedBox - shaffoflik',
      'Ikkalasi bir xil',
    ], 0),
    Question('Border.all(color: Colors.black, width: 2) nima beradi?', [
      'Qora matn',
      'Qora 2 qalinlikdagi chegara',
      'Qora fon',
      'Qora soya',
    ], 1),
    Question('BoxDecoration\'da soya qaysi parametr bilan beriladi?', [
      'border',
      'opacity',
      'alignment',
      'boxShadow',
    ], 3),
    Question('Opacity va DecoratedBox ni birga ishlatsa bo\'ladimi?', [
      'Ha, kombinatsiya qilish mumkin',
      'Faqat iOS\'da',
      'Faqat Android\'da',
      'Yo\'q',
    ], 0),
    Question('Opacity qaysi turdagi qiymat qabul qiladi?', [
      'List',
      'String',
      'bool',
      'double',
    ], 3),
  ]),
  TopicData('t14', 14, 'TextField', [
    Question('TextField nima uchun ishlatiladi?', [
      'Ro\'yxat yaratish uchun',
      'Tugma yaratish uchun',
      'Foydalanuvchidan matn kiritish uchun',
      'Rasm ko\'rsatish uchun',
    ], 2),
    Question('Parol yashirin ko\'rinishi uchun qaysi parametr?', [
      'obscureText: true',
      'password: true',
      'hideText: true',
      'secret: true',
    ], 0),
    Question('onChanged qachon ishga tushadi?', [
      'Faqat yopilganda',
      'Hech qachon',
      'Faqat ilova ochilganda',
      'Har bir harf kiritilganda',
    ], 3),
    Question('Raqamli klaviatura chiqarish uchun nima yoziladi?', [
      'keyboard: number',
      'inputType: 1',
      'keyboardType: TextInputType.number',
      'numeric: true',
    ], 2),
    Question('maxLength nima qiladi?', [
      'Belgilar sonini cheklaydi',
      'Shriftni o\'zgartiradi',
      'Rasm yuklaydi',
      'Rangni o\'zgartiradi',
    ], 0),
    Question('InputDecoration nima uchun ishlatiladi?', [
      'Internet',
      'Ma\'lumot saqlash',
      'Label, hint, icon, border kabilarni sozlash',
      'Animatsiya',
    ], 2),
    Question('labelText nimani bildiradi?', [
      'Maydon sarlavhasini',
      'Xatolik matnini',
      'Ikonka',
      'Pastdagi tushuntirishni',
    ], 0),
    Question('hintText nimani bildiradi?', [
      'Ichidagi kulrang yordamchi matnni',
      'Pastdagi tushuntirishni',
      'Sarlavhani',
      'Xatolik matnini',
    ], 0),
    Question('helperText nimani bildiradi?', [
      'Rangni',
      'Soyani',
      'Pastda yoziladigan tushuntirishni',
      'Ichidagi kulrang matnni',
    ], 2),
    Question('errorText nimani bildiradi?', [
      'Sarlavhani',
      'Ikonkani',
      'Xatolik bo\'lsa chiqadigan matnni',
      'Rangni',
    ], 2),
    Question('prefixIcon qayerda chiqadi?', [
      'Matndan keyin',
      'Pastda',
      'Matndan oldin',
      'Yuqorida',
    ], 2),
    Question('suffixIcon qayerda chiqadi?', [
      'Pastda',
      'Matndan keyin',
      'Matndan oldin',
      'Yuqorida',
    ], 1),
    Question('OutlineInputBorder nima beradi?', [
      'Soya',
      'Gradient',
      'Pastki chiziq',
      'Atrofida chiziqli chegara',
    ], 3),
    Question('TextEditingController nima uchun kerak?', [
      'Rang berish',
      'Tugma yasash',
      'Matnni o\'qish, o\'zgartirish yoki tozalash',
      'Rasm yuklash',
    ], 2),
    Question('controller bilan ishlash uchun qanday widget kerak?', [
      'Container',
      'Text',
      'StatefulWidget',
      'StatelessWidget',
    ], 2),
    Question('initState() qachon ishlaydi?', [
      'Har soniyada',
      'Widget birinchi marta yaratilganda (bir marta)',
      'Hech qachon',
      'Widget o\'chirilganda',
    ], 1),
    Question('dispose() nima uchun kerak?', [
      'Controller kabilarni tozalash (xotira oqishini oldini olish)',
      'Controller yaratish',
      'Matn yozish',
      'Rang berish',
    ], 0),
    Question('_controller.text nimani beradi?', [
      'Maydon shaklini',
      'Maydon rangini',
      'Maydon o\'lchamini',
      'Maydondagi joriy matnni',
    ], 3),
  ]),
  TopicData('t15', 15, 'ClipRRect', [
    Question('ClipRRect nima qiladi?', [
      'Child\'ni o\'chiradi',
      'Child\'ni yumaloq burchakli to\'rtburchak shaklida kesadi',
      'Child\'ni aylantiradi',
      'Child\'ga soya beradi',
    ], 1),
    Question('ClipRRect\'dagi borderRadius nimani bildiradi?', [
      'Rangni',
      'Burchak yumaloqligi darajasini',
      'Kenglikni',
      'Soyani',
    ], 1),
    Question('To\'liq dumaloq (profil rasmi) uchun qaysi vidjet?', [
      'ClipOval',
      'Opacity',
      'ClipRRect',
      'Wrap',
    ], 0),
    Question('ClipRRect nomi nimadan olingan?', [
      'Clipped Rounded Rectangle',
      'Clip Rotate Rect',
      'Clear Rect',
      'Click Round Rect',
    ], 0),
    Question('ClipRRect asosan nima uchun ishlatiladi?', [
      'Animatsiya',
      'Ma\'lumot saqlash',
      'Internetga ulanish',
      'Rasm, container kabilarni yumaloq burchakli qilish',
    ], 3),
    Question('ClipOval qanday shakl beradi?', [
      'Kvadrat',
      'Uchburchak',
      'Ellips yoki dumaloq',
      'Yumaloq burchakli to\'rtburchak',
    ], 2),
    Question('BorderRadius.circular(16) nimani bildiradi?', [
      '16 piksel kenglik',
      '16 soya',
      '16 radiusli yumaloq burchak',
      '16 rang',
    ], 2),
    Question(
      'Image.network ni yumaloq burchakli qilish uchun nima bilan o\'raladi?',
      ['ClipRRect', 'SafeArea', 'Wrap', 'Opacity'],
      0,
    ),
    Question(
      'Rasm ustiga yarim shaffof matn qo\'yish uchun nima birga ishlatiladi?',
      ['Wrap', 'Row', 'Stack', 'ListView'],
      2,
    ),
    Question('Colors.black.withOpacity(0.3) nima beradi?', [
      'Ko\'rinmas qatlam',
      'To\'liq qora qatlam',
      'Oq qatlam',
      'Yarim shaffof qora qatlam',
    ], 3),
    Question('ClipRRect ichiga qaysi vidjetlarni qo\'yish mumkin?', [
      'Hech narsa',
      'Faqat Text',
      'Image, Container, Card kabilar',
      'Faqat Icon',
    ], 2),
    Question('ClipRRect va ClipOval farqi nimada?', [
      'ClipRRect - yumaloq burchak, ClipOval - ellips',
      'Ikkalasi bir xil',
      'ClipOval - kvadrat',
      'ClipRRect - ellips',
    ], 0),
    Question('Karta va avatar uchun qaysi biri mos?', [
      'Karta uchun ClipRRect, avatar uchun ClipOval',
      'Ikkalasi uchun Opacity',
      'Ikkalasi uchun Stack',
      'Ikkalasi uchun Wrap',
    ], 0),
  ]),
  TopicData('t16', 16, 'Card', [
    Question('Card nima?', [
      'Faqat matn',
      'Ma\'lumotlar bazasi',
      'Soya, radius va padding bilan keluvchi tayyor widget',
      'Dasturlash tili',
    ], 2),
    Question('Card qaysi dizayn tizimiga asoslangan?', [
      'Cupertino',
      'Windows Fluent',
      'Material Design',
      'Bootstrap',
    ], 2),
    Question('Card\'dagi elevation nimani bildiradi?', [
      'Soya chuqurligini',
      'Rangni',
      'Shriftni',
      'Kenglikni',
    ], 0),
    Question('Card\'ning standart elevation qiymati qancha?', [
      '1.0',
      '24',
      '0',
      '8',
    ], 0),
    Question('shape parametri nima qiladi?', [
      'Matn yozadi',
      'Soya beradi',
      'Card chekkasining ko\'rinishini (radius) belgilaydi',
      'Rang beradi',
    ], 2),
    Question('margin parametri nima qiladi?', [
      'Ichki bo\'shliq beradi',
      'Rang beradi',
      'Card atrofidagi tashqi bo\'sh joyni beradi',
      'Soya beradi',
    ], 2),
    Question('color parametri nima qiladi?', [
      'Matnni o\'zgartiradi',
      'Soyani o\'chiradi',
      'Card fon rangini beradi',
      'Burchakni yumaloqlaydi',
    ], 2),
    Question('clipBehavior: Clip.antiAlias nima uchun?', [
      'Soya uchun',
      'Matn uchun',
      'Kontent radiusdan chiqib ketmasligi uchun',
      'Rang uchun',
    ], 2),
    Question('Card ko\'pincha qayerda ishlatiladi?', [
      'Faqat main()\'da',
      'ListView ichida',
      'Faqat pubspec\'da',
      'Faqat AppBar\'da',
    ], 1),
    Question('Card\'ning child parametri nima?', [
      'Soya',
      'Ichidagi asosiy kontent',
      'Burchak',
      'Rang',
    ], 1),
    Question('Card va Container farqi nimada?', [
      'Card tayyor soya va radius bilan keladi',
      'Card faqat matn',
      'Container faqat rasm',
      'Farqi yo\'q',
    ], 0),
    Question('Card\'ga boshqa shakl berish uchun qaysilar ishlatiladi?', [
      'Wrap',
      'Opacity',
      'BeveledRectangleBorder, CircleBorder',
      'Stack',
    ], 2),
    Question('Card ichiga nima joylashtirish mumkin?', [
      'Faqat funksiya',
      'Hech narsa',
      'Faqat rang',
      'Column, Row, ListTile, Text',
    ], 3),
  ]),
  TopicData('t17', 17, 'SingleChildScrollView', [
    Question('SingleChildScrollView nima qiladi?', [
      'Rang beradi',
      'Ekranga sig\'maydigan bitta uzun vidjetni scroll qiladi',
      'Rasm yuklaydi',
      'Matn yozadi',
    ], 1),
    Question('SingleChildScrollView necha child qabul qiladi?', [
      'Bitta',
      'Cheksiz',
      'Hech qancha',
      'Ikkita',
    ], 0),
    Question('scrollDirection\'ning standart qiymati?', [
      'Axis.vertical',
      'Axis.diagonal',
      'Axis.horizontal',
      'Yo\'q',
    ], 0),
    Question('Gorizontal scroll uchun nima yoziladi?', [
      'axis: 0',
      'scroll: horizontal',
      'direction: left',
      'scrollDirection: Axis.horizontal',
    ], 3),
    Question('RenderFlex overflowed xatosining yechimi qaysi?', [
      'SingleChildScrollView bilan o\'rash',
      'Ilovani o\'chirish',
      'dispose chaqirish',
      'Rangni o\'zgartirish',
    ], 0),
    Question('reverse: true nima qiladi?', [
      'Matnni o\'chiradi',
      'Scrollni o\'chiradi',
      'Rangni teskari qiladi',
      'Pastdan yuqoriga scroll qiladi',
    ], 3),
    Question('controller parametri nima uchun?', [
      'Scrollni qo\'lda boshqarish uchun (ScrollController)',
      'Rang uchun',
      'Soya uchun',
      'Matn uchun',
    ], 0),
    Question('physics parametri nima uchun?', [
      'Rang uchun',
      'Matn uchun',
      'Scroll xatti-harakatini belgilash uchun',
      'Shakl uchun',
    ], 2),
    Question('Uzun formada klaviatura ochilganda nima foydali?', [
      'SingleChildScrollView',
      'Opacity',
      'Wrap',
      'Stack',
    ], 0),
    Question('SingleChildScrollView va ListView farqi?', [
      'Ikkalasi bir xil',
      'ListView ko\'p elementlarda yaxshiroq optimallashgan',
      'ListView faqat bitta child',
      'SingleChildScrollView tezroq',
    ], 1),
    Question('Juda katta ro\'yxat uchun qaysi vidjet tavsiya etiladi?', [
      'Wrap',
      'ListView.builder',
      'SingleChildScrollView',
      'Stack',
    ], 1),
    Question('NeverScrollableScrollPhysics nima qiladi?', [
      'Rangni o\'zgartiradi',
      'Scrollni tezlashtiradi',
      'Scrollni o\'chiradi',
      'Soya beradi',
    ], 2),
    Question('List.generate(20, ...) nima qiladi?', [
      '20 soniya kutadi',
      '20 ta element yaratadi',
      '20 ta rasm yuklaydi',
      '20 ni chop etadi',
    ], 1),
    Question('SingleChildScrollView\'dagi padding nima?', [
      'Rang',
      'Soya',
      'Burchak',
      'Ichki bo\'sh joy',
    ], 3),
  ]),
  TopicData('t18', 18, 'ListView', [
    Question('ListView nima?', [
      'Tugma',
      'Rasm',
      'Scroll qilinadigan elementlar ro\'yxati',
      'Rang',
    ], 2),
    Question('ListView\'ning children parametri nima?', [
      'Burchak',
      'Soya',
      'Rang',
      'Ro\'yxatdagi vidjetlar',
    ], 3),
    Question('Gorizontal ListView uchun nima yoziladi?', [
      'direction: horizontal',
      'scroll: x',
      'axis: 1',
      'scrollDirection: Axis.horizontal',
    ], 3),
    Question('ListView.builder qachon qulay?', [
      'Faqat matnda',
      'Faqat 2 element bo\'lganda',
      'Ko\'p elementli dinamik ro\'yxatlarda',
      'Faqat rasmda',
    ], 2),
    Question('ListView.builder\'da elementlar qachon yaratiladi?', [
      'Hammasi birdaniga',
      'Faqat kerak bo\'lganda',
      'Hech qachon',
      'Faqat oxirida',
    ], 1),
    Question('itemCount nimani bildiradi?', [
      'Elementlar sonini',
      'Kenglikni',
      'Rangni',
      'Soyani',
    ], 0),
    Question('itemBuilder nima qiladi?', [
      'Soyani beradi',
      'Ilovani yopadi',
      'Har bir elementni quradi',
      'Rangni o\'zgartiradi',
    ], 2),
    Question('ListView.separated nima uchun?', [
      'Matn yozish',
      'Elementlar orasiga ajratuvchi qo\'yish',
      'Rasm yuklash',
      'Rang berish',
    ], 1),
    Question('separatorBuilder nima qaytaradi?', [
      'Ajratuvchi vidjet (masalan, Divider)',
      'Funksiya',
      'Matn',
      'Rang',
    ], 0),
    Question('shrinkWrap: true nima qiladi?', [
      'Rasm yuklaydi',
      'Scrollni tezlashtiradi',
      'ListView o\'z bolalarining o\'lchamiga moslashadi',
      'Rangni o\'zgartiradi',
    ], 2),
    Question('physics: NeverScrollableScrollPhysics() nima qiladi?', [
      'Soya beradi',
      'Rang beradi',
      'Scrollni o\'chiradi',
      'Scrollni yoqadi',
    ], 2),
    Question('ListTile\'dagi leading nima?', [
      'Rang',
      'Boshidagi vidjet (masalan, rasm yoki ikonka)',
      'Oxiridagi vidjet',
      'Sarlavha',
    ], 1),
    Question('ListTile\'dagi trailing nima?', [
      'Rang',
      'Boshidagi vidjet',
      'Sarlavha',
      'Oxiridagi vidjet',
    ], 3),
    Question('ListTile\'dagi subtitle nima?', [
      'Sarlavha ostidagi qo\'shimcha matn',
      'Rang',
      'Rasm',
      'Soya',
    ], 0),
    Question('1000 dan ortiq element uchun qaysi biri samaraliroq?', [
      'ListView.builder',
      'Column',
      'ListView(children)',
      'Row',
    ], 0),
  ]),
  TopicData('t19', 19, 'GridView', [
    Question('GridView nima?', [
      'Faqat vertikal ro\'yxat',
      'Faqat matn',
      'Faqat rasm',
      'Elementlarni jadval (katak) ko\'rinishida ko\'rsatadi',
    ], 3),
    Question('GridView.count qaysi parametrni talab qiladi?', [
      'maxCrossAxisExtent',
      'itemExtent',
      'flex',
      'crossAxisCount',
    ], 3),
    Question('crossAxisCount: 2 nimani bildiradi?', [
      '2 soniya',
      'Har qatorga 2 ta katak',
      '2 piksel',
      '2 ta qator',
    ], 1),
    Question('GridView.extent qaysi parametrni ishlatadi?', [
      'crossAxisCount',
      'flex',
      'maxCrossAxisExtent',
      'itemCount',
    ], 2),
    Question('GridView.builder qachon qulay?', [
      'Faqat rangda',
      'Ko\'p elementli dinamik ro\'yxatlarda',
      'Faqat 2 elementda',
      'Faqat matnda',
    ], 1),
    Question('GridView.builder\'da qaysi delegate ishlatiladi?', [
      'SliverGridDelegateWithFixedCrossAxisCount',
      'RowDelegate',
      'ListDelegate',
      'TextDelegate',
    ], 0),
    Question('crossAxisSpacing nimani bildiradi?', [
      'Rangni',
      'Soyani',
      'Kataklar orasidagi gorizontal bo\'shliqni',
      'Vertikal bo\'shliqni',
    ], 2),
    Question('mainAxisSpacing nimani bildiradi?', [
      'Rangni',
      'Soyani',
      'Kataklar orasidagi vertikal bo\'shliqni',
      'Gorizontal bo\'shliqni',
    ], 2),
    Question('childAspectRatio nimani bildiradi?', [
      'Katak soyasini',
      'Katak rangini',
      'Katak kengligining balandligiga nisbatini',
      'Kataklar sonini',
    ], 2),
    Question('Galereya yasash uchun qaysi kombinatsiya mos?', [
      'Row + Column',
      'GridView.builder + Image.network',
      'Stack + Wrap',
      'ListView + Text',
    ], 1),
    Question('Responsive (ekranga moslashuvchi) grid uchun qaysi biri?', [
      'GridView.count (2 qiymatli)',
      'Row',
      'Column',
      'GridView.extent',
    ], 3),
    Question('GridView.custom qachon ishlatiladi?', [
      'Hech qachon',
      'Har doim',
      'Murakkab maxsus holatlarda',
      'Faqat rasmda',
    ], 2),
    Question('List.generate GridView.count bilan nima uchun?', [
      'Soya berish',
      'Rang berish',
      'Matn yozish',
      'Kataklarni ro\'yxat asosida dinamik yaratish',
    ], 3),
    Question('itemCount GridView.builder\'da nimani bildiradi?', [
      'Rang sonini',
      'Ustunlar sonini',
      'Qatorlar sonini',
      'Kataklar sonini',
    ], 3),
  ]),
  TopicData('t20', 20, 'CheckBox', [
    Question('Checkbox nima uchun ishlatiladi?', [
      'Ha/yo\'q (true/false) tanlov uchun',
      'Rasm ko\'rsatish uchun',
      'Matn kiritish uchun',
      'Internet uchun',
    ], 0),
    Question('Checkbox\'dagi value nimani bildiradi?', [
      'Belgilanganligini (true/false)',
      'O\'lchamni',
      'Rangni',
      'Matnni',
    ], 0),
    Question('onChanged nima qiladi?', [
      'Foydalanuvchi bosganda ishga tushadi',
      'Rang beradi',
      'Hech narsa',
      'Soya beradi',
    ], 0),
    Question('onChanged ichidagi value turi qanday?', [
      'String',
      'int',
      'double',
      'bool?',
    ], 3),
    Question('activeColor nima?', [
      'Fon rangi',
      'Matn rangi',
      'Soya rangi',
      'Belgilangan checkbox rangi',
    ], 3),
    Question('checkColor nima?', [
      'Soya rangi',
      'Chegara rangi',
      'Fon rangi',
      'Ichki belgi (✓) rangi',
    ], 3),
    Question('tristate: true bo\'lsa nechta holat bo\'ladi?', [
      '2',
      '4',
      '1',
      '3 (true, false, null)',
    ], 3),
    Question('Checkbox bilan ishlash uchun odatda qaysi widget kerak?', [
      'Container',
      'Text',
      'StatefulWidget',
      'StatelessWidget',
    ], 2),
    Question('isChecked qiymatini o\'zgartirish uchun nima chaqiriladi?', [
      'setState()',
      'dispose()',
      'runApp()',
      'print()',
    ], 0),
    Question('Belgilangan checkbox uchun value nima bo\'lishi kerak?', [
      '0',
      'false',
      'true',
      'null',
    ], 2),
    Question('Checkbox ko\'pincha qayerda ishlatiladi?', [
      'Faqat AppBar\'da',
      'Faqat animatsiyada',
      'Ro\'yxat, sozlamalar, formalarda',
      'Faqat rasmda',
    ], 2),
    Question('autofocus nimani bildiradi?', [
      'Soyani',
      'Rangni',
      'Shaklni',
      'Fokusda bo\'lishini',
    ], 3),
    Question('Checkbox\'ning holati "Belgilandi" matniga qanday bog\'lanadi?', [
      'isChecked ? "Belgilandi" : "Belgilanmadi"',
      'print(isChecked)',
      'setState(null)',
      'Text(null)',
    ], 0),
  ]),
  TopicData('t21', 21, 'ScrollController', [
    Question('ScrollController nima qiladi?', [
      'Rang beradi',
      'Matn yozadi',
      'Rasm yuklaydi',
      'Scroll jarayonini boshqaradi va kuzatadi',
    ], 3),
    Question('Joriy scroll pozitsiyasi qaysi xossada?', [
      'size',
      'position.min',
      'offset',
      'length',
    ], 2),
    Question('animateTo() nima qiladi?', [
      'Scrollni darhol siljitadi',
      'Ilovani yopadi',
      'Scrollni animatsiya bilan siljitadi',
      'Rangni o\'zgartiradi',
    ], 2),
    Question('jumpTo() nima qiladi?', [
      'Hech narsa',
      'Scrollni darhol berilgan joyga olib boradi',
      'Rangni o\'zgartiradi',
      'Animatsiya bilan siljitadi',
    ], 1),
    Question('addListener() nima uchun?', [
      'Rang uchun',
      'Soya uchun',
      'Matn uchun',
      'Scroll harakatini kuzatish uchun',
    ], 3),
    Question('position.maxScrollExtent nima?', [
      'Kenglik',
      'Rang',
      'Boshlanish chegarasi',
      'Scrollning oxirgi chegarasi',
    ], 3),
    Question('position.minScrollExtent nima?', [
      'Oxirgi chegarasi',
      'Kenglik',
      'Rang',
      'Scrollning boshlanish chegarasi',
    ], 3),
    Question('ScrollController nega dispose() qilinadi?', [
      'Matn uchun',
      'Xotirani tozalash uchun',
      'Rang uchun',
      'Tezlik uchun',
    ], 1),
    Question('ListView\'ga controller qanday beriladi?', [
      'add: _controller',
      'controller: _controller',
      'scroll: _controller',
      'ctrl: _controller',
    ], 1),
    Question('animateTo(0, ...) nima qiladi?', [
      'Eng pastga olib boradi',
      'Scrollni eng yuqoriga olib boradi',
      'Aylantiradi',
      'O\'chiradi',
    ], 1),
    Question('Curves.easeInOut nima?', [
      'Funksiya',
      'Matn',
      'Animatsiya egri chizig\'i',
      'Rang',
    ], 2),
    Question('Duration(milliseconds: 400) nimani bildiradi?', [
      'Kenglikni',
      'Animatsiya davomiyligini',
      'Rangni',
      'Soyani',
    ], 1),
    Question('ScrollController qaysi widgetlar bilan ishlaydi?', [
      'Faqat Image',
      'Faqat Icon',
      'Faqat Text',
      'ListView, GridView, SingleChildScrollView',
    ], 3),
    Question('Listener qayerda qo\'shiladi?', [
      'dispose() ichida',
      'initState() ichida',
      'build() oxirida',
      'main() ichida',
    ], 1),
    Question('offset qanday tur?', ['String', 'bool', 'double', 'List'], 2),
  ]),
  TopicData('t22', 22, 'PageView', [
    Question('PageView nima qiladi?', [
      'Rasm yuklaydi',
      'Sahifalarni surish (swipe) bilan almashtirishga imkon beradi',
      'Matn yozadi',
      'Rang beradi',
    ], 1),
    Question('PageView\'ning standart scrollDirection\'i?', [
      'Yo\'q',
      'Axis.diagonal',
      'Axis.vertical',
      'Axis.horizontal',
    ], 3),
    Question('PageController nima uchun?', [
      'Soya uchun',
      'Rang uchun',
      'Matn uchun',
      'Sahifalarni dasturiy boshqarish uchun',
    ], 3),
    Question('jumpToPage(2) nima qiladi?', [
      'Hech narsa',
      'To\'g\'ridan-to\'g\'ri 3-sahifaga o\'tadi',
      'Ikki sahifa o\'chadi',
      '2 soniya kutadi',
    ], 1),
    Question('animateToPage() nima qiladi?', [
      'Sahifaga animatsiya bilan o\'tadi',
      'Rangni o\'zgartiradi',
      'Sahifani o\'chiradi',
      'Darhol o\'tadi',
    ], 0),
    Question('onPageChanged qachon ishlaydi?', [
      'Ilova ochilganda',
      'Rang o\'zgarganda',
      'Foydalanuvchi sahifani o\'zgartirganda',
      'Hech qachon',
    ], 2),
    Question('NeverScrollableScrollPhysics PageView\'da nima qiladi?', [
      'Tezroq surishga imkon beradi',
      'Rang beradi',
      'Faqat kod orqali sahifa almashadi',
      'Soya beradi',
    ], 2),
    Question('BouncingScrollPhysics nima beradi?', [
      'Rang',
      'Soya',
      'Burchak',
      'iOS uslubidagi sakrash effekti',
    ], 3),
    Question('Ko\'p sahifa bo\'lsa qaysi biri tavsiya etiladi?', [
      'Column',
      'Row',
      'PageView(children) yuzlab',
      'PageView.builder',
    ], 3),
    Question('PageView odatda qayerda ishlatiladi?', [
      'Faqat matn',
      'Faqat dialog',
      'Slayder, onboarding, galereya',
      'Faqat tugma',
    ], 2),
    Question('Vertikal PageView uchun nima yoziladi?', [
      'scroll: down',
      'axis: y',
      'scrollDirection: Axis.vertical',
      'direction: vertical',
    ], 2),
    Question('onPageChanged qaysi turdagi parametr beradi?', [
      'double',
      'int index',
      'String',
      'bool',
    ], 1),
    Question('PageView\'ning children parametri nima?', [
      'Burchak',
      'Har bir sahifani tashkil etuvchi vidjetlar',
      'Soya',
      'Rang',
    ], 1),
  ]),
  TopicData('t23', 23, 'Drawer', [
    Question('Drawer nima?', [
      'Tugma',
      'Dialog',
      'Chapdan (yoki o\'ngdan) surilib chiqadigan yon panel',
      'Pastki panel',
    ], 2),
    Question('Drawer qaysi vidjetning parametri?', [
      'Image',
      'Scaffold',
      'Text',
      'Container',
    ], 1),
    Question('DrawerHeader nima?', [
      'Tugma',
      'Drawer\'ning yuqori qismi',
      'Rang',
      'Pastki qismi',
    ], 1),
    Question('Drawer\'dagi menyu bandlari uchun qaysi vidjet ishlatiladi?', [
      'Opacity',
      'Stack',
      'ListTile',
      'Wrap',
    ], 2),
    Question('Drawer\'ni yopish uchun nima chaqiriladi?', [
      'runApp()',
      'Navigator.pop(context)',
      'Navigator.push',
      'setState()',
    ], 1),
    Question('O\'ngdan chiqadigan panel uchun qaysi parametr?', [
      'sideDrawer',
      'rightDrawer',
      'endDrawer',
      'leftDrawer',
    ], 2),
    Question('UserAccountsDrawerHeader nimani ko\'rsatadi?', [
      'Faqat rang',
      'Foydalanuvchi ismi, emaili va rasmi',
      'Faqat soya',
      'Faqat tugma',
    ], 1),
    Question(
      'Drawer ichidagi ListView\'da padding: EdgeInsets.zero nima uchun?',
      [
        'Matn yozish',
        'Tepada ortiqcha bo\'shliqni olib tashlash',
        'Soya berish',
        'Rang berish',
      ],
      1,
    ),
    Question('Drawer qanday ochiladi?', [
      'Faqat qayta ishga tushganda',
      'Faqat dastur yopilganda',
      'Hech qanday',
      'Menyu tugmasi yoki yon tomondan surish orqali',
    ], 3),
    Question('Drawer\'dan boshqa sahifaga o\'tish uchun nima ishlatiladi?', [
      'Navigator.push(MaterialPageRoute(...))',
      'setState',
      'dispose',
      'print',
    ], 0),
    Question('DrawerHeader fon rasmi uchun nima ishlatiladi?', [
      'Opacity',
      'Wrap',
      'DecorationImage',
      'SafeArea',
    ], 2),
    Question('Drawer ichidagi ListTile\'ning leading nima?', [
      'Boshidagi ikonka',
      'Rang',
      'Oxiridagi ikonka',
      'Soya',
    ], 0),
    Question('Ijtimoiy ilovalarda Drawer nima uchun ishlatiladi?', [
      'Faqat reklama uchun',
      'Hisobni boshqarish va menyu uchun',
      'Hech nima uchun',
      'Faqat o\'yin uchun',
    ], 1),
  ]),
  TopicData('t24', 24, 'BottomNavigationBar', [
    Question('BottomNavigationBar nima?', [
      'Dialog',
      'Ekran pastidagi navigatsiya menyusi',
      'Yon panel',
      'Tugma',
    ], 1),
    Question('BottomNavigationBar\'dagi items nima?', [
      'Soya',
      'BottomNavigationBarItem ro\'yxati',
      'Matn',
      'Rang',
    ], 1),
    Question('currentIndex nimani bildiradi?', [
      'Soyani',
      'Rangni',
      'Kenglikni',
      'Tanlangan sahifa indeksini',
    ], 3),
    Question('onTap nima qiladi?', [
      'Hech narsa',
      'Soya beradi',
      'Tugma bosilganda ishlaydigan funksiyani belgilaydi',
      'Rang beradi',
    ], 2),
    Question('selectedItemColor nima?', [
      'Fon rangi',
      'Soya rangi',
      'Tanlangan tugma rangi',
      'Tanlanmagan tugma rangi',
    ], 2),
    Question('unselectedItemColor nima?', [
      'Tanlangan tugma rangi',
      'Soya rangi',
      'Tanlanmagan tugmalar rangi',
      'Fon rangi',
    ], 2),
    Question('type: fixed va shifting farqi?', [
      'fixed - animatsiyali',
      'Farqi yo\'q',
      'shifting - ko\'rinmas',
      'fixed - bir xil rang, shifting - tanlangan alohida va animatsiyali',
    ], 3),
    Question('Tanlangan sahifani ko\'rsatish uchun body\'ga nima yoziladi?', [
      '_selectedIndex',
      '_pages',
      'print',
      '_pages[_selectedIndex]',
    ], 3),
    Question('_onItemTapped ichida nima qilinadi?', [
      'Ilova yopiladi',
      'Matn o\'chadi',
      'Rang o\'zgaradi',
      'setState bilan _selectedIndex yangilanadi',
    ], 3),
    Question('BottomNavigationBar odatda nechta sahifa uchun?', [
      '1 ta',
      '3-5 ta',
      '100 ta',
      '20 ta',
    ], 1),
    Question('BottomNavigationBarItem\'da qaysi parametrlar bor?', [
      'color va shape',
      'flex va spacing',
      'width va height',
      'icon va label',
    ], 3),
    Question('Ko\'p bo\'limli menyu uchun qaysi biri mos?', [
      'BottomNavigationBar (20 ta tugma)',
      'Wrap',
      'Opacity',
      'Drawer',
    ], 3),
    Question('Katta ekranlar (tablet/desktop) uchun qaysi biri?', [
      'Chip',
      'NavigationRail',
      'SnackBar',
      'BottomNavigationBar',
    ], 1),
    Question(
      'BottomNavigationBar\'ni qaysi widget bilan birga ishlatish mumkin?',
      [
        'Faqat Image',
        'PageView, IndexedStack, Navigator',
        'Faqat Text',
        'Faqat Icon',
      ],
      1,
    ),
  ]),
  TopicData('t25', 25, 'TabBar', [
    Question('TabBar nima?', [
      'Gorizontal tablar (tugmalar) qatori',
      'Pastki menyu',
      'Dialog',
      'Rasm',
    ], 0),
    Question('TabBarView nima qiladi?', [
      'Rang beradi',
      'Har bir tabga mos kontentni ko\'rsatadi',
      'Matn yozadi',
      'Soya beradi',
    ], 1),
    Question('DefaultTabController\'dagi length nimani bildiradi?', [
      'Kenglikni',
      'Tablar sonini',
      'Rangni',
      'Soyani',
    ], 1),
    Question('Tab vidjeti nimalardan iborat bo\'lishi mumkin?', [
      'Faqat rang',
      'Faqat funksiya',
      'Faqat soya',
      'text, icon yoki ikkalasi',
    ], 3),
    Question('isScrollable: true nima qiladi?', [
      'Hech narsa',
      'Tabni o\'chiradi',
      'Tablarni scroll qilish imkonini beradi',
      'Rangni o\'zgartiradi',
    ], 2),
    Question('indicatorColor nima?', [
      'Aktiv tab ostidagi chiziq rangi',
      'Matn rangi',
      'Fon rangi',
      'Soya rangi',
    ], 0),
    Question('indicatorWeight nima?', [
      'Tab soni',
      'Soya',
      'Chiziq rangi',
      'Chiziq qalinligi',
    ], 3),
    Question('labelColor nima?', [
      'Tanlangan tab matn rangi',
      'Fon rangi',
      'Tanlanmagan tab rangi',
      'Chiziq rangi',
    ], 0),
    Question('unselectedLabelColor nima?', [
      'Tanlangan tab rangi',
      'Chiziq rangi',
      'Tanlanmagan tab matn rangi',
      'Fon rangi',
    ], 2),
    Question('TabController nima uchun?', [
      'Tablarni dastur orqali boshqarish',
      'Matn yozish',
      'Rang berish',
      'Soya berish',
    ], 0),
    Question('TabController(vsync: this) uchun qaysi mixin kerak?', [
      'Opacity',
      'SingleTickerProviderStateMixin',
      'SafeArea',
      'Wrap',
    ], 1),
    Question('TabController nega dispose() qilinadi?', [
      'Matn uchun',
      'Tezlik uchun',
      'Rang uchun',
      'Xotirani tozalash uchun',
    ], 3),
    Question('TabBar odatda AppBar\'ning qaysi parametriga beriladi?', [
      'title',
      'actions',
      'leading',
      'bottom',
    ], 3),
    Question('tabs soni va TabBarView children soni qanday bo\'lishi kerak?', [
      'Teng bo\'lishi kerak',
      'Tablar ko\'p bo\'lishi kerak',
      'Children ko\'p bo\'lishi kerak',
      'Farqi yo\'q',
    ], 0),
    Question('TabBar qaysi ilovalarda ishlatiladi?', [
      'Faqat kalkulyatorda',
      'Messenjer (Chat, Qo\'ng\'iroqlar), yangiliklar, do\'kon',
      'Faqat o\'yinlarda',
      'Hech qayerda',
    ], 1),
  ]),
  TopicData('t26', 26, 'BottomAppBar', [
    Question('BottomAppBar nima?', [
      'Tugma',
      'Dialog',
      'Pastki qismda joylashuvchi moslashuvchan panel',
      'Yon panel',
    ], 2),
    Question('BottomAppBar odatda qaysi vidjet bilan ishlatiladi?', [
      'Drawer',
      'Switch',
      'Chip',
      'FloatingActionButton',
    ], 3),
    Question('notch nima?', [
      'FAB uchun yoysimon kesik',
      'Matn',
      'Soya',
      'Rang',
    ], 0),
    Question('CircularNotchedRectangle nima uchun?', [
      'Soya berish',
      'Matn yozish',
      'Rang berish',
      'FAB uchun yoysimon kesik hosil qilish',
    ], 3),
    Question('notchMargin nima?', [
      'Matn',
      'FAB va BottomAppBar orasidagi bo\'shliq',
      'Rang',
      'Kenglik',
    ], 1),
    Question('BottomAppBar\'dagi color nima?', [
      'Chegara rangi',
      'Matn rangi',
      'Orqa fon rangi',
      'Soya rangi',
    ], 2),
    Question('elevation nima?', [
      'Soya darajasi (ko\'tarilganlik)',
      'Kenglik',
      'Rang',
      'Matn',
    ], 0),
    Question(
      'FAB\'ni BottomAppBar o\'rtasiga biriktirish uchun nima ishlatiladi?',
      [
        'Positioned',
        'FloatingActionButtonLocation.centerDocked',
        'Stack',
        'Alignment.center',
      ],
      1,
    ),
    Question('BottomAppBar va BottomNavigationBar farqi?', [
      'BottomNavigationBar\'da notch bor',
      'Farqi yo\'q',
      'BottomAppBar\'da dizayn erkinligi yuqori, FAB uchun notch bor',
      'BottomAppBar cheklangan',
    ], 2),
    Question('FAB uchun joy qoldirish maqsadida Row ichiga nima qo\'yiladi?', [
      'SizedBox(width: 40)',
      'Wrap',
      'Opacity',
      'Container(color)',
    ], 0),
    Question('floatingActionButton qaysi vidjetning parametri?', [
      'Container',
      'Image',
      'Scaffold',
      'Text',
    ], 2),
    Question('StadiumBorder FAB\'ga qanday shakl beradi?', [
      'Kvadrat',
      'Cho\'zilgan yumaloq (stadion) shakl',
      'Uchburchak',
      'Yulduz',
    ], 1),
    Question('BottomAppBar ichidagi tugmalar uchun odatda nima ishlatiladi?', [
      'Faqat Image',
      'Faqat Text',
      'Row ichida IconButton\'lar',
      'Faqat Wrap',
    ], 2),
    Question('Tanlangan ikonka rangini ajratish uchun nima qilinadi?', [
      'Hech narsa',
      'Faqat dispose',
      '_selectedIndex == 0 ? Colors.white : Colors.white54',
      'Faqat print',
    ], 2),
  ]),
  TopicData('t27', 27, 'NavigationRail', [
    Question('NavigationRail nima?', [
      'Chap tomondagi vertikal navigatsiya paneli',
      'Dialog',
      'Tugma',
      'Pastki menyu',
    ], 0),
    Question('NavigationRail qaysi qurilmalar uchun mos?', [
      'Faqat soat',
      'Faqat televizor pulti',
      'Tablet va desktop',
      'Faqat eski telefon',
    ], 2),
    Question('selectedIndex nimani bildiradi?', [
      'Rangni',
      'Soyani',
      'Tanlangan sahifa indeksini',
      'Kenglikni',
    ], 2),
    Question('onDestinationSelected nima qiladi?', [
      'Hech narsa',
      'Rang beradi',
      'Soya beradi',
      'Tugma bosilganda ishlaydigan funksiya',
    ], 3),
    Question('labelType qiymatlari qaysilar?', [
      'none, selected, all',
      'red, green, blue',
      'small, big',
      'left, right, center',
    ], 0),
    Question('destinations nima?', [
      'Matn',
      'NavigationRailDestination ro\'yxati',
      'Funksiya',
      'Rang',
    ], 1),
    Question('leading va trailing nima?', [
      'Kenglik va balandlik',
      'Yuqori va pastki bo\'shliqqa qo\'yiladigan vidjetlar',
      'Shrift va o\'lcham',
      'Rang va soya',
    ], 1),
    Question('extended: true nima qiladi?', [
      'Rangni o\'zgartiradi',
      'Soya beradi',
      'Panelni o\'chiradi',
      'Icon va matnni yonma-yon ko\'rsatadi',
    ], 3),
    Question('NavigationRail odatda qaysi vidjet ichida joylashadi?', [
      'Row',
      'Stack',
      'Opacity',
      'Column',
    ], 0),
    Question('Row ichida kontentni qanday joylashtiriladi?', [
      'Container',
      'Opacity',
      'Expanded(child: _pages[_selectedIndex])',
      'Wrap',
    ], 2),
    Question('VerticalDivider nima uchun?', [
      'Matn yozish',
      'Soya berish',
      'Rang berish',
      'Panel va kontent orasiga vertikal chiziq',
    ], 3),
    Question('Responsive dizaynda qaysi vidjet ishlatiladi?', [
      'SafeArea',
      'Opacity',
      'LayoutBuilder',
      'Wrap',
    ], 2),
    Question('constraints.maxWidth > 600 bo\'lsa nima ko\'rsatiladi?', [
      'SnackBar',
      'NavigationRail (tablet/desktop)',
      'BottomNavigationBar',
      'Chip',
    ], 1),
    Question('Telefon ekranida nima ko\'rsatiladi?', [
      'Dialog',
      'NavigationRail',
      'Chip',
      'BottomNavigationBar',
    ], 3),
    Question('NavigationRail qayerlarda foydali?', [
      'Faqat kalkulyator',
      'Hech qayerda',
      'Faqat o\'yinlar',
      'Admin panel, katalog, sozlamalar',
    ], 3),
  ]),
  TopicData('t28', 28, 'NavigationBar', [
    Question('NavigationBar nima?', [
      'Material 3 dizayniga asoslangan pastki navigatsiya',
      'Dialog',
      'Yon panel',
      'Chip',
    ], 0),
    Question('NavigationBar qaysi dizaynga asoslangan?', [
      'Cupertino',
      'Windows',
      'Material 3 (Material You)',
      'Bootstrap',
    ], 2),
    Question('selectedIndex nima?', [
      'Rang',
      'Matn',
      'Tanlangan tab indeksi',
      'Kenglik',
    ], 2),
    Question('onDestinationSelected nima?', [
      'Rang',
      'Tab bosilganda bajariladigan funksiya',
      'Matn',
      'Soya',
    ], 1),
    Question('destinations nima?', [
      'Rang ro\'yxati',
      'Matn',
      'Funksiya',
      'NavigationDestination ro\'yxati',
    ], 3),
    Question('NavigationDestination\'da qaysi parametrlar bor?', [
      'color, shape',
      'icon, selectedIcon, label',
      'width, height',
      'flex, spacing',
    ], 1),
    Question('selectedIcon nima?', [
      'Tanlanmagan ikonka',
      'Tanlangan holatdagi ikonka',
      'Soya',
      'Rang',
    ], 1),
    Question('NavigationBar odatda nechta sahifa uchun?', [
      '100 ta',
      '20 ta',
      '2-5 ta',
      '1 ta',
    ], 2),
    Question('NavigationBar qaysi vidjet o\'rniga zamonaviyroq variant?', [
      'Drawer',
      'Chip',
      'BottomNavigationBar',
      'Dialog',
    ], 2),
    Question('NavigationBar Scaffold\'ning qaysi parametriga beriladi?', [
      'bottomNavigationBar',
      'drawer',
      'body',
      'appBar',
    ], 0),
    Question('Home ikonkasining konturli varianti qaysi?', [
      'Icons.person',
      'Icons.search',
      'Icons.home_outlined',
      'Icons.home',
    ], 2),
    Question('NavigationBar va NavigationRail farqi?', [
      'NavigationBar pastda, NavigationRail yon tomonda',
      'NavigationBar yon tomonda',
      'Ikkalasi ham pastda',
      'Farqi yo\'q',
    ], 0),
  ]),
  TopicData('t29', 29, 'SnackBar', [
    Question('SnackBar nima?', [
      'Pastda qisqa vaqt ko\'rinadigan xabar paneli',
      'Dialog',
      'Yon panel',
      'Tugma',
    ], 0),
    Question('SnackBar\'ni chiqarish uchun nima ishlatiladi?', [
      'Navigator.push()',
      'showDialog()',
      'ScaffoldMessenger.of(context).showSnackBar()',
      'setState()',
    ], 2),
    Question('SnackBar\'dagi content nima?', [
      'Ko\'rsatiladigan matn yoki vidjet',
      'Kenglik',
      'Rang',
      'Soya',
    ], 0),
    Question('duration nima?', [
      'Kenglikni',
      'Soyani',
      'Rangni',
      'Necha soniya ko\'rinishini',
    ], 3),
    Question('backgroundColor nima?', [
      'Matn rangi',
      'Chegara rangi',
      'Soya rangi',
      'Orqa fon rangi',
    ], 3),
    Question('SnackBarAction nima?', [
      'Rang',
      'Soya',
      'Matn',
      'SnackBar ichidagi tugma (masalan, Bekor qilish)',
    ], 3),
    Question('behavior: SnackBarBehavior.floating nima qiladi?', [
      'Tezlashtiradi',
      'SnackBar\'ni havoda (suzuvchi) ko\'rsatadi',
      'O\'chiradi',
      'Rangni o\'zgartiradi',
    ], 1),
    Question('SnackBar qaysi widget bilan bog\'liq?', [
      'Image',
      'Text',
      'Container',
      'Scaffold (ScaffoldMessenger)',
    ], 3),
    Question('Duration(seconds: 2) nimani bildiradi?', [
      '2 rang',
      '2 soniya',
      '2 daqiqa',
      '2 piksel',
    ], 1),
    Question('SnackBarAction\'dagi label nima?', [
      'Tugma shakli',
      'Tugma o\'lchami',
      'Tugma rangi',
      'Tugma matni',
    ], 3),
    Question('SnackBar odatda qanday xabarlar uchun?', [
      'Rasmlar',
      '"Ma\'lumot saqlandi", "Parol noto\'g\'ri" kabi qisqa xabarlar',
      'Videolar',
      'Uzun maqolalar',
    ], 1),
    Question('SnackBarAction\'dagi textColor nima?', [
      'Tugma matn rangi',
      'Fon rangi',
      'Chegara rangi',
      'Soya rangi',
    ], 0),
  ]),
  TopicData('t30', 30, 'Dialog', [
    Question('showDialog() nima qiladi?', [
      'Rang beradi',
      'Rasm yuklaydi',
      'Dialog oynasini ochadi',
      'Dialogni yopadi',
    ], 2),
    Question('AlertDialog nima?', [
      'Rasm',
      'Sarlavha, matn va tugmali ogohlantirish oynasi',
      'Pastki panel',
      'Yon panel',
    ], 1),
    Question('SimpleDialog nima uchun?', [
      'Matn uchun',
      'Rang uchun',
      'Soya uchun',
      'Tanlovlar ro\'yxatini ko\'rsatish uchun',
    ], 3),
    Question('Dialog (custom) nima?', [
      'Faqat rasmli dialog',
      'Hech narsa',
      'O\'zingiz xohlagan UI li dialog',
      'Faqat matnli dialog',
    ], 2),
    Question('Dialogni yopish uchun nima chaqiriladi?', [
      'Navigator.pop(context)',
      'setState()',
      'Navigator.push',
      'runApp()',
    ], 0),
    Question('barrierDismissible: false nima qiladi?', [
      'Ekranga bosilganda dialog yopilmaydi',
      'Dialog ochilmaydi',
      'Rang o\'zgaradi',
      'Hech narsa',
    ], 0),
    Question('builder nima qaytaradi?', [
      'Funksiyani',
      'Rangni',
      'Soyani',
      'Dialog tarkibini',
    ], 3),
    Question('AlertDialog\'dagi actions nima?', [
      'Matn',
      'Rang',
      'Soya',
      'Dialog tugmalari ro\'yxati',
    ], 3),
    Question('AlertDialog\'dagi title nima?', [
      'Dialog tugmasi',
      'Soya',
      'Rang',
      'Dialog sarlavhasi',
    ], 3),
    Question('AlertDialog\'dagi content nima?', [
      'Rang',
      'Sarlavha',
      'Soya',
      'Dialog asosiy matni',
    ], 3),
    Question('SimpleDialogOption nima?', [
      'SimpleDialog ichidagi tanlov varianti',
      'Tugma rangi',
      'Soya',
      'Rasm',
    ], 0),
    Question('Navigator.pop(context, \'Ingliz\') nima qiladi?', [
      'Dialogni yopib, qiymat qaytaradi',
      'Dialogni ochadi',
      'Hech narsa',
      'Rangni o\'zgartiradi',
    ], 0),
    Question('mainAxisSize: MainAxisSize.min nima uchun dialogda?', [
      'Matn yozish',
      'Soya berish',
      'Dialog tarkibi o\'lchamini minimal qilish',
      'Rang berish',
    ], 2),
    Question('Dialog\'ga yumaloq burchak berish uchun nima ishlatiladi?', [
      'alignment',
      'color',
      'shape: RoundedRectangleBorder',
      'opacity',
    ], 2),
  ]),
  TopicData('t31', 31, 'CupertinoAlertDialog', [
    Question('CupertinoAlertDialog nima?', [
      'iOS uslubidagi dialog oynasi',
      'Android dialogi',
      'Pastki panel',
      'Tugma',
    ], 0),
    Question('iOS uslubidagi dialogni ochish uchun nima ishlatiladi?', [
      'showSnackBar',
      'showDialog',
      'showMenu',
      'showCupertinoDialog',
    ], 3),
    Question('CupertinoDialogAction nima?', [
      'Matn',
      'iOS uslubidagi dialog tugmasi',
      'Soya',
      'Rang',
    ], 1),
    Question('isDestructiveAction: true nima qiladi?', [
      'Rangni o\'zgartiradi',
      'Dialogni o\'chiradi',
      'Tugmani qizil ko\'rsatadi (ehtiyotkorlik)',
      'Hech narsa',
    ], 2),
    Question('CupertinoButton.filled nima?', [
      'Yassi tugma',
      'Ikonkali tugma',
      'Matnli tugma',
      'iOS uslubidagi to\'ldirilgan tugma',
    ], 3),
    Question('CupertinoPageScaffold nima?', [
      'Android sahifasi',
      'Dialog',
      'iOS uslubida sahifa tuzilmasi',
      'Tugma',
    ], 2),
    Question('CupertinoNavigationBar nima?', [
      'Pastki menyu',
      'iOS uslubidagi AppBar o\'rnini bosadi',
      'Dialog',
      'Tugma',
    ], 1),
    Question('CupertinoApp nima?', [
      'iOS uslubidagi ilova asosi',
      'Dialog',
      'Tugma',
      'Android ilova asosi',
    ], 0),
    Question('Cupertino vidjetlari uchun qaysi kutubxona import qilinadi?', [
      'dart:async',
      'dart:io',
      'dart:math',
      'package:flutter/cupertino.dart',
    ], 3),
    Question('AlertDialog va CupertinoAlertDialog farqi?', [
      'Farqi yo\'q',
      'Ikkalasi ham iOS',
      'Ikkalasi ham Android',
      'AlertDialog - Material uslubi, CupertinoAlertDialog - iOS uslubi',
    ], 3),
    Question('CupertinoAlertDialog\'dagi actions nima?', [
      'Matn',
      'Rang',
      'Dialog tugmalari ro\'yxati',
      'Soya',
    ], 2),
    Question('Ilovadan chiqish uchun qaysi kod izohda ko\'rsatilgan?', [
      'runApp',
      'SystemNavigator.pop()',
      'Navigator.push',
      'setState',
    ], 1),
  ]),
  TopicData('t32', 32, 'Date and Time Picker', [
    Question('showDatePicker nima qiladi?', [
      'Vaqt tanlaydi',
      'Sana tanlash oynasini ochadi',
      'Rang beradi',
      'Rasm yuklaydi',
    ], 1),
    Question('showTimePicker nima qiladi?', [
      'Rasm yuklaydi',
      'Rang beradi',
      'Sana tanlaydi',
      'Vaqt tanlash oynasini ochadi',
    ], 3),
    Question('initialDate nima?', [
      'Dastlabki ko\'rinadigan sana',
      'Rang',
      'Eng katta sana',
      'Eng kichik sana',
    ], 0),
    Question('firstDate nima?', [
      'Hozirgi sana',
      'Eng katta sana',
      'Rang',
      'Tanlash mumkin bo\'lgan eng kichik sana',
    ], 3),
    Question('lastDate nima?', [
      'Rang',
      'Hozirgi sana',
      'Tanlash mumkin bo\'lgan eng katta sana',
      'Eng kichik sana',
    ], 2),
    Question('initialTime nima?', [
      'Dastlabki ko\'rinadigan vaqt',
      'Rang',
      'Eng katta vaqt',
      'Eng kichik vaqt',
    ], 0),
    Question('TimeOfDay nima?', [
      'Sana turi',
      'Rang turi',
      'Matn turi',
      'Kun ichidagi vaqtni ifodalovchi tur',
    ], 3),
    Question('DateTime.now() nimani beradi?', [
      'Faqat rangni',
      'Faqat sonni',
      'Hozirgi sana va vaqtni',
      'Faqat matnni',
    ], 2),
    Question('TimeOfDay.now() nimani beradi?', [
      'Matnni',
      'Rangni',
      'Hozirgi sanani',
      'Hozirgi vaqtni',
    ], 3),
    Question('showDatePicker qanday qiymat qaytaradi?', [
      'int',
      'DateTime? (Future orqali)',
      'String',
      'bool',
    ], 1),
    Question('Foydalanuvchi bekor qilsa picked nima bo\'ladi?', [
      'null',
      'false',
      'Bo\'sh matn',
      '0',
    ], 0),
    Question('Picker funksiyasi nega async/await ishlatadi?', [
      'Matn uchun',
      'Natijani kutish kerak (Future)',
      'Soya uchun',
      'Rang uchun',
    ], 1),
    Question('padLeft(2, \'0\') vaqtda nima uchun?', [
      '5 ni 05 ko\'rinishiga keltirish',
      'Matnni o\'chirish',
      'Rangni o\'zgartirish',
      'Hech narsa',
    ], 0),
    Question('Sanani "dd MMMM yyyy" formatida chiqarish uchun qaysi paket?', [
      'http',
      'dio',
      'intl',
      'provider',
    ], 2),
    Question('Tanlangandan keyin UI ni yangilash uchun nima chaqiriladi?', [
      'setState()',
      'print()',
      'runApp()',
      'dispose()',
    ], 0),
  ]),
  TopicData('t33', 33, 'ModalBottomSheet', [
    Question('showModalBottomSheet nima qiladi?', [
      'Rang beradi',
      'Matn yozadi',
      'Yon panel ochadi',
      'Pastdan chiqadigan modal oyna ochadi',
    ], 3),
    Question('showModalBottomSheet\'dagi builder nima?', [
      'Soya',
      'Oyna ichidagi UI ni qaytaradi',
      'Funksiya',
      'Rang',
    ], 1),
    Question('backgroundColor nima?', [
      'Oyna orqa fon rangi',
      'Matn rangi',
      'Soya rangi',
      'Chegara rangi',
    ], 0),
    Question('Yuqori burchaklarga radius berish uchun nima ishlatiladi?', [
      'alignment',
      'color',
      'shape: RoundedRectangleBorder(borderRadius: ...)',
      'opacity',
    ], 2),
    Question('isScrollControlled: true nima qiladi?', [
      'Scrollni o\'chiradi',
      'Hech narsa',
      'To\'liq ekranni qamrab oluvchi oyna chiqishi mumkin',
      'Rang beradi',
    ], 2),
    Question('Column\'dagi mainAxisSize.min nima uchun?', [
      'Oyna balandligi tarkibga mos bo\'lishi uchun',
      'Rang uchun',
      'Matn uchun',
      'Soya uchun',
    ], 0),
    Question('Oynani yopish uchun nima chaqiriladi?', [
      'setState',
      'Navigator.pop(context)',
      'Navigator.push',
      'runApp',
    ], 1),
    Question('BottomSheet misoli: nimalarni tanlash ko\'rsatilgan?', [
      'Til tanlash',
      'Galereyadan tanlash, Kameradan olish',
      'Rang tanlash',
      'Sana tanlash',
    ], 1),
    Question('BorderRadius.vertical(top: Radius.circular(20)) nima beradi?', [
      'Hech narsa',
      'Hamma burchakni yumaloqlaydi',
      'Faqat pastni yumaloqlaydi',
      'Faqat yuqori burchaklarni yumaloqlaydi',
    ], 3),
    Question('context parametri nima?', [
      'Qaysi vidjetdan chaqirilayotganini bildiradi',
      'Matn',
      'Rang',
      'Soya',
    ], 0),
    Question('Modal oyna nimani bildiradi?', [
      'Doimiy yon panel',
      'Pastki menyu',
      'Tugma',
      'Yopilmaguncha asosiy ekran bilan ishlashni cheklaydi',
    ], 3),
    Question('Oyna ichida variantlar uchun qaysi vidjet ishlatilgan?', [
      'Opacity',
      'Wrap',
      'ListTile',
      'Stack',
    ], 2),
  ]),
  TopicData('t34', 34, 'DraggableScrollableSheet', [
    Question('DraggableScrollableSheet nima?', [
      'Yon panel',
      'Sudrab o\'lchamini o\'zgartirish mumkin bo\'lgan pastki panel',
      'Dialog',
      'Tugma',
    ], 1),
    Question('initialChildSize nima?', [
      'Eng kichik o\'lcham',
      'Eng katta o\'lcham',
      'Boshlang\'ich o\'lcham (ekran foizida)',
      'Rang',
    ], 2),
    Question('minChildSize nima?', [
      'Rang',
      'Eng kichik o\'lcham',
      'Eng katta o\'lcham',
      'Boshlang\'ich o\'lcham',
    ], 1),
    Question('maxChildSize nima?', [
      'Eng kichik o\'lcham',
      'Rang',
      'Eng katta o\'lcham',
      'Boshlang\'ich o\'lcham',
    ], 2),
    Question('builder qanday parametrlar beradi?', [
      'context va scrollController',
      'matn va rasm',
      'kenglik va balandlik',
      'rang va soya',
    ], 0),
    Question('Ichidagi ListView\'ga qaysi controller beriladi?', [
      'Yangi TextEditingController',
      'PageController',
      'TabController',
      'builder bergan scrollController',
    ], 3),
    Question(
      'DraggableScrollableSheet qaysi ilovalardagi pastki kartalarga o\'xshaydi?',
      ['Kamera', 'Kalkulyator', 'Soat', 'Google Maps, Yandex Go'],
      3,
    ),
    Question(
      'Odatda DraggableScrollableSheet qaysi vidjet ichida joylashtiriladi?',
      ['Stack', 'SafeArea', 'Wrap', 'Opacity'],
      0,
    ),
    Question('initialChildSize: 0.2 nimani bildiradi?', [
      'Ekranning 80 foizi',
      '0.2 soniya',
      'Ekranning 20 foizi',
      '2 piksel',
    ], 2),
    Question('maxChildSize: 0.8 nimani bildiradi?', [
      'Ekranning 80 foizigacha cho\'zilishi',
      'Ekranning 20 foizi',
      '8 piksel',
      '0.8 soniya',
    ], 0),
    Question('DraggableScrollableSheet qayerlarda ishlatiladi?', [
      'Faqat kalkulyatorda',
      'Taksi, xarita, chat, e-commerce ilovalarida',
      'Hech qayerda',
      'Faqat o\'yinda',
    ], 1),
    Question('Qaysi biri DraggableScrollableSheet\'ning afzalligi?', [
      'Faqat matn',
      'Faqat rang',
      'Interaktiv: sudrash bilan o\'lchami o\'zgaradi va scroll bo\'ladi',
      'Faqat soya',
    ], 2),
  ]),
  TopicData('t35', 35, 'DropdownMenu', [
    Question('DropdownButton nima?', [
      'Ro\'yxatdan tanlash uchun pastga ochiladigan menyu',
      'Tugma',
      'Dialog',
      'Yon panel',
    ], 0),
    Question('DropdownButton\'dagi value nima?', [
      'Rang',
      'Soya',
      'Joriy tanlangan element',
      'Kenglik',
    ], 2),
    Question('onChanged nima qiladi?', [
      'Rang beradi',
      'Soya beradi',
      'Foydalanuvchi tanlov qilganda ishlaydi',
      'Hech narsa',
    ], 2),
    Question('items nima?', [
      'Rang ro\'yxati',
      'Matn',
      'Funksiya',
      'DropdownMenuItem ro\'yxati',
    ], 3),
    Question('DropdownMenuItem\'dagi value va child nima?', [
      'Qiymat va ko\'rinadigan vidjet',
      'Kenglik va balandlik',
      'Matn va rasm',
      'Rang va soya',
    ], 0),
    Question('DropdownButton<String> dagi <String> nimani bildiradi?', [
      'Rang turi',
      'Soya turi',
      'Qiymat turi String ekanini',
      'Hech narsa',
    ], 2),
    Question('icon parametri nima?', [
      'Matn',
      'Tugma yonidagi ikonka (masalan, arrow_drop_down)',
      'Soya',
      'Rang',
    ], 1),
    Question('Tanlangandan keyin qiymatni yangilash uchun nima qilinadi?', [
      'Hech narsa',
      'print qilinadi',
      'setState ichida selectedCity = newValue!',
      'dispose chaqiriladi',
    ], 2),
    Question(
      'cities.map<DropdownMenuItem<String>>(...).toList() nima qiladi?',
      [
        'Rang beradi',
        'Soya beradi',
        'Shaharlarni o\'chiradi',
        'Har bir shahardan DropdownMenuItem yaratadi',
      ],
      3,
    ),
    Question('newValue! dagi "!" nimani bildiradi?', [
      'Xatolikni',
      'Rangni',
      'Qiymat null emasligini',
      'Qiymat o\'chirilganini',
    ], 2),
    Question('onChanged parametri qaysi turni qabul qiladi?', [
      'String? newValue',
      'double',
      'int',
      'bool',
    ], 0),
    Question('Dropdown qaysi vaziyatda qulay?', [
      'Uzun matn yozishda',
      'Kichik ro\'yxatdan bitta qiymat tanlashda',
      'Video ko\'rishda',
      'Rasm yuklashda',
    ], 1),
  ]),
  TopicData('t36', 36, 'Switch va Chip', [
    Question('Switch nima uchun ishlatiladi?', [
      'Internet uchun',
      'Holatni yoqish/o\'chirish uchun',
      'Matn kiritish uchun',
      'Rasm uchun',
    ], 1),
    Question('Switch\'dagi value qanday tur?', [
      'double',
      'int',
      'String',
      'bool',
    ], 3),
    Question('Switch\'ning onChanged\'i nima qiladi?', [
      'Soya beradi',
      'Rang beradi',
      'Hech narsa',
      'Holat o\'zgarganda ishlaydi',
    ], 3),
    Question('Chip nima uchun ishlatiladi?', [
      'Yorliq, toifa yoki harakat ko\'rsatuvchi belgi sifatida',
      'Matn kiritish',
      'Rasm yuklash',
      'Internet',
    ], 0),
    Question('ActionChip nima?', [
      'Bosilganda harakat bajaradigan chip',
      'Bittadan tanlanadigan chip',
      'Ko\'p tanlovli chip',
      'Faqat matnli chip',
    ], 0),
    Question('Chip\'dagi avatar nima?', [
      'Matn',
      'Rang',
      'Soya',
      'Chap tomondagi doira (CircleAvatar)',
    ], 3),
    Question('onDeleted nima qiladi?', [
      'Chip\'ni yashiradi',
      'Rangni o\'zgartiradi',
      'Chip\'ga o\'chirish belgisi qo\'shadi',
      'Hech narsa',
    ], 2),
    Question('ChoiceChip nima?', [
      'Faqat matn',
      'Bittadan tanlash (radio kabi)',
      'Ko\'p tanlov',
      'Faqat harakat',
    ], 1),
    Question('FilterChip nima?', [
      'Faqat harakat',
      'Faqat matn',
      'Bittadan tanlash',
      'Ko\'p tanlovli chip (checkbox kabi)',
    ], 3),
    Question('InputChip nima?', [
      'Faqat rangli chip',
      'Faqat ikonkali chip',
      'Sochiluvchi yoki o\'chiriluvchi chip',
      'Faqat matnli chip',
    ], 2),
    Question(
      'Chiplarni qatorga sig\'masa yangi qatorga o\'tkazish uchun nima ishlatiladi?',
      ['Stack', 'SafeArea', 'Wrap', 'Opacity'],
      2,
    ),
    Question('Chip\'dagi label nima?', [
      'Chip matni',
      'Rang',
      'Soya',
      'Kenglik',
    ], 0),
    Question('tech[0] avatar ichida nimani ko\'rsatadi?', [
      'Rangni',
      'Hamma harfni',
      'Nomning birinchi harfini',
      'Oxirgi harfini',
    ], 2),
    Question('Chip fon rangi qaysi parametr?', [
      'fill',
      'color',
      'bg',
      'backgroundColor',
    ], 3),
    Question('Chip turlari qaysilar?', [
      'Faqat ActionChip',
      'Faqat Chip',
      'Chip, InputChip, ChoiceChip, FilterChip, ActionChip',
      'Faqat InputChip',
    ], 2),
  ]),
  TopicData('t37', 37, 'Loyiha', [
    Question(
      'Mahsulotlarni jadval ko\'rinishida chiqarish uchun qaysi vidjet?',
      ['GridView.builder', 'Row', 'Stack', 'Opacity'],
      0,
    ),
    Question('Mahsulot ma\'lumotini saqlash uchun nima yaratiladi?', [
      'Faqat matn',
      'Hech narsa',
      'Faqat rang',
      'Product model klassi (name, imageUrl, price)',
    ], 3),
    Question('Mahsulot rasmini internetdan chiqarish uchun?', [
      'Image.asset',
      'Icon',
      'Image.network',
      'Text',
    ], 2),
    Question('Rasm burchaklarini yumaloq qilish uchun?', [
      'ClipRRect',
      'Opacity',
      'Wrap',
      'SafeArea',
    ], 0),
    Question('Har qatorga 2 ta mahsulot sig\'dirish uchun?', [
      'flex: 2',
      'crossAxisCount: 2',
      'itemCount: 2',
      'maxLines: 2',
    ], 1),
    Question('Kartalar orasidagi bo\'shliq uchun qaysi parametrlar?', [
      'mainAxisSpacing va crossAxisSpacing',
      'color va shape',
      'width va height',
      'flex va opacity',
    ], 0),
    Question('Katak nisbatini belgilaydigan parametr?', [
      'childAspectRatio',
      'elevation',
      'maxLines',
      'itemCount',
    ], 0),
    Question(
      'Rasm karta ichida qolgan joyni egallashi uchun nima ishlatiladi?',
      ['SafeArea', 'Wrap', 'Expanded', 'Opacity'],
      2,
    ),
    Question('Narxni 2 ta kasr bilan chiqarish uchun nima ishlatiladi?', [
      'price.round(2)',
      'price.fixed()',
      'price.toString(2)',
      'price.toStringAsFixed(2)',
    ], 3),
    Question(
      'Sevimli (yurak) belgisi bosilganda rangi o\'zgarishi uchun nima kerak?',
      [
        'Faqat StatelessWidget',
        'Faqat Opacity',
        'Faqat Wrap',
        'StatefulWidget va setState (bool isFavorite)',
      ],
      3,
    ),
    Question(
      'Yurakchani rasm burchagida ko\'rsatish uchun qaysi kombinatsiya?',
      ['Wrap va Chip', 'Stack va Positioned', 'Drawer va Tab', 'Row va Column'],
      1,
    ),
    Question('Mahsulot kartasi uchun qaysi vidjet soya va radius beradi?', [
      'SafeArea',
      'Card',
      'Wrap',
      'Opacity',
    ], 1),
    Question('Savatga qo\'shish tugmasi uchun?', [
      'SafeArea',
      'Wrap',
      'Opacity',
      'ElevatedButton',
    ], 3),
    Question('Qidiruv maydoni uchun?', [
      'Drawer',
      'Chip',
      'Switch',
      'TextField',
    ], 3),
    Question('Mahsulotni alohida widgetga ajratish nima uchun foydali?', [
      'Hech nima uchun',
      'Rang uchun',
      'Qayta ishlatish va kodni tartibli saqlash uchun',
      'Soya uchun',
    ], 2),
    Question('Mahsulotlar soni juda ko\'p bo\'lsa nima ishlatiladi?', [
      'Column',
      'Row',
      'builder (itemCount va itemBuilder)',
      'Stack',
    ], 2),
    Question('Chegirma yorlig\'i uchun odatda nima ishlatiladi?', [
      'Drawer',
      'Container (BoxDecoration) ichida Text',
      'Switch',
      'TabBar',
    ], 1),
    Question('Mahsulot ro\'yxati qanday e\'lon qilinadi?', [
      'final List<Product> products = [...]',
      'bool products',
      'int products = 1',
      'String products',
    ], 0),
    Question('Loyiha kodini tartibli saqlash uchun qaysi papkalar bo\'ladi?', [
      'web, linux',
      'models, screens, widgets',
      'build, test',
      'android, ios',
    ], 1),
  ]),
  TopicData('t38', 38, 'Navigation', [
    Question('Navigator.push nima qiladi?', [
      'Yangi sahifani ochadi',
      'Rasm yuklaydi',
      'Sahifani yopadi',
      'Rangni o\'zgartiradi',
    ], 0),
    Question('Navigator.pop nima qiladi?', [
      'Rangni o\'zgartiradi',
      'Joriy sahifani yopib, oldingisiga qaytadi',
      'Rasm yuklaydi',
      'Yangi sahifa ochadi',
    ], 1),
    Question('MaterialPageRoute nima?', [
      'Matn',
      'Rang',
      'Soya',
      'Sahifaga o\'tish marshruti (route)',
    ], 3),
    Question('Navigator sahifalarni qaysi tamoyil bo\'yicha saqlaydi?', [
      'Hech qanday',
      'Random',
      'Stack (oxirgi kirgan birinchi chiqadi)',
      'Queue',
    ], 2),
    Question('Navigator.pushReplacement nima qiladi?', [
      'Hech narsa',
      'Joriy sahifani yangisi bilan almashtiradi',
      'Sahifani yopadi',
      'Rang beradi',
    ], 1),
    Question('Navigator.pushNamed nima qiladi?', [
      'Nomi bo\'yicha sahifa ochadi',
      'Sahifani yopadi',
      'Rang beradi',
      'Hech narsa',
    ], 0),
    Question('MaterialApp\'dagi routes parametri nima?', [
      'Soya',
      'Matn',
      'Nomlangan marshrutlar xaritasi',
      'Rang',
    ], 2),
    Question('initialRoute nima?', [
      'Ilova ochilganda birinchi ko\'rinadigan marshrut',
      'Rang',
      'Soya',
      'Oxirgi marshrut',
    ], 0),
    Question('Sahifaga ma\'lumot uzatishning oddiy usuli qaysi?', [
      'Konstruktor orqali',
      'Soya orqali',
      'Hech qanday',
      'Rang orqali',
    ], 0),
    Question('Navigator.pop(context, natija) nima qiladi?', [
      'Sahifa ochadi',
      'Hech narsa',
      'Sahifani yopib, natija qaytaradi',
      'Rang beradi',
    ], 2),
    Question('Natijani qabul qilish uchun qanday yoziladi?', [
      'print(Navigator)',
      'await Navigator.push(...)',
      'Navigator.pop() faqat',
      'setState()',
    ], 1),
    Question('Nomlangan marshrutda argumentni qaysi usul bilan olinadi?', [
      'context.args',
      'routes.args',
      'ModalRoute.of(context)!.settings.arguments',
      'Navigator.arguments',
    ], 2),
    Question('Navigator.canPop(context) nimani tekshiradi?', [
      'Matnni',
      'Orqaga qaytish mumkinligini',
      'Rangni',
      'Soyani',
    ], 1),
    Question(
      'Navigator.push bilan ochilgan sahifada AppBar\'da nima paydo bo\'ladi?',
      [
        'Qidiruv tugmasi',
        'Menyu tugmasi',
        'Hech narsa',
        'Avtomatik orqaga tugmasi',
      ],
      3,
    ),
    Question('Navigator.popUntil nima qiladi?', [
      'Rang beradi',
      'Faqat bitta sahifani yopadi',
      'Berilgan shartgacha sahifalarni yopadi',
      'Sahifa ochadi',
    ], 2),
    Question('Navigator.pushAndRemoveUntil nima qiladi?', [
      'Faqat yopadi',
      'Hech narsa',
      'Yangi sahifa ochib, oldingilarini shartga qadar o\'chiradi',
      'Faqat sahifa ochadi',
    ], 2),
    Question('onGenerateRoute nima uchun ishlatiladi?', [
      'Soya uchun',
      'Rang uchun',
      'Dinamik marshrutlarni yaratish uchun',
      'Matn uchun',
    ], 2),
    Question('Splash ekrandan Home\'ga o\'tishda qaysi biri qulay?', [
      'push (orqaga qaytish mumkin)',
      'canPop',
      'pushReplacement (orqaga qaytmaslik uchun)',
      'pop',
    ], 2),
    Question(
      'Navigator.of(context) va Navigator.push(context, ...) qanday bog\'liq?',
      [
        'Ikkalasi xato',
        'Ikkalasi ham Navigator\'ni ishlatadi',
        'Faqat biri ishlaydi',
        'Bog\'liq emas',
      ],
      1,
    ),
  ]),
];

class QuestionBank {
  QuestionBank._();

  static List<Question> byCategory(String id) =>
      allTopics.firstWhere((t) => t.id == id).questions;

  static List<Question> get all => [for (final t in allTopics) ...t.questions];
}

// ---- data/quizzes.dart ----
const List<List<Color>> _palettes = [
  AppColors.quizBlue,
  AppColors.quizGreen,
  AppColors.quizRed,
];

const List<IconData> _icons = [
  Icons.menu_book_rounded,
  Icons.code_rounded,
  Icons.widgets_rounded,
  Icons.layers_rounded,
  Icons.phone_android_rounded,
];

/// Har bir mavzu uchun bitta test.
final List<Quiz> allQuizzes = [
  for (final t in allTopics)
    Quiz(
      id: t.id,
      number: t.number,
      title: t.title,
      category: t.id,
      colors: _palettes[t.number % _palettes.length],
      icon: _icons[t.number % _icons.length],
    ),
];

// ---- state/app_state.dart ----
/// Butun ilova holati. Telefon xotirasida saqlanadi.
class AppState extends ChangeNotifier {
  AppState._();
  static final AppState instance = AppState._();
  static const _key = 'quiz_state_v1';

  // Sozlamalar
  String userName = 'Alexa';
  String difficulty = 'Easy';
  int dailyGoal = 20;
  int scoreGoal = 80;
  bool premium = false;
  int rating = 0;

  // Statistika
  int totalSeconds = 0;
  int correct = 0;
  int missed = 0;
  int currentStreak = 0;
  int longestStreak = 0;
  int quizzesCompleted = 0;
  int consecutiveDays = 0;
  String lastActiveDate = '';
  String todayDate = '';
  int todayAnswered = 0;
  final Map<String, int> quizProgress = {};

  // ---- Hisoblangan qiymatlar ----
  int get answered => correct + missed;
  double get averageScore => answered == 0 ? 0 : correct / answered;

  int get timePerQuestion {
    switch (difficulty) {
      case 'Hard':
        return 10;
      case 'Medium':
        return 20;
      default:
        return 30;
    }
  }

  int get todayCount =>
      todayDate == _dateKey(DateTime.now()) ? todayAnswered : 0;

  int get streakDays {
    final now = DateTime.now();
    final today = _dateKey(now);
    final yesterday = _dateKey(now.subtract(const Duration(days: 1)));
    return (lastActiveDate == today || lastActiveDate == yesterday)
        ? consecutiveDays
        : 0;
  }

  String get totalTimeText {
    final h = totalSeconds ~/ 3600;
    final m = (totalSeconds % 3600) ~/ 60;
    final s = totalSeconds % 60;
    final mm = m.toString().padLeft(2, '0');
    final ss = s.toString().padLeft(2, '0');
    return h > 0 ? '$h:$mm:$ss' : '$mm:$ss';
  }

  int progressOf(String quizId) => quizProgress[quizId] ?? 0;

  static String _dateKey(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  // ---- Amallar ----
  void registerAnswer(bool isCorrect) {
    final now = DateTime.now();
    final today = _dateKey(now);
    if (todayDate != today) {
      todayDate = today;
      todayAnswered = 0;
    }
    todayAnswered++;

    if (lastActiveDate != today) {
      final yesterday = _dateKey(now.subtract(const Duration(days: 1)));
      consecutiveDays = lastActiveDate == yesterday ? consecutiveDays + 1 : 1;
      lastActiveDate = today;
    }

    if (isCorrect) {
      correct++;
      currentStreak++;
      if (currentStreak > longestStreak) longestStreak = currentStreak;
    } else {
      missed++;
      currentStreak = 0;
    }
    commit();
  }

  /// Bildirishnomasiz (har soniyada chaqiriladi).
  void addSeconds(int s) => totalSeconds += s;

  void setProgress(String quizId, int answeredCount) {
    quizProgress[quizId] = answeredCount;
  }

  void resetQuiz(String quizId) {
    quizProgress[quizId] = 0;
    commit();
  }

  void completeQuiz() {
    quizzesCompleted++;
    commit();
  }

  void setDifficulty(String v) {
    difficulty = v;
    commit();
  }

  void setDailyGoal(int v) {
    dailyGoal = v;
    commit();
  }

  void setScoreGoal(int v) {
    scoreGoal = v;
    commit();
  }

  void setPremium(bool v) {
    premium = v;
    commit();
  }

  void setRating(int v) {
    rating = v;
    commit();
  }

  void setName(String v) {
    userName = v;
    commit();
  }

  void resetProgress() {
    totalSeconds = 0;
    correct = 0;
    missed = 0;
    currentStreak = 0;
    longestStreak = 0;
    quizzesCompleted = 0;
    consecutiveDays = 0;
    lastActiveDate = '';
    todayDate = '';
    todayAnswered = 0;
    quizProgress.clear();
    commit();
  }

  void commit() {
    notifyListeners();
    save();
  }

  // ---- Saqlash / yuklash ----
  Future<void> save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
      _key,
      jsonEncode({
        'userName': userName,
        'difficulty': difficulty,
        'dailyGoal': dailyGoal,
        'scoreGoal': scoreGoal,
        'premium': premium,
        'rating': rating,
        'totalSeconds': totalSeconds,
        'correct': correct,
        'missed': missed,
        'currentStreak': currentStreak,
        'longestStreak': longestStreak,
        'quizzesCompleted': quizzesCompleted,
        'consecutiveDays': consecutiveDays,
        'lastActiveDate': lastActiveDate,
        'todayDate': todayDate,
        'todayAnswered': todayAnswered,
        'quizProgress': quizProgress,
      }),
    );
  }

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) return;
    try {
      final m = jsonDecode(raw) as Map<String, dynamic>;
      int i(String k, int d) => (m[k] as num?)?.toInt() ?? d;
      userName = (m['userName'] as String?) ?? userName;
      difficulty = (m['difficulty'] as String?) ?? difficulty;
      dailyGoal = i('dailyGoal', dailyGoal);
      scoreGoal = i('scoreGoal', scoreGoal);
      premium = (m['premium'] as bool?) ?? false;
      rating = i('rating', 0);
      totalSeconds = i('totalSeconds', 0);
      correct = i('correct', 0);
      missed = i('missed', 0);
      currentStreak = i('currentStreak', 0);
      longestStreak = i('longestStreak', 0);
      quizzesCompleted = i('quizzesCompleted', 0);
      consecutiveDays = i('consecutiveDays', 0);
      lastActiveDate = (m['lastActiveDate'] as String?) ?? '';
      todayDate = (m['todayDate'] as String?) ?? '';
      todayAnswered = i('todayAnswered', 0);
      quizProgress.clear();
      final qp = m['quizProgress'] as Map<String, dynamic>?;
      qp?.forEach((k, v) => quizProgress[k] = (v as num).toInt());
    } catch (_) {
      // buzilgan ma'lumot bo'lsa, standart qiymatlar qoladi
    }
  }
}

// ---- widgets/wavy_header.dart ----
/// Yumaloq pastki burchakli ko'k sarlavha.
class WavyHeader extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;

  const WavyHeader({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.fromLTRB(20, 20, 20, 24),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF9DBBFA), AppColors.header],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
      ),
      child: child,
    );
  }
}

// ---- widgets/round_back_button.dart ----
class RoundBackButton extends StatelessWidget {
  final VoidCallback? onTap;

  const RoundBackButton({super.key, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: const BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.arrow_back, size: 18),
      ),
    );
  }
}

// ---- widgets/section_header.dart ----
class SectionHeader extends StatelessWidget {
  final String title;
  final String? action;
  final VoidCallback? onActionTap;

  const SectionHeader({
    super.key,
    required this.title,
    this.action,
    this.onActionTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: AppColors.textDark,
          ),
        ),
        if (action != null)
          GestureDetector(
            onTap: onActionTap,
            child: Text(
              action!,
              style: const TextStyle(fontSize: 11, color: AppColors.textLight),
            ),
          ),
      ],
    );
  }
}

// ---- widgets/average_score_card.dart ----
class AverageScoreCard extends StatelessWidget {
  final double percent; // 0..1
  final int goal;

  const AverageScoreCard({
    super.key,
    required this.percent,
    required this.goal,
  });

  @override
  Widget build(BuildContext context) {
    final pct = (percent * 100).round();
    final reached = pct >= goal && percent > 0;
    final ringColor = reached ? AppColors.mintDark : AppColors.primary;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFFDCE6FF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(
              Icons.assignment_outlined,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Average score',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textDark,
                  ),
                ),
                Text(
                  'Goal $goal%',
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textLight,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 44,
            height: 44,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 44,
                  height: 44,
                  child: CircularProgressIndicator(
                    value: percent,
                    strokeWidth: 5,
                    backgroundColor: const Color(0xFFDCE6FF),
                    color: ringColor,
                  ),
                ),
                Text(
                  '$pct%',
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---- widgets/mini_stat_card.dart ----
class MiniStatCard extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String label;
  final String value;
  final Color valueColor;
  final VoidCallback? onTap;

  const MiniStatCard({
    super.key,
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.label,
    required this.value,
    required this.valueColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 18, color: iconColor),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  label,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textDark,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                value,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: valueColor,
                ),
              ),
              GestureDetector(
                onTap: onTap,
                child: Container(
                  width: 28,
                  height: 28,
                  decoration: const BoxDecoration(
                    color: Colors.black,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_forward,
                    size: 14,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ---- widgets/total_progress.dart ----
/// Home va Stats ekranlarida umumiy ishlatiladi.
class TotalProgress extends StatelessWidget {
  final VoidCallback? onSeeAll;

  const TotalProgress({super.key, this.onSeeAll});

  @override
  Widget build(BuildContext context) {
    final s = AppState.instance;
    return ListenableBuilder(
      listenable: s,
      builder: (context, _) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(
              title: 'Total progress',
              action: onSeeAll == null ? null : 'see all',
              onActionTap: onSeeAll,
            ),
            const SizedBox(height: 10),
            AverageScoreCard(percent: s.averageScore, goal: s.scoreGoal),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: MiniStatCard(
                    icon: Icons.local_fire_department_outlined,
                    iconBg: AppColors.pink,
                    iconColor: AppColors.pinkDark,
                    label: 'consecutive\ndays',
                    value: '${s.streakDays}',
                    valueColor: AppColors.pinkDark,
                    onTap: onSeeAll,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: MiniStatCard(
                    icon: Icons.check_circle_outline,
                    iconBg: AppColors.mint,
                    iconColor: AppColors.mintDark,
                    label: 'Quiz\ncompleted',
                    value: '${s.quizzesCompleted}',
                    valueColor: AppColors.mintDark,
                    onTap: onSeeAll,
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}

// ---- widgets/quiz_card.dart ----
class QuizCard extends StatelessWidget {
  final Quiz quiz;
  final int total;
  final String status;
  final String buttonLabel;
  final bool locked;
  final VoidCallback onTap;

  const QuizCard({
    super.key,
    required this.quiz,
    required this.total,
    required this.status,
    required this.buttonLabel,
    required this.locked,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 130,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: quiz.colors,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              Icon(quiz.icon, size: 38, color: Colors.white),
              if (locked)
                const Positioned(
                  right: 0,
                  top: 0,
                  child: Icon(
                    Icons.lock_rounded,
                    size: 18,
                    color: Colors.white,
                  ),
                ),
            ],
          ),
          Column(
            children: [
              Text(
                '${quiz.number}-mavzu',
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                quiz.title,
                maxLines: 2,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '$total savol · $status',
                style: const TextStyle(color: Colors.white70, fontSize: 9),
              ),
              const SizedBox(height: 6),
              GestureDetector(
                onTap: onTap,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    buttonLabel,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ---- widgets/setting_tile.dart ----
class SettingTile extends StatelessWidget {
  final String title;
  final String? value;
  final IconData? leadingIcon;
  final Color? background;
  final Color? iconColor;
  final String? subtitle;
  final IconData trailingIcon;
  final VoidCallback? onTap;

  const SettingTile({
    super.key,
    required this.title,
    this.value,
    this.leadingIcon,
    this.background,
    this.iconColor,
    this.subtitle,
    this.trailingIcon = Icons.chevron_right,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: background ?? Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            if (leadingIcon != null) ...[
              Icon(leadingIcon, color: iconColor ?? AppColors.primary),
              const SizedBox(width: 12),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textDark,
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: const TextStyle(
                        fontSize: 10,
                        color: AppColors.textLight,
                      ),
                    ),
                ],
              ),
            ),
            if (value != null)
              Padding(
                padding: const EdgeInsets.only(right: 4),
                child: Text(
                  value!,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textDark,
                  ),
                ),
              ),
            Icon(trailingIcon, size: 18, color: AppColors.textDark),
          ],
        ),
      ),
    );
  }
}

// ---- widgets/custom_bottom_nav.dart ----
class CustomBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const CustomBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const _items = [
    (Icons.home_rounded, 'Home'),
    (Icons.bar_chart_rounded, 'Stats'),
    (Icons.settings_outlined, 'Settings'),
    (Icons.person_outline, 'Profile'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: List.generate(_items.length, (i) {
            final selected = i == currentIndex;
            final color = selected ? AppColors.primary : AppColors.textDark;
            return Expanded(
              child: InkWell(
                onTap: () => onTap(i),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      height: 3,
                      width: 36,
                      decoration: BoxDecoration(
                        color: selected
                            ? AppColors.primary
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Icon(_items[i].$1, size: 22, color: color),
                    const SizedBox(height: 2),
                    Text(
                      _items[i].$2,
                      style: TextStyle(fontSize: 10, color: color),
                    ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

// ---- widgets/premium_sheet.dart ----
/// Premium oynasi. Hozircha DEMO: haqiqiy to'lov ulanmagan.
Future<void> showPremiumSheet(BuildContext context) {
  return showModalBottomSheet(
    context: context,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (ctx) {
      final s = AppState.instance;
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(colors: AppColors.premium),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.workspace_premium_rounded,
                  color: Colors.white,
                  size: 34,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                s.premium ? 'Premium faol' : 'GO premium',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Barcha savollar to\'plamini oching (Dasturlash testi va boshqalar).',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textLight),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.mintDark,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () {
                    s.setPremium(!s.premium);
                    Navigator.pop(ctx);
                  },
                  child: Text(
                    s.premium
                        ? 'Premiumni o\'chirish (demo)'
                        : 'Faollashtirish (demo)',
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

// ---- screens/result_screen.dart ----
class ResultScreen extends StatelessWidget {
  final String title;
  final int correct;
  final int total;
  final void Function(BuildContext) onRetry;

  const ResultScreen({
    super.key,
    required this.title,
    required this.correct,
    required this.total,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final percent = total == 0 ? 0 : (correct / total * 100).round();
    final goal = AppState.instance.scoreGoal;
    final reached = percent >= goal;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            WavyHeader(
              padding: const EdgeInsets.fromLTRB(20, 32, 20, 32),
              child: Column(
                children: [
                  Icon(
                    reached ? Icons.emoji_events_rounded : Icons.flag_rounded,
                    size: 64,
                    color: const Color(0xFFFFD36B),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$percent%',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 44,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  Text(
                    '$correct / $total to\'g\'ri',
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: reached ? AppColors.mint : AppColors.yellow,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Icon(
                      reached
                          ? Icons.check_circle_rounded
                          : Icons.info_outline_rounded,
                      color: reached
                          ? AppColors.mintDark
                          : AppColors.yellowDark,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        reached
                            ? 'Ajoyib! $goal% maqsadingizga erishdingiz.'
                            : 'Maqsad $goal%. Yana urinib ko\'ring!',
                        style: const TextStyle(color: AppColors.textDark),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Spacer(),
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
              child: Column(
                children: [
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: () => onRetry(context),
                      child: const Text('Qayta boshlash'),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Bosh sahifa'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---- screens/quiz_screen.dart ----
class QuizScreen extends StatefulWidget {
  final String title;
  final List<Question> questions;
  final String? quizId;
  final int startIndex;

  const QuizScreen({
    super.key,
    required this.title,
    required this.questions,
    this.quizId,
    this.startIndex = 0,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  final AppState _state = AppState.instance;
  late int _index;
  int _selected = -1;
  bool _answered = false;
  int _remaining = 0;
  int _sessionCorrect = 0;
  Timer? _timer;

  Question get _question => widget.questions[_index];

  @override
  void initState() {
    super.initState();
    _index = widget.startIndex;
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _remaining = _state.timePerQuestion;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      _state.addSeconds(1);
      if (_remaining <= 1) {
        setState(() => _remaining = 0);
        _answer(-1); // vaqt tugadi
      } else {
        setState(() => _remaining--);
      }
    });
  }

  void _answer(int choice) {
    if (_answered) return;
    _timer?.cancel();
    final isCorrect = choice == _question.correct;
    setState(() {
      _selected = choice;
      _answered = true;
      if (isCorrect) _sessionCorrect++;
    });
    if (widget.quizId != null) {
      _state.setProgress(widget.quizId!, _index + 1);
    }
    _state.registerAnswer(isCorrect);
  }

  void _next() {
    if (_index + 1 >= widget.questions.length) {
      _state.completeQuiz();
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ResultScreen(
            title: widget.title,
            correct: _sessionCorrect,
            total: widget.questions.length - widget.startIndex,
            onRetry: _retry,
          ),
        ),
      );
      return;
    }
    setState(() {
      _index++;
      _selected = -1;
      _answered = false;
    });
    _startTimer();
  }

  void _retry(BuildContext ctx) {
    if (widget.quizId != null) _state.resetQuiz(widget.quizId!);
    Navigator.pushReplacement(
      ctx,
      MaterialPageRoute(
        builder: (_) => QuizScreen(
          title: widget.title,
          questions: widget.questions,
          quizId: widget.quizId,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _timer?.cancel();
    Future.microtask(_state.commit); // vaqt va progressni saqlash
    super.dispose();
  }

  Color _optionColor(int i) {
    if (!_answered) return Colors.white;
    if (i == _question.correct) return AppColors.mint;
    if (i == _selected) return AppColors.pink;
    return Colors.white;
  }

  Color _optionBorder(int i) {
    if (!_answered) return Colors.transparent;
    if (i == _question.correct) return AppColors.mintDark;
    if (i == _selected) return AppColors.pinkDark;
    return Colors.transparent;
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.questions.length;
    final lowTime = _remaining <= 5;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            WavyHeader(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
              child: Column(
                children: [
                  Row(
                    children: [
                      RoundBackButton(onTap: () => Navigator.pop(context)),
                      Expanded(
                        child: Text(
                          widget.title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      Container(
                        width: 36,
                        height: 36,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: lowTime ? AppColors.pinkDark : Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          '$_remaining',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            color: lowTime ? Colors.white : AppColors.textDark,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Question ${_index + 1}/$total',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                        ),
                      ),
                      Text(
                        '${_state.difficulty}',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: (_index + (_answered ? 1 : 0)) / total,
                      minHeight: 8,
                      backgroundColor: Colors.white24,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Text(
                      _question.text,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textDark,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  for (int i = 0; i < _question.options.length; i++)
                    GestureDetector(
                      onTap: () => _answer(i),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          color: _optionColor(i),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: _optionBorder(i), width: 2),
                        ),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 12,
                              backgroundColor: const Color(0xFFDCE6FF),
                              child: Text(
                                String.fromCharCode(65 + i),
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                _question.options[i],
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: AppColors.textDark,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: _answered ? _next : null,
                  child: Text(_index + 1 >= total ? 'Finish' : 'Next'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---- screens/quiz_launcher.dart ----
void startDailyQuiz(BuildContext context) {
  final s = AppState.instance;
  final all = List<Question>.of(QuestionBank.all)..shuffle();
  final count = min(s.dailyGoal, all.length);
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) =>
          QuizScreen(title: 'Daily quiz', questions: all.take(count).toList()),
    ),
  );
}

void startTopicQuiz(BuildContext context, Quiz quiz) {
  final s = AppState.instance;
  if (quiz.premium && !s.premium) {
    showPremiumSheet(context);
    return;
  }
  final questions = QuestionBank.byCategory(quiz.category);
  var start = s.progressOf(quiz.id);
  if (start >= questions.length) {
    start = 0;
    s.resetQuiz(quiz.id);
  }
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => QuizScreen(
        title: '${quiz.number}. ${quiz.title}',
        questions: questions,
        quizId: quiz.id,
        startIndex: start,
      ),
    ),
  );
}

// ---- screens/topics_screen.dart ----
/// Barcha mavzular ro'yxati.
class TopicsScreen extends StatelessWidget {
  const TopicsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final s = AppState.instance;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            WavyHeader(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
              child: Row(
                children: [
                  RoundBackButton(onTap: () => Navigator.pop(context)),
                  const Expanded(
                    child: Text(
                      'ALL TOPICS',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: 36),
                ],
              ),
            ),
            Expanded(
              child: ListenableBuilder(
                listenable: s,
                builder: (context, _) {
                  return ListView.separated(
                    padding: const EdgeInsets.all(20),
                    itemCount: allQuizzes.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (_, i) {
                      final quiz = allQuizzes[i];
                      final total = QuestionBank.byCategory(quiz.category)
                          .length;
                      final p = s.progressOf(quiz.id);
                      final done = p >= total;
                      final label = p == 0
                          ? 'start'
                          : (done ? 'restart' : 'continue');
                      return GestureDetector(
                        onTap: () => startTopicQuiz(context, quiz),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 44,
                                height: 44,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(colors: quiz.colors),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  '${quiz.number}',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      quiz.title,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.textDark,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      '$total savol · ${done ? "tugatilgan" : "$p ta javob berilgan"}',
                                      style: const TextStyle(
                                        fontSize: 11,
                                        color: AppColors.textLight,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(6),
                                      child: LinearProgressIndicator(
                                        value: total == 0 ? 0 : p / total,
                                        minHeight: 5,
                                        backgroundColor: const Color(
                                          0xFFDCE6FF,
                                        ),
                                        color: done
                                            ? AppColors.mintDark
                                            : AppColors.primary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 12),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primary,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  label,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---- screens/home_screen.dart ----
class HomeScreen extends StatelessWidget {
  final ValueChanged<int> onNavigate;

  const HomeScreen({super.key, required this.onNavigate});

  String _greeting() {
    final h = DateTime.now().hour;
    if (h < 12) return 'Good morning';
    if (h < 18) return 'Good afternoon';
    return 'Good evening';
  }

  @override
  Widget build(BuildContext context) {
    final s = AppState.instance;
    return ListenableBuilder(
      listenable: s,
      builder: (context, _) {
        final dailyCount = min(s.dailyGoal, QuestionBank.all.length);
        return SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WavyHeader(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                _greeting(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                ),
                              ),
                              Text(
                                '${s.userName} !',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          GestureDetector(
                            onTap: () => onNavigate(3),
                            child: CircleAvatar(
                              radius: 20,
                              backgroundColor: Colors.white,
                              child: Text(
                                s.userName.isEmpty
                                    ? '?'
                                    : s.userName[0].toUpperCase(),
                                style: const TextStyle(
                                  color: AppColors.primary,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 18,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _DailyQuizCard(
                        count: dailyCount,
                        today: s.todayCount,
                        goal: s.dailyGoal,
                        onTap: () => startDailyQuiz(context),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: SectionHeader(
                    title: 'Your quizzes',
                    action: 'see all',
                    onActionTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const TopicsScreen()),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  height: 190,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    scrollDirection: Axis.horizontal,
                    itemCount: allQuizzes.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (_, i) {
                      final quiz = allQuizzes[i];
                      final total = QuestionBank.byCategory(quiz.category)
                          .length;
                      final p = s.progressOf(quiz.id);
                      final locked = quiz.premium && !s.premium;
                      String status;
                      String button;
                      if (locked) {
                        status = 'premium';
                        button = 'unlock';
                      } else if (p == 0) {
                        status = 'not started';
                        button = 'start';
                      } else if (p >= total) {
                        status = 'completed';
                        button = 'restart';
                      } else {
                        status = '$p completed';
                        button = 'continue';
                      }
                      return QuizCard(
                        quiz: quiz,
                        total: total,
                        status: status,
                        buttonLabel: button,
                        locked: locked,
                        onTap: () => startTopicQuiz(context, quiz),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                  child: TotalProgress(onSeeAll: () => onNavigate(1)),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _DailyQuizCard extends StatelessWidget {
  final int count;
  final int today;
  final int goal;
  final VoidCallback onTap;

  const _DailyQuizCard({
    required this.count,
    required this.today,
    required this.goal,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFFF8E9E), Color(0xFFFF5A74)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          children: [
            Container(
              width: 70,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.25),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.quiz_rounded,
                size: 44,
                color: Colors.white,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Daily quiz',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$count questions',
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                  Text(
                    'Today: $today/$goal',
                    style: const TextStyle(color: Colors.white70, fontSize: 11),
                  ),
                ],
              ),
            ),
            Container(
              width: 38,
              height: 38,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.arrow_forward, size: 20),
            ),
          ],
        ),
      ),
    );
  }
}

// ---- screens/stats_screen.dart ----
class StatsScreen extends StatelessWidget {
  final VoidCallback onBack;

  const StatsScreen({super.key, required this.onBack});

  @override
  Widget build(BuildContext context) {
    final s = AppState.instance;
    return ListenableBuilder(
      listenable: s,
      builder: (context, _) {
        return SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            child: Column(
              children: [
                WavyHeader(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                  child: Column(
                    children: [
                      Align(
                        alignment: Alignment.centerLeft,
                        child: RoundBackButton(onTap: onBack),
                      ),
                      const Icon(
                        Icons.pie_chart_rounded,
                        size: 64,
                        color: Color(0xFFFFB86B),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'YOUR STATS',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const Text(
                        'all time stats',
                        style: TextStyle(color: Colors.white70, fontSize: 11),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              children: [
                                _StatTile(
                                  icon: Icons.timer_outlined,
                                  label: 'Total time',
                                  value: s.totalTimeText,
                                  bg: AppColors.mint,
                                  color: AppColors.mintDark,
                                  height: 120,
                                ),
                                const SizedBox(height: 10),
                                _StatTile(
                                  icon: Icons.close_rounded,
                                  label: 'Missed questions',
                                  value: '${s.missed}',
                                  bg: AppColors.yellow,
                                  color: AppColors.yellowDark,
                                  height: 120,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 24),
                              child: Column(
                                children: [
                                  _StatTile(
                                    icon: Icons.show_chart_rounded,
                                    label: 'Longest streak',
                                    value: '${s.longestStreak}',
                                    bg: AppColors.pink,
                                    color: AppColors.pinkDark,
                                    height: 100,
                                  ),
                                  const SizedBox(height: 10),
                                  _StatTile(
                                    icon: Icons.check_circle_rounded,
                                    label: 'Correct answers',
                                    value: '${s.correct}',
                                    bg: AppColors.lavender,
                                    color: AppColors.indigo,
                                    height: 130,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Padding(
                  padding: EdgeInsets.fromLTRB(20, 16, 20, 20),
                  child: TotalProgress(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _StatTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color bg;
  final Color color;
  final double height;

  const _StatTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.bg,
    required this.color,
    required this.height,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            child: Icon(icon, size: 18, color: Colors.white),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 11, color: AppColors.textDark),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

// ---- screens/settings_screen.dart ----
class SettingsScreen extends StatelessWidget {
  final VoidCallback onBack;

  const SettingsScreen({super.key, required this.onBack});

  static const _shareText =
      'Quiz App - bilimingizni sinab ko\'ring! https://play.google.com/store/apps/details?id=com.example.quiz_app';

  Future<void> _pick<T>(
    BuildContext context, {
    required String title,
    required List<T> values,
    required T current,
    required String Function(T) label,
    String Function(T)? hint,
    required ValueChanged<T> onSelected,
  }) async {
    final result = await showModalBottomSheet<T>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            for (final v in values)
              ListTile(
                title: Text(label(v)),
                subtitle: hint == null ? null : Text(hint(v)),
                trailing: v == current
                    ? const Icon(Icons.check, color: AppColors.primary)
                    : null,
                onTap: () => Navigator.pop(ctx, v),
              ),
          ],
        ),
      ),
    );
    if (result != null) onSelected(result);
  }

  Future<void> _rate(BuildContext context) async {
    final s = AppState.instance;
    int stars = s.rating;
    final result = await showDialog<int>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Rate us'),
          content: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (int i = 1; i <= 5; i++)
                IconButton(
                  onPressed: () => setLocal(() => stars = i),
                  icon: Icon(
                    i <= stars ? Icons.star_rounded : Icons.star_border_rounded,
                    color: AppColors.yellowDark,
                    size: 32,
                  ),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Bekor qilish'),
            ),
            TextButton(
              onPressed: stars == 0 ? null : () => Navigator.pop(ctx, stars),
              child: const Text('Yuborish'),
            ),
          ],
        ),
      ),
    );
    if (result != null) {
      s.setRating(result);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Rahmat! Bahoyingiz: $result/5')),
        );
      }
    }
  }

  Future<void> _share(BuildContext context) async {
    await Clipboard.setData(const ClipboardData(text: _shareText));
    if (context.mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Havola nusxalandi')));
    }
  }

  Future<void> _confirmReset(BuildContext context) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Reset progress'),
        content: const Text("Barcha natijalar o'chiriladi. Davom etasizmi?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Bekor qilish'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Ha'),
          ),
        ],
      ),
    );
    if (ok == true) {
      AppState.instance.resetProgress();
      if (context.mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(const SnackBar(content: Text('Progress tozalandi')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final s = AppState.instance;
    return ListenableBuilder(
      listenable: s,
      builder: (context, _) {
        return SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WavyHeader(
                  child: Column(
                    children: [
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
                            child: RoundBackButton(onTap: onBack),
                          ),
                          const Text(
                            'SETTINGS',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      GestureDetector(
                        onTap: () => showPremiumSheet(context),
                        child: Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: AppColors.premium,
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      s.premium
                                          ? 'all questions unlocked'
                                          : 'unlock all questions',
                                      style: const TextStyle(
                                        color: Colors.white70,
                                        fontSize: 11,
                                      ),
                                    ),
                                    Text(
                                      s.premium
                                          ? 'Premium active'
                                          : 'GO premium',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 20,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                width: 38,
                                height: 38,
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.arrow_forward,
                                  size: 20,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const _Label('Study setting'),
                      SettingTile(
                        title: 'Difficulty',
                        value: s.difficulty,
                        onTap: () => _pick<String>(
                          context,
                          title: 'Difficulty',
                          values: const ['Easy', 'Medium', 'Hard'],
                          current: s.difficulty,
                          label: (v) => v,
                          hint: (v) => v == 'Easy'
                              ? 'Har savolga 30 soniya'
                              : v == 'Medium'
                              ? 'Har savolga 20 soniya'
                              : 'Har savolga 10 soniya',
                          onSelected: s.setDifficulty,
                        ),
                      ),
                      SettingTile(
                        title: 'Daily Goal',
                        value: '${s.dailyGoal} qus',
                        onTap: () => _pick<int>(
                          context,
                          title: 'Daily Goal',
                          values: const [10, 20, 30, 50],
                          current: s.dailyGoal,
                          label: (v) => '$v qus',
                          onSelected: s.setDailyGoal,
                        ),
                      ),
                      SettingTile(
                        title: 'Score Goal',
                        value: '${s.scoreGoal}%',
                        onTap: () => _pick<int>(
                          context,
                          title: 'Score Goal',
                          values: const [60, 70, 80, 90],
                          current: s.scoreGoal,
                          label: (v) => '$v%',
                          onSelected: s.setScoreGoal,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const _Label('community'),
                      SettingTile(
                        title: 'Rate us',
                        subtitle: s.rating == 0
                            ? 'your rating help us to improve!'
                            : 'Sizning bahoyingiz: ${s.rating}/5',
                        leadingIcon: Icons.star_rounded,
                        iconColor: AppColors.yellowDark,
                        background: AppColors.yellow,
                        onTap: () => _rate(context),
                      ),
                      SettingTile(
                        title: 'Share',
                        subtitle: 'Link to app store',
                        leadingIcon: Icons.send_rounded,
                        iconColor: AppColors.indigo,
                        background: AppColors.lavender,
                        onTap: () => _share(context),
                      ),
                      const SizedBox(height: 8),
                      const _Label('Exam'),
                      SettingTile(
                        title: 'Reset progress',
                        trailingIcon: Icons.refresh,
                        onTap: () => _confirmReset(context),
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
}

class _Label extends StatelessWidget {
  final String text;
  const _Label(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: AppColors.textDark,
        ),
      ),
    );
  }
}

// ---- screens/profile_screen.dart ----
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _editName(BuildContext context) async {
    final s = AppState.instance;
    final controller = TextEditingController(text: s.userName);
    final result = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Ismni o\'zgartirish'),
        content: TextField(
          controller: controller,
          autofocus: true,
          maxLength: 20,
          decoration: const InputDecoration(hintText: 'Ismingiz'),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Bekor qilish'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, controller.text.trim()),
            child: const Text('Saqlash'),
          ),
        ],
      ),
    );
    if (result != null && result.isNotEmpty) s.setName(result);
  }

  @override
  Widget build(BuildContext context) {
    final s = AppState.instance;
    return ListenableBuilder(
      listenable: s,
      builder: (context, _) {
        final accuracy = (s.averageScore * 100).round();
        return SafeArea(
          bottom: false,
          child: SingleChildScrollView(
            child: Column(
              children: [
                WavyHeader(
                  padding: const EdgeInsets.fromLTRB(20, 32, 20, 32),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 44,
                        backgroundColor: Colors.white,
                        child: Text(
                          s.userName.isEmpty
                              ? '?'
                              : s.userName[0].toUpperCase(),
                          style: const TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.w800,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            s.userName,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(width: 6),
                          GestureDetector(
                            onTap: () => _editName(context),
                            child: const Icon(
                              Icons.edit_rounded,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        s.premium ? 'Premium' : 'Free plan',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      _InfoRow(
                        Icons.quiz_rounded,
                        'Javob berilgan savollar',
                        '${s.answered}',
                      ),
                      _InfoRow(
                        Icons.check_circle_rounded,
                        "To'g'ri javoblar",
                        '${s.correct}',
                      ),
                      _InfoRow(Icons.percent_rounded, 'Aniqlik', '$accuracy%'),
                      _InfoRow(
                        Icons.emoji_events_rounded,
                        'Tugatilgan testlar',
                        '${s.quizzesCompleted}',
                      ),
                      _InfoRow(
                        Icons.local_fire_department_rounded,
                        'Ketma-ket kunlar',
                        '${s.streakDays}',
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: () => showPremiumSheet(context),
                          icon: const Icon(Icons.workspace_premium_rounded),
                          label: Text(
                            s.premium
                                ? 'Premium boshqaruvi'
                                : 'Premiumga o\'tish',
                          ),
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
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow(this.icon, this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontSize: 13, color: AppColors.textDark),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
              color: AppColors.textDark,
            ),
          ),
        ],
      ),
    );
  }
}

// ---- screens/main_shell.dart ----
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  void _go(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(onNavigate: _go),
      StatsScreen(onBack: () => _go(0)),
      SettingsScreen(onBack: () => _go(0)),
      const ProfileScreen(),
    ];
    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: CustomBottomNav(currentIndex: _index, onTap: _go),
    );
  }
}

// ---- main.dart ----
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppState.instance.load();
  runApp(const QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quiz App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        fontFamily: 'Roboto',
      ),
      home: const MainShell(),
    );
  }
}

import '../models/module_model.dart';
import '../models/topic_model.dart';
import '../models/question_model.dart';

final List<QuizModule> appModules = [
  // ==================== 1-MODUL ====================
  QuizModule(
    id: 'mod_1',
    title: '1-Modul',
    topics: [
      Topic(
        id: 'm1_t31',
        title: '31-mavzu. Flutterga kirish',
        questions: [
          Question(
            text: 'Flutter karkasi qaysi kompaniya tomonidan ishlab chiqilgan?',
            options: ['Apple', 'Microsoft', 'Google', 'Facebook'],
            correctIndex: 2,
          ),
        ],
      ),
      Topic(
        id: 'm1_t32',
        title: '32-mavzu. Basic widget I',
        questions: [
          Question(
            text: 'Ekran matnini ko\'rsatish uchun qaysi widget ishlatiladi?',
            options: ['Container', 'Text', 'Row', 'Column'],
            correctIndex: 1,
          ),
        ],
      ),
      Topic(
        id: 'm1_t33',
        title: '33-mavzu. Basic Widgets II',
        questions: [
          Question(
            text: 'O\'lcham va orqa fon berish uchun universal widget qaysi?',
            options: ['SizedBox', 'Container', 'Padding', 'Align'],
            correctIndex: 1,
          ),
        ],
      ),
      Topic(
        id: 'm1_t34',
        title: '34-mavzu. Basic Widgets III',
        questions: [
          Question(
            text: 'Rasmlarni ko\'rsatish uchun qaysi widget ishlatiladi?',
            options: ['Icon', 'Image', 'Picture', 'Asset'],
            correctIndex: 1,
          ),
        ],
      ),
      Topic(
        id: 'm1_t35',
        title: '35-mavzu. Basic Widgets IV',
        questions: [
          Question(
            text: 'Vidjetlarni ustma-ust joylashtirish uchun qaysi widget ishlatiladi?',
            options: ['Column', 'Row', 'Stack', 'GridView'],
            correctIndex: 2,
          ),
        ],
      ),
      Topic(
        id: 'm1_t36',
        title: '36-mavzu. ListView and GridView',
        questions: [
          Question(
            text: 'Ro\'yxat ko\'rinishida elementlarni chiqarish uchun qaysi widget mos keladi?',
            options: ['ListView', 'Stack', 'Center', 'Padding'],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm1_t37',
        title: '37-mavzu. Loyiha',
        questions: [
          Question(
            text:
                'Flutter loyihasining barcha resurslari qaysi faylda beriladi?',
            options: [
              'main.dart',
              'pubspec.yaml',
              'build.gradle',
              'AndroidManifest.xml',
            ],
            correctIndex: 1,
          ),
        ],
      ),
      Topic(
        id: 'm1_t38',
        title: '38-mavzu. Navigation',
        questions: [
          Question(
            text: 'Yangi ekranga o\'tish uchun Navigator klassining qaysi metodidan foydalaniladi?',
            options: [
              'Navigator.push',
              'Navigator.pop',
              'Navigator.open',
              'Navigator.goto',
            ],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm1_t39',
        title: '39-mavzu. Basic Widgets V',
        questions: [
          Question(
            text: 'Bosish hodisasini ushlash uchun qaysi widget ishlatiladi?',
            options: ['GestureDetector', 'Padding', 'Center', 'SizedBox'],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm1_t40',
        title: '40-mavzu. Basic widget VI',
        questions: [
          Question(
            text: 'Scaffold widgetining asosiy vazifasi nima?',
            options: [
              'Ekran skeletini (AppBar, Body) berish',
              'Faqat rang berish',
              'Internetga ulanish',
              'Ma\'lumot saqlash',
            ],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm1_t41',
        title: '41-mavzu. Basic widget VII',
        questions: [
          Question(
            text: 'Qurilma kesimlaridan saqlanish uchun qaysi widget ishlatiladi?',
            options: ['SafeArea', 'Padding', 'Margin', 'Container'],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm1_t42',
        title: '42-mavzu. Basic widgets VIII',
        questions: [
          Question(
            text: 'Material dizayndagi oddiy tugma qanday ataladi?',
            options: [
              'ElevatedButton',
              'ContainerButton',
              'ClickWidget',
              'TouchButton',
            ],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm1_t43',
        title: '43-mavzu. Basic widget IX',
        questions: [
          Question(
            text: 'Dialog oynasini chiqarish uchun qaysi funksiya chaqiriladi?',
            options: ['showDialog', 'openDialog', 'createDialog', 'pushDialog'],
            correctIndex: 0,
          ),
        ],
      ),
    ],
  ),

  // ==================== 2-MODUL ====================
  QuizModule(
    id: 'mod_2',
    title: '2-Modul',
    topics: [
      Topic(
        id: 'm2_t44',
        title: '44-mavzu. Typography',
        questions: [
          Question(
            text: 'Text widget stili qaysi obyekt orqali beriladi?',
            options: ['TextStyle', 'BoxDecoration', 'Padding', 'Theme'],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm2_t45',
        title: '45-mavzu. Form va OTP',
        questions: [
          Question(
            text: 'Form ma\'lumotlarini tekshirish uchun qaysi kalit ishlatiladi?',
            options: ['GlobalKey<FormState>', 'Key', 'UniqueKey', 'ValueKey'],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm2_t46',
        title: '46-mavzu. Gestures and Transform',
        questions: [
          Question(
            text: 'Vidjetlarni aylantirish yoki kattalashtirish uchun nima ishlatiladi?',
            options: ['Transform', 'Rotate', 'Scale', 'Container'],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm2_t47',
        title: '47-mavzu. Drag and Drop, Swipe to ...',
        questions: [
          Question(
            text: 'Elementni surib o\'chirish uchun qaysi widget ishlatiladi?',
            options: ['Dismissible', 'Draggable', 'DragTarget', 'Swipe'],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm2_t48',
        title: '48-mavzu. Slivers I',
        questions: [
          Question(
            text: 'Custom scroll effektlari yaratishda nimadan foydalaniladi?',
            options: [
              'CustomScrollView va Slivers',
              'ListView',
              'Column',
              'SingleChildScrollView',
            ],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm2_t49',
        title: '49-mavzu. Slivers II',
        questions: [
          Question(
            text: 'SliverAppBar qayerda ishlatiladi?',
            options: [
              'CustomScrollView ichida',
              'Column ichida',
              'Row ichida',
              'Stack ichida',
            ],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm2_t50',
        title: '50-mavzu. Graphics Essentials I',
        questions: [
          Question(
            text: 'Ekran bo\'ylab istalgan shaklni chizish uchun qaysi widget va klass ishlatiladi?',
            options: [
              'CustomPaint va CustomPainter',
              'CanvasWidget',
              'DrawBox',
              'GraphicView',
            ],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm2_t51',
        title: '51-mavzu. Graphics Essentials II',
        questions: [
          Question(
            text: 'Canvas da chizish quroli stili qaysi klass orqali beriladi?',
            options: ['Paint', 'Color', 'Style', 'Brush'],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm2_t52',
        title: '52-mavzu. Animation I',
        questions: [
          Question(
            text: 'Flutterda eng oddiy va tayyor animatsiyali widgetlar qanday boshlanadi?',
            options: [
              'Animated...',
              'Implicit...',
              'Explicit...',
              'Transition...',
            ],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm2_t53',
        title: '53-mavzu. Animation II',
        questions: [
          Question(
            text: 'Murakkab animatsiyalarni boshqarish uchun nima ishlatiladi?',
            options: ['AnimationController', 'Timer', 'Future', 'Stream'],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm2_t54',
        title: '54-mavzu. Widget anatomy',
        questions: [
          Question(
            text: 'Flutterda Element va RenderObject nima vazifani bajaradi?',
            options: [
              'Vidjetlarni daraxt simon boshqaradi va ekranga chizadi',
              'Faqat rang beradi',
              'Ma\'lumot saqlaydi',
              'Internetga ulanadi',
            ],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm2_t55',
        title: '55-mavzu. Key and BuildContext',
        questions: [
          Question(
            text: 'BuildContext nima?',
            options: [
              'Vidjetning vidjetlar daraxtidagi o\'rnini belgilovchi havola',
              'Rang beruvchi klass',
              'Faqat matn saqlovchi obyekt',
              'Navigatsiya fayli',
            ],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm2_t56',
        title: '56-mavzu. State Management',
        questions: [
          Question(
            text: 'State management (holatni boshqarish) nega kerak?',
            options: [
              'Ilova holatini va ma\'lumotlar oqimini tartibli boshqarish uchun',
              'Dizaynni chiroyli qilish uchun',
              'Rasmlarni yuklash uchun',
              'Faqat xatoni ushlash uchun',
            ],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm2_t57',
        title: '57-mavzu. State Management II',
        questions: [
          Question(
            text: 'setState() funksiyasining kamchiligi nimada?',
            options: [
              'Butun vidjet daraxtini qayta build qilishi mumkini',
              'Juda sekin ishlashi',
              'Xatolik berishi',
              'Xotirani toldirishi',
            ],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm2_t58',
        title: '58-mavzu. Provider I',
        questions: [
          Question(
            text: 'Provider kutubxonasida ozgarishni xabar qilish uchun qaysi mixin ishlatiladi?',
            options: [
              'ChangeNotifier',
              'StateNotifier',
              'ProviderMixin',
              'DataNotifier',
            ],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm2_t59',
        title: '59-mavzu. MultiProvider',
        questions: [
          Question(
            text: 'Bir nechta Providerlarni bitta joyda elon qilish uchun qaysi widget ishlatiladi?',
            options: [
              'MultiProvider',
              'ProviderList',
              'AllProviders',
              'GroupProvider',
            ],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm2_t60',
        title: '60-mavzu. LOYIHA',
        questions: [
          Question(
            text: 'Amaliy loyihada State Management va UI qanday boglanadi?',
            options: [
              'Provider / Consumer orqali',
              'Faqat setState bilan',
              'Global ozgaruvchilar bilan',
              'Statik funksiyalar bilan',
            ],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm2_t61',
        title: '61-mavzu. LOYIHA',
        questions: [
          Question(
            text:
                'Amaliy loyihani arxitekturaga bolish qanday afzallik beradi?',
            options: [
              'Kodni oqish, testlash va saqlash osonlashadi',
              'Ilova hajmi kichiklashadi',
              'Tezroq yuklanadi',
              'Dizayn ozgaradi',
            ],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm2_t62',
        title: '62-mavzu. Testing',
        questions: [
          Question(
            text: 'Flutterda qanday test turlari bor?',
            options: [
              'Unit, Widget va Integration testlar',
              'Faqat UI test',
              'Faqat Unit test',
              'Manual test',
            ],
            correctIndex: 0,
          ),
        ],
      ),
    ],
  ),

  // ==================== 3-MODUL ====================
  QuizModule(
    id: 'mod_3',
    title: '3-Modul',
    topics: [
      Topic(
        id: 'm3_t63',
        title: '63-mavzu. Theme',
        questions: [
          Question(
            text:
                'Mavzularni (Dark/Light) o\'zgartirish uchun nima ishlatiladi?',
            options: ['ThemeData', 'ColorData', 'StyleData', 'AppTheme'],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm3_t65',
        title: '65-mavzu. Localization',
        questions: [
          Question(
            text: 'Ilovani ko\'p tilli qilish nima deyiladi?',
            options: [
              'Localization (L10n)',
              'Translation',
              'MultiLanguage',
              'Globalizing',
            ],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm3_t66',
        title: '66-mavzu. Declarative Navigation',
        questions: [
          Question(
            text: 'Flutterda deklarativ navigatsiya (Navigator 2.0 / go_router) nima uchun kerak?',
            options: [
              'Web va murakkab URL va marshrutlarni boshqarish uchun',
              'Faqat dizayn uchun',
              'Tezroq ishlash uchun',
              'Rasm yuklash uchun',
            ],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm3_t67',
        title: '67-mavzu. Shared Preferences',
        questions: [
          Question(
            text: 'Shared Preferences qanday ma\'lumotlarni saqlashga mo\'ljallangan?',
            options: [
              'Kichik kalit-qiymat (Key-Value) juftliklarini',
              'Katta video fayllarni',
              'Rasmlarni',
              'Faqat SQL jadvallarni',
            ],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm3_t68',
        title: '68-mavzu. SQLite',
        questions: [
          Question(
            text: 'SQLite bu nima?',
            options: [
              'Lokal Relyatsion Ma\'lumotlar Bazasi',
              'Network API',
              'Widget',
              'State Manager',
            ],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm3_t_perm',
        title: 'Permissions',
        questions: [
          Question(
            text: 'Qurilma imkoniyatlariga (Kamera, Geolokatsiya) ruxsat so\'rash nima deyiladi?',
            options: ['Permissions', 'Rules', 'Services', 'Access'],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm3_t_cam',
        title: 'Kamera va Galereya',
        questions: [
          Question(
            text: 'Kamera va Galereyadan rasm tanlash uchun mashhur qaysi paket ishlatiladi?',
            options: [
              'image_picker',
              'camera_view',
              'gallery_saver',
              'file_picker',
            ],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm3_t69',
        title: '69-mavzu. API bilan ishlash',
        questions: [
          Question(
            text: 'HTTP so\'rovlarini yuborish uchun standart qaysi paket ishlatiladi?',
            options: ['http', 'dio', 'fetch', 'network'],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm3_t70',
        title: '70-mavzu. API bilan ishlash II',
        questions: [
          Question(
            text: 'Serverdan kelgan JSON ma\'lumotni Dart obyektiga o\'girish nima deyiladi?',
            options: [
              'Deserialization (jsonDecode)',
              'Serialization',
              'Encoding',
              'Compiling',
            ],
            correctIndex: 0,
          ),
        ],
      ),
    ],
  ),

  // ==================== 4-MODUL ====================
  QuizModule(
    id: 'mod_4',
    title: '4-Modul',
    topics: [
      Topic(
        id: 'm4_t71',
        title: '71-mavzu. Notifications',
        questions: [
          Question(
            text: 'Push bildirishnomalar qaysi maqsadda ishlatiladi?',
            options: [
              'Foydalanuvchini ogohlantirish',
              'Dizayn uchun',
              'Animatsiya',
              'Fayl saqlash',
            ],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm4_t_supa',
        title: 'Supabase',
        questions: [
          Question(
            text: 'Supabase bu nima?',
            options: [
              'Open-source Firebase muqobili (BaaS)',
              'Dasturlash tili',
              'Widgetlar to\'plami',
              'Flutter kutubxonasi',
            ],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm4_t_gmap',
        title: 'Google map',
        questions: [
          Question(
            text: 'Flutterda Google Xaritalarini ko\'rsatish uchun qaysi paket ishlatiladi?',
            options: [
              'google_maps_flutter',
              'flutter_map',
              'map_view',
              'location_map',
            ],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm4_t72',
        title: '72-mavzu. Dio bilan API integratsiyasi',
        questions: [
          Question(
            text: 'Dio kutubxonasining oddiy http paketidan qanday afzalligi bor?',
            options: [
              'Interceptors, Global configuration va FormData qo\'llab-quvvatlashi',
              'Faqat tezroq ishlashi',
              'Kichikroq hajmi',
              'Dizayn berishi',
            ],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm4_t73',
        title: '73-mavzu. BLoC - State Management',
        questions: [
          Question(
            text: 'BLoC pattern qanday tushunchalarga asoslanadi?',
            options: [
              'Events, States va Streams',
              'setState va Callbacks',
              'Getters va Setters',
              'Future va async',
            ],
            correctIndex: 0,
          ),
        ],
      ),
      Topic(
        id: 'm4_t_fire',
        title: 'Firebase',
        questions: [
          Question(
            text: 'Firebase bulutli xizmati nimani taqdim etadi?',
            options: [
              'Authentication, Firestore, Analytics va Cloud Messaging',
              'Faqat SQL baza',
              'Faqat UI komponentlar',
              'Flutter kodini avto-yozish',
            ],
            correctIndex: 0,
          ),
        ],
      ),
    ],
  ), // 4-modulning yopilish qavsi
]; // <-- ENG OXIRIDA SHU KVADRAT QAVS VA NUQTA-VERGUL BO'LISHI SHART!

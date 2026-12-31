# Flutter Quiz

Flutter va Dart bo‘yicha o‘zbekcha mashqlar. 38 mavzu, 535 savol, kunlik aralash test va vaqtli savollar mavjud. Har bir javobdan keyin natija qurilmada saqlanadi.

## Ishga tushirish

Dart 3.13.4 yoki unga mos yangiroq 3.x versiyali Flutter SDK kerak.

```sh
flutter pub get
flutter test
flutter analyze
flutter run
```

## Kod bo‘yicha yo‘l

- [Savollar](lib/data/question_bank.dart) ichida mavzu identifikatori barqaror va noyob bo‘lishi kerak. To‘g‘ri variant indeksi noldan boshlanadi.
- [Ilova holati](lib/state/app_state.dart) javoblar, kunlik maqsad va mavzu bo‘yicha davom etish nuqtasini boshqaradi. Eski quiz_state_v1 kaliti saqlangan.
- [Asosiy ekranlar](lib/main.dart) mavzuni tanlash, savolga javob berish va natijadan qayta boshlashni boshqaradi.
- [Testlar](test/quiz_test.dart) javob indekslari, buzilgan saqlash ma’lumoti va natijadan qayta boshlashni tekshiradi.

Bir savolga Easy rejimida 30, Medium rejimida 20, Hard rejimida 10 soniya ajratiladi. Vaqt tugashi xato javob hisoblanadi. Mavzu davom ettirilganda yakuniy foiz shu urinishda ko‘rilgan savollar bo‘yicha hisoblanadi.

Natijalar SharedPreferences orqali faqat shu qurilmada saqlanadi. Bulutli sinxronlash yo‘q. Ilova ma’lumotlarini tozalash natijalarni ham o‘chiradi.

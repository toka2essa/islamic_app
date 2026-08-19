import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import '../models/app_model.dart';

class AppLocalDataFallback {
  // --- 99 Names of Allah ---
  static final List<AllahNameModel> allahNames = const [
    AllahNameModel(
      number: 1,
      arabic: 'الله',
      english: 'Allah',
      meaning: 'الإله الحق الخالق لكل شيء والمستحق للعبادة وحده',
      transliteration: 'Allah',
    ),
    AllahNameModel(
      number: 2,
      arabic: 'الرَّحْمَنُ',
      english: 'Ar-Rahman',
      meaning: 'الذي شملت رحمته جميع الخلائق في الدنيا والآخرة',
      transliteration: 'Ar-Rahmaan',
    ),
    AllahNameModel(
      number: 3,
      arabic: 'الرَّحِيمُ',
      english: 'Ar-Raheem',
      meaning: 'الذي يرحم عباده المؤمنين رحمة خاصة',
      transliteration: 'Ar-Raheem',
    ),
    AllahNameModel(
      number: 4,
      arabic: 'الْمَلِكُ',
      english: 'Al-Malik',
      meaning: 'صاحب الملك والمتصرف فيه بلا منازع ولا مشارك',
      transliteration: 'Al-Malik',
    ),
    AllahNameModel(
      number: 5,
      arabic: 'الْقُدُّوسُ',
      english: 'Al-Quddus',
      meaning: 'المنزه عن كل عيب ونقص والظاهر من كل آفة',
      transliteration: 'Al-Quddus',
    ),
    AllahNameModel(
      number: 6,
      arabic: 'السَّلاَمُ',
      english: 'As-Salam',
      meaning: 'الذي سلم من كل عيب، وناشر السلام والآمان للخلائق',
      transliteration: 'As-Salam',
    ),
    AllahNameModel(
      number: 7,
      arabic: 'الْمُؤْمِنُ',
      english: 'Al-Mu\'min',
      meaning: 'الذي صدق عباده وعده وآمنهم من الخوف والظلم',
      transliteration: 'Al-Mu\'min',
    ),
    AllahNameModel(
      number: 8,
      arabic: 'الْمُهَيْمِنُ',
      english: 'Al-Muhaymin',
      meaning: 'الرقيب الحافظ والمهيمن على كل صغيرة وكبيرة',
      transliteration: 'Al-Muhaymin',
    ),
    AllahNameModel(
      number: 9,
      arabic: 'الْعَزِيزُ',
      english: 'Al-Aziz',
      meaning: 'القوي الذي لا يُغلب ولا يرام جنابه والغالب على أمره',
      transliteration: 'Al-Aziz',
    ),
    AllahNameModel(
      number: 10,
      arabic: 'الْجَبَّارُ',
      english: 'Al-Jabbar',
      meaning: 'الذي يجبر الكسير ويقهر القوي وينفذ أمره في خلقه',
      transliteration: 'Al-Jabbar',
    ),
    AllahNameModel(
      number: 11,
      arabic: 'الْمُتَكَبِّرُ',
      english: 'Al-Mutakabbir',
      meaning: 'المنزه عن صفات الخلق والمتعالي عن السوء والظلم',
      transliteration: 'Al-Mutakabbir',
    ),
    AllahNameModel(
      number: 12,
      arabic: 'الْخَالِقُ',
      english: 'Al-Khaliq',
      meaning: 'الذي أوجد الأشياء من العدم وقدر مقاديرها',
      transliteration: 'Al-Khaliq',
    ),
    AllahNameModel(
      number: 13,
      arabic: 'الْبَارِئُ',
      english: 'Al-Bari\'',
      meaning: 'الذي خلق الخلق متميزين بلا تفاوت أو خلل',
      transliteration: 'Al-Bari\'',
    ),
    AllahNameModel(
      number: 14,
      arabic: 'الْمُصَوِّرُ',
      english: 'Al-Musawwir',
      meaning: 'الذي أنشأ خلقه على صور مختلفة وحسن أشكالهم',
      transliteration: 'Al-Musawwir',
    ),
    AllahNameModel(
      number: 15,
      arabic: 'الْغَفَّارُ',
      english: 'Al-Ghaffar',
      meaning: 'الكثير المغفرة والستار لذنوب عباده مرة بعد مرة',
      transliteration: 'Al-Ghaffar',
    ),
    AllahNameModel(
      number: 16,
      arabic: 'الْقَهَّارُ',
      english: 'Al-Qahhar',
      meaning: 'الذي خضع لسطوته وقدرته كل شيء في الوجود',
      transliteration: 'Al-Qahhar',
    ),
    AllahNameModel(
      number: 17,
      arabic: 'الْوَهَّابُ',
      english: 'Al-Wahhab',
      meaning: 'المنعم بعطاياه بلا عوض ولا مقابل ولا غرض',
      transliteration: 'Al-Wahhab',
    ),
    AllahNameModel(
      number: 18,
      arabic: 'الرَّزَّاقُ',
      english: 'Ar-Razzaq',
      meaning: 'الخالق للرزق والمتكفل به لكل كائن حي',
      transliteration: 'Ar-Razzaq',
    ),
    AllahNameModel(
      number: 19,
      arabic: 'الْفَتَّاحُ',
      english: 'Al-Fattah',
      meaning: 'الذي يفتح أبواب الرحمة والرزق والحق بين عباده',
      transliteration: 'Al-Fattah',
    ),
    AllahNameModel(
      number: 20,
      arabic: 'الْعَلِيمُ',
      english: 'Al-Aleem',
      meaning: 'الذي لا يخفى عليه شيء في الأرض ولا في السماء',
      transliteration: 'Al-Aleem',
    ),
    AllahNameModel(
      number: 21,
      arabic: 'الْقَابِضُ',
      english: 'Al-Qabidh',
      meaning: 'الذي يقبض الأرواح والأرزاق بحكمته وعمله',
      transliteration: 'Al-Qabidh',
    ),
    AllahNameModel(
      number: 22,
      arabic: 'الْبَاسِطُ',
      english: 'Al-Basit',
      meaning: 'الذي يبسط الرزق والرحمة لعباده بجوده وكرمه',
      transliteration: 'Al-Basit',
    ),
    AllahNameModel(
      number: 23,
      arabic: 'الْخَافِضُ',
      english: 'Al-Khafidh',
      meaning: 'الذي يخفض الكفار والأشقياء والمستكبرين',
      transliteration: 'Al-Khafidh',
    ),
    AllahNameModel(
      number: 24,
      arabic: 'الرَّافِعُ',
      english: 'Ar-Rafi\'',
      meaning: 'الذي يرفع أولياءه والمؤمنين بالدرجات العالية',
      transliteration: 'Ar-Rafi\'',
    ),
    AllahNameModel(
      number: 25,
      arabic: 'الْمُعِزُّ',
      english: 'Al-Mu\'izz',
      meaning: 'الذي يهب العزة لمن يشاء بطاعته والإيمان به',
      transliteration: 'Al-Mu\'izz',
    ),
    AllahNameModel(
      number: 26,
      arabic: 'الْمُذِلُّ',
      english: 'Al-Mudhill',
      meaning: 'الذي يذل أعداءه بالمعصية والكفر',
      transliteration: 'Al-Mudhill',
    ),
    AllahNameModel(
      number: 27,
      arabic: 'السَّمِيعُ',
      english: 'As-Sami\'',
      meaning: 'الذي يسمع كل نداء ودعاء وحركة بلا خفاء',
      transliteration: 'As-Sami\'',
    ),
    AllahNameModel(
      number: 28,
      arabic: 'الْبَصِيرُ',
      english: 'Al-Baseer',
      meaning: 'الذي يبصر كل شيء ولا يعزب عنه مثقال ذرة',
      transliteration: 'Al-Baseer',
    ),
    AllahNameModel(
      number: 29,
      arabic: 'الْحَكَمُ',
      english: 'Al-Hakam',
      meaning: 'الحاكم العدل الذي لا يجور في حكمه أبداً',
      transliteration: 'Al-Hakam',
    ),
    AllahNameModel(
      number: 30,
      arabic: 'الْعَدْلُ',
      english: 'Al-Adl',
      meaning: 'المنزه عن الظلم والشرور والجور في قضائه',
      transliteration: 'Al-Adl',
    ),
    AllahNameModel(
      number: 31,
      arabic: 'اللَّطِيفُ',
      english: 'Al-Lateef',
      meaning: 'البار بعباده الرفيق بهم والموصل للإحسان بدقة',
      transliteration: 'Al-Lateef',
    ),
    AllahNameModel(
      number: 32,
      arabic: 'الْخَبِيرُ',
      english: 'Al-Khabeer',
      meaning: 'العالم بدقائق الأمور وبواطن الخفايا',
      transliteration: 'Al-Khabeer',
    ),
    AllahNameModel(
      number: 33,
      arabic: 'الْحَلِيمُ',
      english: 'Al-Haleem',
      meaning: 'الذي لا يعجل بالعقوبة على عباده العصاة',
      transliteration: 'Al-Haleem',
    ),
    AllahNameModel(
      number: 34,
      arabic: 'الْعَظِيمُ',
      english: 'Al-Azeem',
      meaning: 'الذي تفوق عظمته كل عظمة وجلال وتكبر',
      transliteration: 'Al-Azeem',
    ),
    AllahNameModel(
      number: 35,
      arabic: 'الْغَفُورُ',
      english: 'Al-Ghafoor',
      meaning: 'الذي يعفو عن الذنوب ويستر الخطايا',
      transliteration: 'Al-Ghafoor',
    ),
    AllahNameModel(
      number: 36,
      arabic: 'الشَّكُورُ',
      english: 'Ash-Shakoor',
      meaning: 'الذي يعطي الجزيل من الثواب على القليل من العمل',
      transliteration: 'Ash-Shakoor',
    ),
    AllahNameModel(
      number: 37,
      arabic: 'الْعَلِيُّ',
      english: 'Al-Aliyy',
      meaning: 'الرفيع القدر والشأن فوق كل الخلائق',
      transliteration: 'Al-Aliyy',
    ),
    AllahNameModel(
      number: 38,
      arabic: 'الْكَبِيرُ',
      english: 'Al-Kabeer',
      meaning: 'العظيم الجليل الذي كل شيء دونه صغير',
      transliteration: 'Al-Kabeer',
    ),
    AllahNameModel(
      number: 39,
      arabic: 'الْحَفِيظُ',
      english: 'Al-Hafiz',
      meaning: 'الذي يحفظ كل شيء ولا يغيب عنه حارس ولا رعاية',
      transliteration: 'Al-Hafiz',
    ),
    AllahNameModel(
      number: 40,
      arabic: 'الْمُقِيتُ',
      english: 'Al-Muqeet',
      meaning: 'الخالق للأقوات والمقتدر على حفظها وتوزيعها',
      transliteration: 'Al-Muqeet',
    ),
    AllahNameModel(
      number: 41,
      arabic: 'الْحَسِيبُ',
      english: 'Al-Haseeb',
      meaning: 'الكافي لعباده والكفيل بحساب أعمالهم',
      transliteration: 'Al-Haseeb',
    ),
    AllahNameModel(
      number: 42,
      arabic: 'الْجَلِيلُ',
      english: 'Al-Jaleel',
      meaning: 'عظيم الصفات وذو العزة والمجد والكمال',
      transliteration: 'Al-Jaleel',
    ),
    AllahNameModel(
      number: 43,
      arabic: 'الْكَرِيمُ',
      english: 'Al-Kareem',
      meaning: 'الكثير الخير الذي يبدأ بالنوال قبل السؤال',
      transliteration: 'Al-Kareem',
    ),
    AllahNameModel(
      number: 44,
      arabic: 'الرَّقِيبُ',
      english: 'Ar-Raqeeb',
      meaning: 'الحافظ الذي لا يغفل ولا ينسى شيئاً',
      transliteration: 'Ar-Raqeeb',
    ),
    AllahNameModel(
      number: 45,
      arabic: 'الْمُجِيبُ',
      english: 'Al-Mujeeb',
      meaning: 'الذي يجيب دعوة الداعي إذا دعاه',
      transliteration: 'Al-Mujeeb',
    ),
    AllahNameModel(
      number: 46,
      arabic: 'الْوَاسِعُ',
      english: 'Al-Wasi\'',
      meaning: 'واسع الرحمة والفضل والعلم والرزق',
      transliteration: 'Al-Wasi\'',
    ),
    AllahNameModel(
      number: 47,
      arabic: 'الْحَكِيمُ',
      english: 'Al-Hakeem',
      meaning: 'الذي يضع الأشياء في مواضعها المتقنة بحكمة',
      transliteration: 'Al-Hakeem',
    ),
    AllahNameModel(
      number: 48,
      arabic: 'الْوَدُودُ',
      english: 'Al-Wadood',
      meaning: 'المحب لأوليائه والمحبوب في قلوب عباده',
      transliteration: 'Al-Wadood',
    ),
    AllahNameModel(
      number: 49,
      arabic: 'الْمَجِيدُ',
      english: 'Al-Majeed',
      meaning: 'شريف الذات واسع الكرم والجلال والتكريم',
      transliteration: 'Al-Majeed',
    ),
    AllahNameModel(
      number: 50,
      arabic: 'الْبَاعِثُ',
      english: 'Al-Ba\'ith',
      meaning: 'الذي يبعث الخلق يوم القيامة للحساب',
      transliteration: 'Al-Ba\'ith',
    ),
    AllahNameModel(
      number: 51,
      arabic: 'الشَّهِيدُ',
      english: 'Ash-Shaheed',
      meaning: 'الحاضر المطلع على كل سر وعلانية',
      transliteration: 'Ash-Shaheed',
    ),
    AllahNameModel(
      number: 52,
      arabic: 'الْحَقُّ',
      english: 'Al-Haqq',
      meaning: 'الثابت الموجود الذي لا شك في وجوده وإلهيته',
      transliteration: 'Al-Haqq',
    ),
    AllahNameModel(
      number: 53,
      arabic: 'الْوَكِيلُ',
      english: 'Al-Wakeel',
      meaning: 'المكفول بأمور الخلائق القائم بها',
      transliteration: 'Al-Wakeel',
    ),
    AllahNameModel(
      number: 54,
      arabic: 'الْقَوِيُّ',
      english: 'Al-Qawiyy',
      meaning: 'الذي تام القدرة ولا يعجزه شيء',
      transliteration: 'Al-Qawiyy',
    ),
    AllahNameModel(
      number: 55,
      arabic: 'الْمَتِينُ',
      english: 'Al-Mateen',
      meaning: 'الشديد القوة الذي لا تلحقه مشقة ولا تعب',
      transliteration: 'Al-Mateen',
    ),
    AllahNameModel(
      number: 56,
      arabic: 'الْوَلِيُّ',
      english: 'Al-Waliyy',
      meaning: 'الناصر والمعين لأوليائه الصالحين',
      transliteration: 'Al-Waliyy',
    ),
    AllahNameModel(
      number: 57,
      arabic: 'الْحَمِيدُ',
      english: 'Al-Hameed',
      meaning: 'المستحق للحمد والثناء على كل حال',
      transliteration: 'Al-Hameed',
    ),
    AllahNameModel(
      number: 58,
      arabic: 'الْمُحْصِي',
      english: 'Al-Muhsi',
      meaning: 'الذي أحاط بكل شيء علماً وعدداً',
      transliteration: 'Al-Muhsi',
    ),
    AllahNameModel(
      number: 59,
      arabic: 'الْمُبْدِئُ',
      english: 'Al-Mubdi\'',
      meaning: 'الذي بدأ إيجاد الخلق من غير مثال سابق',
      transliteration: 'Al-Mubdi\'',
    ),
    AllahNameModel(
      number: 60,
      arabic: 'الْمُعِيدُ',
      english: 'Al-Mu\'eed',
      meaning: 'الذي يعيد الخلق بعد الفناء للحساب',
      transliteration: 'Al-Mu\'eed',
    ),
    AllahNameModel(
      number: 61,
      arabic: 'الْمُحْيِي',
      english: 'Al-Muhyi',
      meaning: 'الذي يحيي العظام وهي رميم ويرزق الحياة',
      transliteration: 'Al-Muhyi',
    ),
    AllahNameModel(
      number: 62,
      arabic: 'الْمُمِيتُ',
      english: 'Al-Mumeet',
      meaning: 'الذي يسلب الحياة عن الأحياء بحكمته',
      transliteration: 'Al-Mumeet',
    ),
    AllahNameModel(
      number: 63,
      arabic: 'الْحَيُّ',
      english: 'Al-Hayy',
      meaning: 'الدائم البقاء الذي لا يموت ولا يزول',
      transliteration: 'Al-Hayy',
    ),
    AllahNameModel(
      number: 64,
      arabic: 'الْقَيُّومُ',
      english: 'Al-Qayyoem',
      meaning: 'القائم بنفسه والمقيم لغيره من المخلوقات',
      transliteration: 'Al-Qayyoem',
    ),
    AllahNameModel(
      number: 65,
      arabic: 'الْوَاجِدُ',
      english: 'Al-Wajid',
      meaning: 'الذي لا يعوزه شيء ولا يفتقر إلى شيء',
      transliteration: 'Al-Wajid',
    ),
    AllahNameModel(
      number: 66,
      arabic: 'الْمَاجِدُ',
      english: 'Al-Majid',
      meaning: 'كثير الجود والكرم والسخاء والأفضال',
      transliteration: 'Al-Majid',
    ),
    AllahNameModel(
      number: 67,
      arabic: 'الْوَاحِدُ',
      english: 'Al-Wahid',
      meaning: 'الفرد الذي لا ثاني له في ذاته وصفاته',
      transliteration: 'Al-Wahid',
    ),
    AllahNameModel(
      number: 68,
      arabic: 'الصَّمَدُ',
      english: 'As-Samad',
      meaning: 'المقصود في الحوائج الذي تصمد إليه الخلائق',
      transliteration: 'As-Samad',
    ),
    AllahNameModel(
      number: 69,
      arabic: 'الْقَادِرُ',
      english: 'Al-Qadir',
      meaning: 'الذي يفعل ما يشاء بقدرته الشاملة',
      transliteration: 'Al-Qadir',
    ),
    AllahNameModel(
      number: 70,
      arabic: 'الْمُقْتَدِرُ',
      english: 'Al-Muqtadir',
      meaning: 'التام القدرة الذي لا يمتنع عليه شيء',
      transliteration: 'Al-Muqtadir',
    ),
    AllahNameModel(
      number: 71,
      arabic: 'الْمُقَدِّمُ',
      english: 'Al-Muqaddim',
      meaning: 'الذي يقدم من يشاء بحكمته وتوفيقه',
      transliteration: 'Al-Muqaddim',
    ),
    AllahNameModel(
      number: 72,
      arabic: 'الْمُؤَخِّرُ',
      english: 'Al-Mu\'akhkhir',
      meaning: 'الذي يؤخر من يشاء بحكمته وعدله',
      transliteration: 'Al-Mu\'akhkhir',
    ),
    AllahNameModel(
      number: 73,
      arabic: 'الأَوَّلُ',
      english: 'Al-Awwal',
      meaning: 'الذي ليس قبله شيء والدائم بلا بداية',
      transliteration: 'Al-Awwal',
    ),
    AllahNameModel(
      number: 74,
      arabic: 'الآخِرُ',
      english: 'Al-Akhir',
      meaning: 'الذي ليس بعده شيء والباقي بلا نهاية',
      transliteration: 'Al-Akhir',
    ),
    AllahNameModel(
      number: 75,
      arabic: 'الظَّاهِرُ',
      english: 'Az-Zahir',
      meaning: 'الذي ظهر فوق كل شيء وعلا ببراهينه',
      transliteration: 'Az-Zahir',
    ),
    AllahNameModel(
      number: 76,
      arabic: 'الْبَاطِنُ',
      english: 'Al-Batin',
      meaning: 'الذي احتجب عن أنظار الخلائق وعلم البواطن',
      transliteration: 'Al-Batin',
    ),
    AllahNameModel(
      number: 77,
      arabic: 'الْوَالِي',
      english: 'Al-Wali',
      meaning: 'المالك المتصرف المدبر لأمور الكائنات',
      transliteration: 'Al-Wali',
    ),
    AllahNameModel(
      number: 78,
      arabic: 'الْمُتَعَالِي',
      english: 'Al-Muta\'ali',
      meaning: 'المنزه عن إفك الإفك وعن نقائص الخلق',
      transliteration: 'Al-Muta\'ali',
    ),
    AllahNameModel(
      number: 79,
      arabic: 'الْبَرُّ',
      english: 'Al-Barr',
      meaning: 'العطوف المحسن الواسع الإحسان لعباده',
      transliteration: 'Al-Barr',
    ),
    AllahNameModel(
      number: 80,
      arabic: 'التَّوَّابُ',
      english: 'At-Tawwab',
      meaning: 'الذي يقبل توبة التائبين المرة تلو الأخرى',
      transliteration: 'At-Tawwab',
    ),
    AllahNameModel(
      number: 81,
      arabic: 'الْمُنْتَقِمُ',
      english: 'Al-Muntaqim',
      meaning: 'الذي يعاقب الظالمين والمجرمين بعد إنذارهم',
      transliteration: 'Al-Muntaqim',
    ),
    AllahNameModel(
      number: 82,
      arabic: 'الْعَفُوُّ',
      english: 'Al-Afuww',
      meaning: 'الذي يمحو السيئات ويتجاوز عن المعاصي',
      transliteration: 'Al-Afuww',
    ),
    AllahNameModel(
      number: 83,
      arabic: 'الرَّؤُوفُ',
      english: 'Ar-Ra\'oof',
      meaning: 'الشديد الرحمة والشفقة بعباده',
      transliteration: 'Ar-Ra\'oof',
    ),
    AllahNameModel(
      number: 84,
      arabic: 'مَالِكُ الْمُلْكِ',
      english: 'Malik-ul-Mulk',
      meaning: 'الذي ينفذ مشيئته في ملكه كيف يشاء',
      transliteration: 'Malik-ul-Mulk',
    ),
    AllahNameModel(
      number: 85,
      arabic: 'ذُو الْجَلاَلِ وَالإِكْرَامِ',
      english: 'Dhul-Jalali-wal-Ikram',
      meaning: 'مستحق التبجيل والإكرام والإنعام على خلقه',
      transliteration: 'Dhul-Jalali-wal-Ikram',
    ),
    AllahNameModel(
      number: 86,
      arabic: 'الْمُقْسِطُ',
      english: 'Al-Muqsit',
      meaning: 'العادل في أحكامه الذي ينتصف للمظلوم',
      transliteration: 'Al-Muqsit',
    ),
    AllahNameModel(
      number: 87,
      arabic: 'الْجَامِعُ',
      english: 'Al-Jami\'',
      meaning: 'الذي يجمع الخلائق ليوم لا ريب فيه',
      transliteration: 'Al-Jami\'',
    ),
    AllahNameModel(
      number: 88,
      arabic: 'الْغَنِيُّ',
      english: 'Al-Ghaniyy',
      meaning: 'الذي لا يحتاج إلى أحد وكل الخلائق فقراء إليه',
      transliteration: 'Al-Ghaniyy',
    ),
    AllahNameModel(
      number: 89,
      arabic: 'الْمُغْنِي',
      english: 'Al-Mughni',
      meaning: 'الذي يغني من يشاء بكرمه وسعته',
      transliteration: 'Al-Mughni',
    ),
    AllahNameModel(
      number: 90,
      arabic: 'الْمَانِعُ',
      english: 'Al-Mani\'',
      meaning: 'الذي يمنع البلاء عن عباده ويمنع العطاء بحكمته',
      transliteration: 'Al-Mani\'',
    ),
    AllahNameModel(
      number: 91,
      arabic: 'الضَّارُّ',
      english: 'Ad-Dharr',
      meaning: 'الذي يبتلي من يشاء بحكمته وعدله',
      transliteration: 'Ad-Dharr',
    ),
    AllahNameModel(
      number: 92,
      arabic: 'النَّافِعُ',
      english: 'An-Nafi\'',
      meaning: 'الذي ينفع من يشاء بإحسانه وفضله',
      transliteration: 'An-Nafi\'',
    ),
    AllahNameModel(
      number: 93,
      arabic: 'النُّورُ',
      english: 'An-Noor',
      meaning: 'الهادي المنير للسموات والأرض بالأنوار والهدى',
      transliteration: 'An-Noor',
    ),
    AllahNameModel(
      number: 94,
      arabic: 'الْهَادِي',
      english: 'Al-Hadi',
      meaning: 'الذي يهدي القلوب إلى الصراط المستقيم',
      transliteration: 'Al-Hadi',
    ),
    AllahNameModel(
      number: 95,
      arabic: 'الْبَدِيعُ',
      english: 'Al-Badi\'',
      meaning: 'الذي أنشأ الكون على غير مثال سابق بجمال',
      transliteration: 'Al-Badi\'',
    ),
    AllahNameModel(
      number: 96,
      arabic: 'الْبَاقِي',
      english: 'Al-Baqi',
      meaning: 'الدائم الوجود الذي لا يفنى ولا يزول',
      transliteration: 'Al-Baqi',
    ),
    AllahNameModel(
      number: 97,
      arabic: 'الْوَارِثُ',
      english: 'Al-Warith',
      meaning: 'الذي يرث الأرض ومن عليها بعد زوال الخلائق',
      transliteration: 'Al-Warith',
    ),
    AllahNameModel(
      number: 98,
      arabic: 'الرَّشِيدُ',
      english: 'Ar-Rasheed',
      meaning: 'المرشد لعباده إلى ما فيه صلاحهم بلا مشير',
      transliteration: 'Ar-Rasheed',
    ),
    AllahNameModel(
      number: 99,
      arabic: 'الصَّبُورُ',
      english: 'As-Saboor',
      meaning: 'الذي لا يعاجل العصاة بالعقوبة ويصبر عليهم',
      transliteration: 'As-Saboor',
    ),
  ];

  // --- All 114 Surahs of the Holy Quran ---
  static final List<SurahModel> surahs = const [
    SurahModel(
      number: 1,
      name: 'الفاتحة',
      englishName: 'Al-Fatiha',
      englishNameTranslation: 'The Opening',
      numberOfAyahs: 7,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 2,
      name: 'البقرة',
      englishName: 'Al-Baqarah',
      englishNameTranslation: 'The Cow',
      numberOfAyahs: 286,
      revelationType: 'مدنية',
    ),
    SurahModel(
      number: 3,
      name: 'آل عمران',
      englishName: 'Ali \'Imran',
      englishNameTranslation: 'Family of Imran',
      numberOfAyahs: 200,
      revelationType: 'مدنية',
    ),
    SurahModel(
      number: 4,
      name: 'النساء',
      englishName: 'An-Nisa',
      englishNameTranslation: 'The Women',
      numberOfAyahs: 176,
      revelationType: 'مدنية',
    ),
    SurahModel(
      number: 5,
      name: 'المائدة',
      englishName: 'Al-Ma\'idah',
      englishNameTranslation: 'The Table Spread',
      numberOfAyahs: 120,
      revelationType: 'مدنية',
    ),
    SurahModel(
      number: 6,
      name: 'الأنعام',
      englishName: 'Al-An\'am',
      englishNameTranslation: 'The Cattle',
      numberOfAyahs: 165,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 7,
      name: 'الأعراف',
      englishName: 'Al-A\'raf',
      englishNameTranslation: 'The Heights',
      numberOfAyahs: 206,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 8,
      name: 'الأنفال',
      englishName: 'Al-Anfal',
      englishNameTranslation: 'The Spoils of War',
      numberOfAyahs: 75,
      revelationType: 'مدنية',
    ),
    SurahModel(
      number: 9,
      name: 'التوبة',
      englishName: 'At-Tawbah',
      englishNameTranslation: 'The Repentance',
      numberOfAyahs: 129,
      revelationType: 'مدنية',
    ),
    SurahModel(
      number: 10,
      name: 'يونس',
      englishName: 'Yunus',
      englishNameTranslation: 'Jonah',
      numberOfAyahs: 109,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 11,
      name: 'هود',
      englishName: 'Hud',
      englishNameTranslation: 'Hud',
      numberOfAyahs: 123,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 12,
      name: 'يوسف',
      englishName: 'Yusuf',
      englishNameTranslation: 'Joseph',
      numberOfAyahs: 111,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 13,
      name: 'الرعد',
      englishName: 'Ar-Ra\'d',
      englishNameTranslation: 'The Thunder',
      numberOfAyahs: 43,
      revelationType: 'مدنية',
    ),
    SurahModel(
      number: 14,
      name: 'إبراهيم',
      englishName: 'Ibrahim',
      englishNameTranslation: 'Abraham',
      numberOfAyahs: 52,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 15,
      name: 'الحجر',
      englishName: 'Al-Hijr',
      englishNameTranslation: 'The Rocky Tract',
      numberOfAyahs: 99,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 16,
      name: 'النحل',
      englishName: 'An-Nahl',
      englishNameTranslation: 'The Bee',
      numberOfAyahs: 128,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 17,
      name: 'الإسراء',
      englishName: 'Al-Isra',
      englishNameTranslation: 'The Night Journey',
      numberOfAyahs: 111,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 18,
      name: 'الكهف',
      englishName: 'Al-Kahf',
      englishNameTranslation: 'The Cave',
      numberOfAyahs: 110,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 19,
      name: 'مريم',
      englishName: 'Maryam',
      englishNameTranslation: 'Mary',
      numberOfAyahs: 98,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 20,
      name: 'طه',
      englishName: 'Taha',
      englishNameTranslation: 'Ta-Ha',
      numberOfAyahs: 135,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 21,
      name: 'الأننبياء',
      englishName: 'Al-Anbiya',
      englishNameTranslation: 'The Prophets',
      numberOfAyahs: 112,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 22,
      name: 'الحج',
      englishName: 'Al-Hajj',
      englishNameTranslation: 'The Pilgrimage',
      numberOfAyahs: 78,
      revelationType: 'مدنية',
    ),
    SurahModel(
      number: 23,
      name: 'المؤمنون',
      englishName: 'Al-Mu\'minun',
      englishNameTranslation: 'The Believers',
      numberOfAyahs: 118,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 24,
      name: 'النور',
      englishName: 'An-Nur',
      englishNameTranslation: 'The Light',
      numberOfAyahs: 64,
      revelationType: 'مدنية',
    ),
    SurahModel(
      number: 25,
      name: 'الفرقان',
      englishName: 'Al-Furqan',
      englishNameTranslation: 'The Criterion',
      numberOfAyahs: 77,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 26,
      name: 'الشعراء',
      englishName: 'Ash-Shu\'ara',
      englishNameTranslation: 'The Poets',
      numberOfAyahs: 227,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 27,
      name: 'النمل',
      englishName: 'An-Naml',
      englishNameTranslation: 'The Ant',
      numberOfAyahs: 93,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 28,
      name: 'القصص',
      englishName: 'Al-Qasas',
      englishNameTranslation: 'The Stories',
      numberOfAyahs: 88,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 29,
      name: 'العنكبوت',
      englishName: 'Al-Ankabut',
      englishNameTranslation: 'The Spider',
      numberOfAyahs: 69,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 30,
      name: 'الروم',
      englishName: 'Ar-Rum',
      englishNameTranslation: 'The Romans',
      numberOfAyahs: 60,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 31,
      name: 'لقمان',
      englishName: 'Luqman',
      englishNameTranslation: 'Luqman',
      numberOfAyahs: 34,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 32,
      name: 'السجدة',
      englishName: 'As-Sajdah',
      englishNameTranslation: 'The Prostration',
      numberOfAyahs: 30,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 33,
      name: 'الأحزاب',
      englishName: 'Al-Ahzab',
      englishNameTranslation: 'The Combined Forces',
      numberOfAyahs: 73,
      revelationType: 'مدنية',
    ),
    SurahModel(
      number: 34,
      name: 'سبأ',
      englishName: 'Saba',
      englishNameTranslation: 'Sheba',
      numberOfAyahs: 54,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 35,
      name: 'فاطر',
      englishName: 'Fatir',
      englishNameTranslation: 'Originator',
      numberOfAyahs: 45,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 36,
      name: 'يس',
      englishName: 'Ya-Sin',
      englishNameTranslation: 'Ya-Sin',
      numberOfAyahs: 83,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 37,
      name: 'الصافات',
      englishName: 'As-Saffat',
      englishNameTranslation: 'Those who set the Ranks',
      numberOfAyahs: 182,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 38,
      name: 'ص',
      englishName: 'Sad',
      englishNameTranslation: 'The Letter "Saad"',
      numberOfAyahs: 88,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 39,
      name: 'الزمر',
      englishName: 'Az-Zumar',
      englishNameTranslation: 'The Troops',
      numberOfAyahs: 75,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 40,
      name: 'غافر',
      englishName: 'Ghafir',
      englishNameTranslation: 'The Forgiver',
      numberOfAyahs: 85,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 41,
      name: 'فصلت',
      englishName: 'Fussilat',
      englishNameTranslation: 'Explained in Detail',
      numberOfAyahs: 54,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 42,
      name: 'الشورى',
      englishName: 'Ash-Shura',
      englishNameTranslation: 'The Consultation',
      numberOfAyahs: 53,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 43,
      name: 'الزخرف',
      englishName: 'Az-Zukhruf',
      englishNameTranslation: 'The Ornaments of Gold',
      numberOfAyahs: 89,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 44,
      name: 'الدخان',
      englishName: 'Ad-Dukhan',
      englishNameTranslation: 'The Smoke',
      numberOfAyahs: 59,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 45,
      name: 'الجاثية',
      englishName: 'Al-Jathiyah',
      englishNameTranslation: 'The Crouching',
      numberOfAyahs: 37,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 46,
      name: 'الأحقاف',
      englishName: 'Al-Ahqaf',
      englishNameTranslation: 'The Wind-Curved Sandhills',
      numberOfAyahs: 35,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 47,
      name: 'محمد',
      englishName: 'Muhammad',
      englishNameTranslation: 'Muhammad',
      numberOfAyahs: 38,
      revelationType: 'مدنية',
    ),
    SurahModel(
      number: 48,
      name: 'الفتح',
      englishName: 'Al-Fath',
      englishNameTranslation: 'The Victory',
      numberOfAyahs: 29,
      revelationType: 'مدنية',
    ),
    SurahModel(
      number: 49,
      name: 'الحجرات',
      englishName: 'Al-Hujurat',
      englishNameTranslation: 'The Dwellings',
      numberOfAyahs: 18,
      revelationType: 'مدنية',
    ),
    SurahModel(
      number: 50,
      name: 'ق',
      englishName: 'Qaf',
      englishNameTranslation: 'The Letter "Qaf"',
      numberOfAyahs: 45,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 51,
      name: 'الذاريات',
      englishName: 'Adh-Dhariyat',
      englishNameTranslation: 'The Winnowing Winds',
      numberOfAyahs: 60,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 52,
      name: 'الطور',
      englishName: 'At-Tur',
      englishNameTranslation: 'The Mount',
      numberOfAyahs: 49,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 53,
      name: 'النجم',
      englishName: 'An-Najm',
      englishNameTranslation: 'The Star',
      numberOfAyahs: 62,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 54,
      name: 'القمر',
      englishName: 'Al-Qamar',
      englishNameTranslation: 'The Moon',
      numberOfAyahs: 55,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 55,
      name: 'الرحمن',
      englishName: 'Ar-Rahman',
      englishNameTranslation: 'The Beneficent',
      numberOfAyahs: 78,
      revelationType: 'مدنية',
    ),
    SurahModel(
      number: 56,
      name: 'الواقعة',
      englishName: 'Al-Waqi\'ah',
      englishNameTranslation: 'The Inevitable',
      numberOfAyahs: 96,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 57,
      name: 'الحديد',
      englishName: 'Al-Hadid',
      englishNameTranslation: 'The Iron',
      numberOfAyahs: 29,
      revelationType: 'مدنية',
    ),
    SurahModel(
      number: 58,
      name: 'المجادلة',
      englishName: 'Al-Mujadila',
      englishNameTranslation: 'The Pleading Woman',
      numberOfAyahs: 22,
      revelationType: 'مدنية',
    ),
    SurahModel(
      number: 59,
      name: 'الحشر',
      englishName: 'Al-Hashr',
      englishNameTranslation: 'The Exile',
      numberOfAyahs: 24,
      revelationType: 'مدنية',
    ),
    SurahModel(
      number: 60,
      name: 'الممتحنة',
      englishName: 'Al-Mumtahanah',
      englishNameTranslation: 'She that is to be examined',
      numberOfAyahs: 13,
      revelationType: 'مدنية',
    ),
    SurahModel(
      number: 61,
      name: 'الصف',
      englishName: 'As-Saff',
      englishNameTranslation: 'The Ranks',
      numberOfAyahs: 14,
      revelationType: 'مدنية',
    ),
    SurahModel(
      number: 62,
      name: 'الجمعة',
      englishName: 'Al-Jumu\'ah',
      englishNameTranslation: 'The Congregation',
      numberOfAyahs: 11,
      revelationType: 'مدنية',
    ),
    SurahModel(
      number: 63,
      name: 'المنافقون',
      englishName: 'Al-Munafiqun',
      englishNameTranslation: 'The Hypocrites',
      numberOfAyahs: 11,
      revelationType: 'مدنية',
    ),
    SurahModel(
      number: 64,
      name: 'التغابن',
      englishName: 'At-Taghabun',
      englishNameTranslation: 'The Mutual Disillusion',
      numberOfAyahs: 18,
      revelationType: 'مدنية',
    ),
    SurahModel(
      number: 65,
      name: 'الطلاق',
      englishName: 'At-Talaq',
      englishNameTranslation: 'The Divorce',
      numberOfAyahs: 12,
      revelationType: 'مدنية',
    ),
    SurahModel(
      number: 66,
      name: 'التحريم',
      englishName: 'At-Tahrim',
      englishNameTranslation: 'The Prohibition',
      numberOfAyahs: 12,
      revelationType: 'مدنية',
    ),
    SurahModel(
      number: 67,
      name: 'الملك',
      englishName: 'Al-Mulk',
      englishNameTranslation: 'The Sovereignty',
      numberOfAyahs: 30,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 68,
      name: 'القلم',
      englishName: 'Al-Qalam',
      englishNameTranslation: 'The Pen',
      numberOfAyahs: 52,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 69,
      name: 'الحاقة',
      englishName: 'Al-Haqqah',
      englishNameTranslation: 'The Reality',
      numberOfAyahs: 52,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 70,
      name: 'المعارج',
      englishName: 'Al-Ma\'arij',
      englishNameTranslation: 'The Ascending Stairways',
      numberOfAyahs: 44,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 71,
      name: 'نوح',
      englishName: 'Nuh',
      englishNameTranslation: 'Noah',
      numberOfAyahs: 28,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 72,
      name: 'الجن',
      englishName: 'Al-Jinn',
      englishNameTranslation: 'The Jinn',
      numberOfAyahs: 28,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 73,
      name: 'المزمل',
      englishName: 'Al-Muzzammil',
      englishNameTranslation: 'The Enshrouded One',
      numberOfAyahs: 20,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 74,
      name: 'المدثر',
      englishName: 'Al-Muddaththir',
      englishNameTranslation: 'The Cloaked One',
      numberOfAyahs: 56,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 75,
      name: 'القيامة',
      englishName: 'Al-Qiyamah',
      englishNameTranslation: 'The Resurrection',
      numberOfAyahs: 40,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 76,
      name: 'الإنسان',
      englishName: 'Al-Insan',
      englishNameTranslation: 'Man',
      numberOfAyahs: 31,
      revelationType: 'مدنية',
    ),
    SurahModel(
      number: 77,
      name: 'المرسلات',
      englishName: 'Al-Mursalat',
      englishNameTranslation: 'The Emissaries',
      numberOfAyahs: 50,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 78,
      name: 'النبأ',
      englishName: 'An-Naba',
      englishNameTranslation: 'The Tidings',
      numberOfAyahs: 40,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 79,
      name: 'النازعات',
      englishName: 'An-Nazi\'at',
      englishNameTranslation: 'Those who drag forth',
      numberOfAyahs: 46,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 80,
      name: 'عبس',
      englishName: 'Abasa',
      englishNameTranslation: 'He Frowned',
      numberOfAyahs: 42,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 81,
      name: 'التكوير',
      englishName: 'At-Takwir',
      englishNameTranslation: 'The Overthrowing',
      numberOfAyahs: 29,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 82,
      name: 'الانفطار',
      englishName: 'Al-Infitar',
      englishNameTranslation: 'The Cleaving',
      numberOfAyahs: 19,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 83,
      name: 'المطففين',
      englishName: 'Al-Mutaffifin',
      englishNameTranslation: 'The Defrauding',
      numberOfAyahs: 36,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 84,
      name: 'الانشقاق',
      englishName: 'Al-Inshiqaq',
      englishNameTranslation: 'The Sundering',
      numberOfAyahs: 25,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 85,
      name: 'البروج',
      englishName: 'Al-Buruj',
      englishNameTranslation: 'The Mansions of the Stars',
      numberOfAyahs: 22,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 86,
      name: 'الطارق',
      englishName: 'At-Tariq',
      englishNameTranslation: 'The Nightcomer',
      numberOfAyahs: 17,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 87,
      name: 'الأعلى',
      englishName: 'Al-A\'la',
      englishNameTranslation: 'The Most High',
      numberOfAyahs: 19,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 88,
      name: 'الغاشية',
      englishName: 'Al-Ghashiyah',
      englishNameTranslation: 'The Overwhelming',
      numberOfAyahs: 26,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 89,
      name: 'الفجر',
      englishName: 'Al-Fajr',
      englishNameTranslation: 'The Dawn',
      numberOfAyahs: 30,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 90,
      name: 'البلد',
      englishName: 'Al-Balad',
      englishNameTranslation: 'The City',
      numberOfAyahs: 20,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 91,
      name: 'الشمس',
      englishName: 'Ash-Shams',
      englishNameTranslation: 'The Sun',
      numberOfAyahs: 15,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 92,
      name: 'الليل',
      englishName: 'Al-Layl',
      englishNameTranslation: 'The Night',
      numberOfAyahs: 21,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 93,
      name: 'الضحى',
      englishName: 'Ad-Duha',
      englishNameTranslation: 'The Morning Hours',
      numberOfAyahs: 11,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 94,
      name: 'الشرح',
      englishName: 'Ash-Sharh',
      englishNameTranslation: 'The Relief',
      numberOfAyahs: 8,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 95,
      name: 'التين',
      englishName: 'At-Tin',
      englishNameTranslation: 'The Fig',
      numberOfAyahs: 8,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 96,
      name: 'العلق',
      englishName: 'Al-Alaq',
      englishNameTranslation: 'The Clot',
      numberOfAyahs: 19,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 97,
      name: 'القدر',
      englishName: 'Al-Qadr',
      englishNameTranslation: 'The Power',
      numberOfAyahs: 5,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 98,
      name: 'البينة',
      englishName: 'Al-Bayyinah',
      englishNameTranslation: 'The Clear Proof',
      numberOfAyahs: 8,
      revelationType: 'مدنية',
    ),
    SurahModel(
      number: 99,
      name: 'الزلزلة',
      englishName: 'Az-Zalzalah',
      englishNameTranslation: 'The Earthquake',
      numberOfAyahs: 8,
      revelationType: 'مدنية',
    ),
    SurahModel(
      number: 100,
      name: 'العاديات',
      englishName: 'Al-Adiyat',
      englishNameTranslation: 'The Courser',
      numberOfAyahs: 11,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 101,
      name: 'القارعة',
      englishName: 'Al-Qari\'ah',
      englishNameTranslation: 'The Calamity',
      numberOfAyahs: 11,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 102,
      name: 'التكاثر',
      englishName: 'At-Takathur',
      englishNameTranslation: 'The Rivalry in world increase',
      numberOfAyahs: 8,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 103,
      name: 'العصر',
      englishName: 'Al-Asr',
      englishNameTranslation: 'The Declining Day',
      numberOfAyahs: 3,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 104,
      name: 'الهمزة',
      englishName: 'Al-Humazah',
      englishNameTranslation: 'The Traducer',
      numberOfAyahs: 9,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 105,
      name: 'الفيل',
      englishName: 'Al-Fil',
      englishNameTranslation: 'The Elephant',
      numberOfAyahs: 5,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 106,
      name: 'قريش',
      englishName: 'Quraysh',
      englishNameTranslation: 'Quraysh',
      numberOfAyahs: 4,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 107,
      name: 'الماعون',
      englishName: 'Al-Ma\'un',
      englishNameTranslation: 'The Small Kindness',
      numberOfAyahs: 7,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 108,
      name: 'الكوثر',
      englishName: 'Al-Kawthar',
      englishNameTranslation: 'The Abundance',
      numberOfAyahs: 3,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 109,
      name: 'الكافرون',
      englishName: 'Al-Kafirun',
      englishNameTranslation: 'The Disbelievers',
      numberOfAyahs: 6,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 110,
      name: 'النصر',
      englishName: 'An-Nasr',
      englishNameTranslation: 'The Divine Support',
      numberOfAyahs: 3,
      revelationType: 'مدنية',
    ),
    SurahModel(
      number: 111,
      name: 'المسد',
      englishName: 'Al-Masad',
      englishNameTranslation: 'The Palm Fiber',
      numberOfAyahs: 5,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 112,
      name: 'الإخلاص',
      englishName: 'Al-Ikhlas',
      englishNameTranslation: 'Sincerity',
      numberOfAyahs: 4,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 113,
      name: 'الفلق',
      englishName: 'Al-Falaq',
      englishNameTranslation: 'The Daybreak',
      numberOfAyahs: 5,
      revelationType: 'مكية',
    ),
    SurahModel(
      number: 114,
      name: 'الناس',
      englishName: 'An-Nas',
      englishNameTranslation: 'Mankind',
      numberOfAyahs: 6,
      revelationType: 'مكية',
    ),
  ];

  // --- Hadiths ---
  static final List<HadithModel> hadiths = const [
    HadithModel(
      id: 1,
      collection: 'صحيح البخاري',
      textArabic:
          'إنما الأعمال بالنيات وإنما لكل امرئ ما نوى، فمن كانت هجرته إلى دنيا يصيبها أو إلى امرأة ينكحها فهجرته إلى ما هاجر إليه.',
      textEnglish:
          'Actions are according to intentions, and everyone will get what was intended...',
      narrator: 'عمر بن الخطاب رضي الله عنه',
      status: 'متفق عليه',
    ),
    HadithModel(
      id: 2,
      collection: 'صحيح مسلم',
      textArabic:
          'من سلك طريقاً يبتغي فيه علماً سلك الله به طريقاً إلى الجنة، وإن الملائكة لتضع أجنحتها رضاءً لطالب العلم.',
      textEnglish:
          'Whoever treads a path in search of knowledge, Allah will make easy for him the path to Paradise...',
      narrator: 'أبو الدرداء رضي الله عنه',
      status: 'صحيح',
    ),
    HadithModel(
      id: 3,
      collection: 'سنن الترمذي',
      textArabic: 'خيركم من تعلم القرآن وعلمه.',
      textEnglish:
          'The best among you are those who learn the Qur\'an and teach it.',
      narrator: 'عثمان بن عفان رضي الله عنه',
      status: 'صحيح',
    ),
    HadithModel(
      id: 4,
      collection: 'صحيح البخاري',
      textArabic:
          'تبسمك في وجه أخيك لك صدقة، وأمرك بالمعروف ونهيك عن المنكر صدقة.',
      textEnglish: 'Your smiling in the face of your brother is charity...',
      narrator: 'أبو ذر الغفاري رضي الله عنه',
      status: 'حسن',
    ),
    HadithModel(
      id: 5,
      collection: 'الأربعين النووية',
      textArabic:
          'الدين النصيحة. قلنا: لمن يا رسول الله؟ قال: لله ولكتابه ولرسوله ولأئمة المسلمين وعامتهم.',
      textEnglish: 'Religion is sincerity and good advice...',
      narrator: 'تميم الداري رضي الله عنه',
      status: 'صحيح مسلم',
    ),
    HadithModel(
      id: 6,
      collection: 'الأربعين النووية',
      textArabic: 'لا يؤمن أحدكم حتى يحب لأخيه ما يحب لنفسه.',
      textEnglish:
          'None of you truly believes until he loves for his brother what he loves for himself.',
      narrator: 'أنس بن مالك رضي الله عنه',
      status: 'متفق عليه',
    ),
  ];

  // --- Duas & Azkar ---
  static final List<DuaModel> duas = const [
    // --- 1. أذكار الصباح ---
    DuaModel(
      id: 1,
      category: 'أذكار الصباح',
      arabic:
          'اللَّهُ لاَ إِلَٰهَ إِلاَّ هُوَ الْحَيُّ الْقَيُّومُ لاَ تَأْخُذُهُ سِنَةٌ وَلاَ نَوْمٌ لَّهُ مَا فِي السَّمَاوَاتِ وَمَا فِي الأَرْضِ مَن ذَا الَّذِي يَشْفَعُ عِنْدَهُ إِلاَّ بِإِذْنِهِ يَعْلَمُ مَا بَيْنَ أَيْدِيهِمْ وَمَا خَلْفَهُمْ وَلاَ يُحِيطُونَ بِشَيْءٍ مِّنْ عِلْمِهِ إِلاَّ بِمَا شَاء وَسِعَ كُرْسِيُّهُ السَّمَاوَاتِ وَالأَرْضَ وَلاَ يَؤُودُهُ حِفْظُهُمَا وَهُوَ الْعَلِيُّ الْعَظِيمُ.',
      english:
          'Allah - there is no deity except Him, the Ever-Living, the Sustainer of [all] existence...',
      reference: 'سورة البقرة: 255 (مرة واحدة)',
    ),
    DuaModel(
      id: 2,
      category: 'أذكار الصباح',
      arabic:
          'أَصْبَحْنَا وَأَصْبَحَ الْمُلْكُ لِلَّهِ، وَالْحَمْدُ لِلَّهِ، لاَ إِلَٰهَ إِلاَّ اللَّهُ وَحْدَهُ لاَ شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ، رَبِّ أَسْأَلُكَ خَيْرَ مَا فِي هَذَا الْيَوْمِ وَخَيْرَ مَا بَعْدَهُ، وَأَعُوذُ بِكَ مِنْ شَرِّ مَا فِي هَذَا الْيَوْمِ وَشَرِّ مَا بَعْدَهُ.',
      english:
          'We have entered upon the morning and the kingdom belongs to Allah...',
      reference: 'صحيح مسلم (مرة واحدة)',
    ),
    DuaModel(
      id: 3,
      category: 'أذكار الصباح',
      arabic:
          'اللَّهُمَّ أَنْتَ رَبِّي لاَ إِلَٰهَ إِلاَّ أَنْتَ، خَلَقْتَنِي وَأَنَا عَبْدُكَ، وَأَنَا عَلَى عَهْدِكَ وَوَعْدِكَ مَا اسْتَطَعْتُ، أَعُوذُ بِكَ مِنْ شَرِّ مَا صَنَعْتُ، أَبُوءُ لَكَ بِنِعْمَتِكَ عَلَيَّ، وَأَبُوءُ بِذَنْبِي فَاغْفِرْ لِي فَإِنَّهُ لاَ يَغْفِرُ الذُّنُوبَ إِلاَّ أَنْتَ.',
      english:
          'O Allah, You are my Lord, there is no god but You. You created me and I am Your servant... (Sayyid al-Istighfar)',
      reference: 'سيد الاستغفار - صحيح البخاري (مرة واحدة)',
    ),
    DuaModel(
      id: 4,
      category: 'أذكار الصباح',
      arabic:
          'اللَّهُمَّ بِكَ أَصْبَحْنَا، وَبِكَ أَمْسَيْنَا، وَبِكَ نَحْيَا، وَبِكَ نَمُوتُ، وَإِلَيْكَ النُّشُورُ.',
      english:
          'O Allah, by You we enter the morning and by You we enter the evening...',
      reference: 'سنن الترمذي (مرة واحدة)',
    ),
    DuaModel(
      id: 5,
      category: 'أذكار الصباح',
      arabic:
          'اللَّهُمَّ عَافِنِي فِي بَدَنِي، اللَّهُمَّ عَافِنِي فِي سَمْعِي، اللَّهُمَّ عَافِنِي فِي بَصَرِي، لاَ إِلَٰهَ إِلاَّ أَنْتَ. اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الْكُفْرِ وَالْفَقْرِ، وَأَعُوذُ بِكَ مِنْ عَذَابِ الْقَبْرِ، لاَ إِلَٰهَ إِلاَّ أَنْتَ.',
      english: 'O Allah, grant me health in my body, hearing, and sight...',
      reference: 'سنن أبي داود (3 مرات)',
    ),
    DuaModel(
      id: 6,
      category: 'أذكار الصباح',
      arabic:
          'بِسْمِ اللَّهِ الَّذِي لاَ يَضُرُّ مَعَ اسْمِهِ شَيْءٌ فِي الأَرْضِ وَلاَ فِي السَّمَاءِ وَهُوَ السَّمِيعُ الْعَلِيمُ.',
      english:
          'In the name of Allah with Whose name nothing can cause harm in the earth nor in the heaven...',
      reference: 'سنن أبي داود والترمذي (3 مرات)',
    ),
    DuaModel(
      id: 7,
      category: 'أذكار الصباح',
      arabic:
          'رَضِيتُ بِاللَّهِ رَبًّا، وَبِالإِسْلاَمِ دِينًا، وَبِمُحَمَّدٍ صَلَّى اللَّهُ عَلَيْهِ وَسَلَّمَ نَبِيًّا.',
      english:
          'I am pleased with Allah as my Lord, Islam as my religion, and Muhammad (pbuh) as my Prophet.',
      reference: 'سنن أبي داود والترمذي (3 مرات)',
    ),
    DuaModel(
      id: 8,
      category: 'أذكار الصباح',
      arabic:
          'يَا حَيُّ يَا قَيُّومُ بِرَحْمَتِكَ أَسْتَغِيثُ، أَصْلِحْ لِي شَأْنِي كُلَّهُ، وَلاَ تَكِلْنِي إِلَى نَفْسِي طَرْفَةَ عَيْنٍ.',
      english: 'O Ever-Living, O Sustainer, by Your mercy I seek help...',
      reference: 'مستدرك الحاكم - صحيح (مرة واحدة)',
    ),
    DuaModel(
      id: 9,
      category: 'أذكار الصباح',
      arabic:
          'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ: عَدَدَ خَلْقِهِ، وَرِضَا نَفْسِهِ، وَزِنَةَ عَرْشِهِ، وَمِدَادَ كَلِمَاتِهِ.',
      english:
          'Glory be to Allah and praise be to Him, by the number of His creation...',
      reference: 'صحيح مسلم (3 مرات)',
    ),
    DuaModel(
      id: 10,
      category: 'أذكار الصباح',
      arabic:
          'اللَّهُمَّ إِنِّي أَسْأَلُكَ عِلْمًا نَافِعًا، وَرِزْقًا طَيِّبًا، وَعَمَلاً مُتَقَبَّلاً.',
      english:
          'O Allah, I ask You for beneficial knowledge, wholesome provision, and acceptable deeds.',
      reference: 'سنن ابن ماجه (مرة واحدة)',
    ),

    // --- 2. أذكار المساء ---
    DuaModel(
      id: 11,
      category: 'أذكار المساء',
      arabic:
          'أَمْسَيْنَا وَأَمْسَى الْمُلْكُ لِلَّهِ، وَالْحَمْدُ لِلَّهِ، لاَ إِلَٰهَ إِلاَّ اللَّهُ وَحْدَهُ لاَ شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ.',
      english:
          'We have reached the evening and the kingdom belongs to Allah...',
      reference: 'صحيح مسلم (مرة واحدة)',
    ),
    DuaModel(
      id: 12,
      category: 'أذكار المساء',
      arabic:
          'اللَّهُمَّ بِكَ أَمْسَيْنَا، وَبِكَ أَصْبَحْنَا، وَبِكَ نَحْيَا، وَبِكَ نَمُوتُ، وَإِلَيْكَ الْمَصِيرُ.',
      english:
          'O Allah, by You we enter the evening and by You we enter the morning...',
      reference: 'سنن الترمذي (مرة واحدة)',
    ),
    DuaModel(
      id: 13,
      category: 'أذكار المساء',
      arabic: 'أَعُوذُ بِكَلِمَاتِ اللَّهِ التَّامَّاتِ مِنْ شَرِّ مَا خَلَقَ.',
      english:
          'I seek refuge in the perfect words of Allah from the evil of what He created.',
      reference: 'صحيح مسلم (3 مرات)',
    ),
    DuaModel(
      id: 14,
      category: 'أذكار المساء',
      arabic:
          'اللَّهُمَّ عَالِمَ الْغَيْبِ وَالشَّهَادَةِ، فَاطِرَ السَّمَاوَاتِ وَالأَرْضِ، رَبَّ كُلِّ شَيْءٍ وَمَلِيكَهُ، أَشْهَدُ أَنْ لاَ إِلَٰهَ إِلاَّ أَنْتَ، أَعُوذُ بِكَ مِنْ شَرِّ نَفْسِي، وَمِنْ شَرِّ الشَّيْطَانِ وَشِرْكِهِ.',
      english:
          'O Allah, Knower of the unseen and the witnessed, Creator of the heavens and earth...',
      reference: 'سنن الترمذي وأبي داود (مرة واحدة)',
    ),

    // --- 3. أذكار النوم والاستيقاظ ---
    DuaModel(
      id: 15,
      category: 'أذكار النوم والاستيقاظ',
      arabic:
          'الْحَمْدُ لِلَّهِ الَّذِي أَحْيَانَا بَعْدَ مَا أَمَاتَنَا وَإِلَيْهِ النُّشُورُ.',
      english:
          'Praise be to Allah Who brought us back to life after causing us to die...',
      reference: 'عند الاستيقاظ - صحيح البخاري',
    ),
    DuaModel(
      id: 16,
      category: 'أذكار النوم والاستيقاظ',
      arabic:
          'بِاسْمِكَ رَبِّي وَضَعْتُ جَنْبِي، وَبِكَ أَرْفَعُهُ، فَإِنْ أَمْسَكْتَ نَفْسِي فَارْحَمْهَا، وَإِنْ أَرْسَلْتَهَا فَاحْفَظْهَا بِمَا تَحْفَظُ بِهِ عِبَادَكَ الصَّالِحِينَ.',
      english:
          'In Your name, my Lord, I lay down my side and by You I raise it up...',
      reference: 'قبل النوم - صحيح البخاري ومسلم',
    ),
    DuaModel(
      id: 17,
      category: 'أذكار النوم والاستيقاظ',
      arabic: 'اللَّهُمَّ قِنِي عَذَابَكَ يَوْمَ تَبْعَثُ عِبَادَكَ.',
      english:
          'O Allah, protect me from Your punishment on the Day You resurrect Your servants.',
      reference: 'قبل النوم - سنن الترمذي (3 مرات)',
    ),
    DuaModel(
      id: 18,
      category: 'أذكار النوم والاستيقاظ',
      arabic: 'بِاسْمِكَ اللَّهُمَّ أَمُوتُ وَأَحْيَا.',
      english: 'In Your name O Allah, I die and I live.',
      reference: 'قبل النوم - صحيح البخاري',
    ),

    // --- 4. أذكار الصلاة وبعد الصلاة ---
    DuaModel(
      id: 19,
      category: 'أذكار الصلاة',
      arabic:
          'سُبْحَانَكَ اللَّهُمَّ وَبِحَمْدِكَ، وَتَبَارَكَ اسْمُكَ، وَتَعَالَى جَدُّكَ، وَلاَ إِلَٰهَ غَيْرُكَ.',
      english:
          'Glory and praise be to You O Allah, blessed is Your name, exalted is Your majesty...',
      reference: 'دعاء الاستفتاح - سنن أبي داود والترمذي',
    ),
    DuaModel(
      id: 20,
      category: 'أذكار الصلاة',
      arabic:
          'أَسْتَغْفِرُ اللَّهَ (3 مرات)، اللَّهُمَّ أَنْتَ السَّلاَمُ وَمِنْكَ السَّلاَمُ، تَبَارَكْتَ يَا ذَا الْجَلاَلِ وَالإِكْرَامِ.',
      english:
          'I seek forgiveness from Allah (3 times). O Allah, You are Peace and from You comes peace...',
      reference: 'بعد السلام من الصلاة - صحيح مسلم',
    ),
    DuaModel(
      id: 21,
      category: 'أذكار الصلاة',
      arabic:
          'لاَ إِلَٰهَ إِلاَّ اللَّهُ وَحْدَهُ لاَ شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ، اللَّهُمَّ لاَ مَانِعَ لِمَا أَعْطَيْتَ، وَلاَ مُعْطِيَ لِمَا مَنَعْتَ، وَلاَ يَنْفَعُ ذَا الْجَدِّ مِنْكَ الْجَدُّ.',
      english: 'There is no god but Allah alone with no partner...',
      reference: 'بعد الصلاة - صحيح البخاري ومسلم',
    ),
    DuaModel(
      id: 22,
      category: 'أذكار الصلاة',
      arabic:
          'سُبْحَانَ اللَّهِ (33) ، الْحَمْدُ لِلَّهِ (33) ، اللَّهُ أَكْبَرُ (33) ، لاَ إِلَٰهَ إِلاَّ اللَّهُ وَحْدَهُ لاَ شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ.',
      english:
          'SubhanAllah 33x, Alhamdulillah 33x, Allahu Akbar 33x, and complete 100 with La ilaha illallah...',
      reference: 'التسبيح بعد الصلاة - صحيح مسلم',
    ),

    // --- 5. أذكار الوضوء والمسجد ---
    DuaModel(
      id: 23,
      category: 'أذكار الوضوء والمسجد',
      arabic:
          'أَشْهَدُ أَنْ لاَ إِلَٰهَ إِلاَّ اللَّهُ وَحْدَهُ لاَ شَرِيكَ لَهُ، وَأَشْهَدُ أَنَّ مُحَمَّدًا عَبْدُهُ وَرَسُولُهُ، اللَّهُمَّ اجْعَلْنِي مِنَ التَّوَّابِينَ وَاجْعَلْنِي مِنَ الْمُتَطَهِّرِينَ.',
      english:
          'I bear witness that there is no deity except Allah alone... O Allah, make me among those who repent...',
      reference: 'بعد الوضوء - سنن الترمذي',
    ),
    DuaModel(
      id: 24,
      category: 'أذكار الوضوء والمسجد',
      arabic: 'اللَّهُمَّ افْتَحْ لِي أَبْوَابَ رَحْمَتِكَ.',
      english: 'O Allah, open for me the gates of Your mercy.',
      reference: 'عند دخول المسجد - صحيح مسلم',
    ),
    DuaModel(
      id: 25,
      category: 'أذكار الوضوء والمسجد',
      arabic: 'اللَّهُمَّ إِنِّي أَسْأَلُكَ مِنْ فَضْلِكَ.',
      english: 'O Allah, I ask You of Your bounty.',
      reference: 'عند الخروج من المسجد - صحيح مسلم',
    ),

    // --- 6. أدعية قرآنية ---
    DuaModel(
      id: 26,
      category: 'أدعية قرآنية',
      arabic:
          'رَبَّنَا آتِنَا فِي الدُّنْيَا حَسَنَةً وَفِي الآخِرَةِ حَسَنَةً وَقِنَا عَذَابَ النَّارِ.',
      english:
          'Our Lord, give us in this world that which is good and in the Hereafter that which is good...',
      reference: 'سورة البقرة: 201',
    ),
    DuaModel(
      id: 27,
      category: 'أدعية قرآنية',
      arabic:
          'رَبَّنَا لاَ تُزِغْ قُلُوبَنَا بَعْدَ إِذْ هَدَيْتَنَا وَهَبْ لَنَا مِن لَّدُنكَ رَحْمَةً إِنَّكَ أَنتَ الْوَهَّابُ.',
      english:
          'Our Lord, let not our hearts swerve after You have guided us...',
      reference: 'سورة آل عمران: 8',
    ),
    DuaModel(
      id: 28,
      category: 'أدعية قرآنية',
      arabic:
          'رَبِّ اشْرَحْ لِي صَدْرِي * وَيَسِّرْ لِي أَمْرِي * وَاحْلُلْ عُقْدَةً مِّن لِّسَانِي * يَفْقَهُوا قَوْلِي.',
      english: 'My Lord, expand for me my breast and ease for me my task...',
      reference: 'سورة طه: 25-28',
    ),
    DuaModel(
      id: 29,
      category: 'أدعية قرآنية',
      arabic: 'رَّبِّ زِدْنِي عِلْمًا.',
      english: 'My Lord, increase me in knowledge.',
      reference: 'سورة طه: 114',
    ),
    DuaModel(
      id: 30,
      category: 'أدعية قرآنية',
      arabic:
          'لاَ إِلَٰهَ إِلاَّ أَنْتَ سُبْحَانَكَ إِنِّي كُنْتُ مِنَ الظَّالِمِينَ.',
      english:
          'There is no deity except You; exalted are You. Indeed, I have been of the wrongdoers.',
      reference: 'دعاء ذي النون - سورة الأنبياء: 87',
    ),
    DuaModel(
      id: 31,
      category: 'أدعية قرآنية',
      arabic:
          'رَبَّنَا هَبْ لَنَا مِنْ أَزْوَاجِنَا وَذُرِّيَّاتِنَا قُرَّةَ أَعْيُنٍ وَاجْعَلْنَا لِلْمُتَّقِينَ إِمَامًا.',
      english:
          'Our Lord, grant us from among our wives and offspring comfort to our eyes...',
      reference: 'سورة الفرقان: 74',
    ),

    // --- 7. أدعية نبوية ومأثورة ---
    DuaModel(
      id: 32,
      category: 'أدعية نبوية',
      arabic:
          'اللَّهُمَّ إِنِّي أَسْأَلُكَ الْهُدَى وَالتُّقَى وَالْعَفَافَ وَالْغِنَى.',
      english:
          'O Allah, I ask You for guidance, piety, chastity, and self-sufficiency.',
      reference: 'صحيح مسلم',
    ),
    DuaModel(
      id: 33,
      category: 'أدعية نبوية',
      arabic:
          'اللَّهُمَّ أَصْلِحْ لِي دِينِي الَّذِي هُوَ عِصْمَةُ أَمْرِي، وَأَصْلِحْ لِي دُنْيَايَ الَّتِي فِيهَا مَعَاشِي، وَأَصْلِحْ لِي آخِرَتِي الَّتِي فِيهَا مَعَادِي، وَاجْعَلِ الْحَيَاةَ زِيَادَةً لِي فِي كُلِّ خَيْرٍ، وَاجْعَلِ الْمَوْتَ رَاحَةً لِي مِنْ كُلِّ شَرٍّ.',
      english:
          'O Allah, set right for me my religion which is the safeguard of my affairs...',
      reference: 'صحيح مسلم',
    ),
    DuaModel(
      id: 34,
      category: 'أدعية نبوية',
      arabic: 'يَا مُقَلِّبَ الْقُلُوبِ ثَبِّتْ قَلْبِي عَلَى دِينِكَ.',
      english:
          'O Turner of the hearts, make my heart steadfast upon Your religion.',
      reference: 'سنن الترمذي',
    ),
    DuaModel(
      id: 35,
      category: 'أدعية نبوية',
      arabic: 'اللَّهُمَّ إِنَّكَ عَفُوٌّ تُحِبُّ الْعَفْوَ فَاعْفُ عَنِّي.',
      english:
          'O Allah, You are Forgiving and love forgiveness, so forgive me.',
      reference: 'دعاء ليلة القدر - سنن الترمذي وابن ماجه',
    ),

    // --- 8. أدعية الهم والفرج والشفاء ---
    DuaModel(
      id: 36,
      category: 'أدعية الشدائد والفرج',
      arabic:
          'اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الْهَمِّ وَالْحَزَنِ، وَالْعَجْزِ وَالْكَسَلِ، وَالْبُخْلِ وَالْجُبْنِ، وَضَلَعِ الدَّيْنِ وَغَلَبَةِ الرِّجَالِ.',
      english:
          'O Allah, I seek refuge in You from anxiety and sorrow, weakness and laziness...',
      reference: 'صحيح البخاري',
    ),
    DuaModel(
      id: 37,
      category: 'أدعية الشدائد والفرج',
      arabic:
          'لاَ إِلَٰهَ إِلاَّ اللَّهُ الْعَظِيمُ الْحَلِيمُ، لاَ إِلَٰهَ إِلاَّ اللَّهُ رَبُّ الْعَرْشِ الْعَظِيمِ، لاَ إِلَٰهَ إِلاَّ اللَّهُ رَبُّ السَّمَاوَاتِ وَرَبُّ الأَرْضِ وَرَبُّ الْعَرْشِ الْكَرِيمِ.',
      english: 'There is no god but Allah, the Tremendous, the Forbearing...',
      reference: 'دعاء الكرب - صحيح البخاري ومسلم',
    ),
    DuaModel(
      id: 38,
      category: 'أدعية الشدائد والفرج',
      arabic:
          'أَذْهِبِ الْبَأْسَ رَبَّ النَّاسِ، وَاشْفِ أَنْتَ الشَّافِي لاَ شِفَاءَ إِلاَّ شِفَاؤُكَ شِفَاءً لاَ يُغَادِرُ سَقَمًا.',
      english:
          'Remove the suffering, O Lord of mankind, and heal, for You are the Healer...',
      reference: 'دعاء الشفاء - صحيح البخاري ومسلم',
    ),

    // --- 9. أذكار السفر والخروج والدخول ---
    DuaModel(
      id: 39,
      category: 'أذكار السفر والحياة اليومية',
      arabic:
          'بِسْمِ اللَّهِ، تَوَكَّلْتُ عَلَى اللَّهِ، وَلاَ حَوْلَ وَلاَ قُوَّةَ إِلاَّ بِاللَّهِ.',
      english:
          'In the name of Allah, I place my trust in Allah; there is no power or might except with Allah.',
      reference: 'عند الخروج من المنزل - سنن أبي داود والترمذي',
    ),
    DuaModel(
      id: 40,
      category: 'أذكار السفر والحياة اليومية',
      arabic:
          'سُبْحَانَ الَّذِي سَخَّرَ لَنَا هَذَا وَمَا كُنَّا لَهُ مُقْرِنِينَ وَإِنَّا إِلَى رَبِّنَا لَمُنقَلِبُونَ، اللَّهُمَّ إِنَّا نَسْأَلُكَ فِي سَفَرِنَا هَذَا الْبِرَّ وَالتَّقْوَى وَمِنَ الْعَمَلِ مَا تَرْضَى.',
      english:
          'Glory to Him Who has subjected this to us, and we could not have otherwise subdued it...',
      reference: 'دعاء السفر - صحيح مسلم',
    ),
    DuaModel(
      id: 41,
      category: 'أذكار السفر والحياة اليومية',
      arabic:
          'اللَّهُمَّ إِنِّي أَسْتَخِيرُكَ بِعِلْمِكَ وَأَسْتَقْدِرُكَ بِقُدْرَتِكَ وَأَسْأَلُكَ مِنْ فَضْلِكَ الْعَظِيمِ، فَإِنَّكَ تَقْدِرُ وَلاَ أَقْدِرُ، وَتَعْلَمُ وَلاَ أَعْلَمُ، وَأَنْتَ عَلاَّمُ الْغُيُوبِ.',
      english:
          'O Allah, I seek Your counsel through Your knowledge and power...',
      reference: 'دعاء الاستخارة - صحيح البخاري',
    ),
  ];

  static List<DuaModel>? _cachedDuasAsset;

  static Future<List<DuaModel>> getFullDuas() async {
    if (_cachedDuasAsset != null && _cachedDuasAsset!.isNotEmpty) {
      return _cachedDuasAsset!;
    }
    try {
      final jsonString = await rootBundle.loadString('assets/data/adhkar.json');
      final List<dynamic> jsonList = json.decode(jsonString);
      final List<DuaModel> list = [];
      int globalId = 1;
      for (var cat in jsonList) {
        final categoryName = (cat['category'] as String? ?? 'أذكار عامة')
            .trim();
        final items = cat['array'] as List<dynamic>? ?? [];
        for (var item in items) {
          final text = (item['text'] as String? ?? '').trim();
          final count = item['count'] as int? ?? 1;
          final ref = count > 1 ? 'التكرار: $count مرات' : 'مرة واحدة';
          if (text.isNotEmpty) {
            list.add(
              DuaModel(
                id: globalId++,
                category: categoryName,
                arabic: text,
                english: '',
                reference: ref,
              ),
            );
          }
        }
      }
      if (list.isNotEmpty) {
        _cachedDuasAsset = list;
        return list;
      }
    } catch (e) {
      debugPrint('Error loading adhkar.json: $e');
    }
    return duas;
  }

  // --- Islamic Events ---
  static final List<IslamicEventModel> islamicEvents = const [
    IslamicEventModel(
      day: 1,
      month: 1,
      name: 'رأس السنة الهجرية',
      description:
          'بداية العام الهجري الجديد وتذكر هجرة النبي ﷺ من مكة إلى المدينة.',
    ),
    IslamicEventModel(
      day: 10,
      month: 1,
      name: 'يوم عاشوراء',
      description:
          'اليوم الذي نجا الله فيه موسى عليه السلام وقومه وفضيلة صيامه.',
    ),
    IslamicEventModel(
      day: 12,
      month: 3,
      name: 'المولد النبوي الشريف',
      description: 'ذكرى مولد خاتم الأنبياء والمرسلين محمد ﷺ.',
    ),
    IslamicEventModel(
      day: 27,
      month: 7,
      name: 'الإسراء والمعراج',
      description:
          'ذكرى رحلة الإسراء من المسجد الحرام إلى المسجد الأقصى والمعراج إلى السماوات.',
    ),
    IslamicEventModel(
      day: 1,
      month: 9,
      name: 'بداية شهر رمضان المبارك',
      description: 'شهر الصيام والقرآن والرحمة والمغفرة.',
    ),
    IslamicEventModel(
      day: 27,
      month: 9,
      name: 'ليلة القدر (المظنونة)',
      description: 'ليلة خير من ألف شهر، نزل فيها القرآن الكريم.',
    ),
    IslamicEventModel(
      day: 1,
      month: 10,
      name: 'عيد الفطر المبارك',
      description: 'أول أيام عيد الفطر بعد صيام شهر رمضان المبارك.',
    ),
    IslamicEventModel(
      day: 9,
      month: 12,
      name: 'يوم عرفة',
      description: 'أفضل أيام السنة وركن الحج الأعظم، وفضل صيامه غير الحجاج.',
    ),
    IslamicEventModel(
      day: 10,
      month: 12,
      name: 'عيد الأضحى المبارك',
      description: 'عيد الأضحى المبارك وأيام التشريق وذبح الأضاحي.',
    ),
  ];

  // --- All 12 Islamic Months ---
  static final List<IslamicMonthModel> islamicMonths = const [
    IslamicMonthModel(
      id: 1,
      nameArabic: 'محرم',
      nameEnglish: 'Muḥarram',
      description: 'أول أشهر السنة الهجرية وهو من الأشهر الحرم العظيمة.',
    ),
    IslamicMonthModel(
      id: 2,
      nameArabic: 'صفر',
      nameEnglish: 'Ṣafar',
      description: 'الشهر الثاني في التقويم الهجري.',
    ),
    IslamicMonthModel(
      id: 3,
      nameArabic: 'ربيع الأول',
      nameEnglish: 'Rabīʿ al-Awwal',
      description: 'الشهر الذي ولد فيه النبي محمد ﷺ والهجرة النبوية.',
    ),
    IslamicMonthModel(
      id: 4,
      nameArabic: 'ربيع الثاني',
      nameEnglish: 'Rabīʿ ath-Thānī',
      description: 'الشهر الرابع في التقويم الهجري.',
    ),
    IslamicMonthModel(
      id: 5,
      nameArabic: 'جمادى الأولى',
      nameEnglish: 'Jumādā al-Ūlā',
      description: 'الشهر الخامس في التقويم الهجري.',
    ),
    IslamicMonthModel(
      id: 6,
      nameArabic: 'جمادى الآخرة',
      nameEnglish: 'Jumādā al-Ākhirah',
      description: 'الشهر السادس في التقويم الهجري.',
    ),
    IslamicMonthModel(
      id: 7,
      nameArabic: 'رجب',
      nameEnglish: 'Rajab',
      description: 'من الأشهر الحرم العظيمة المباركة الإسراء والمعراج.',
    ),
    IslamicMonthModel(
      id: 8,
      nameArabic: 'شعبان',
      nameEnglish: 'Shaʿbān',
      description: 'شهر ترفع فيه الأعمال إلى الله تعالى وفيه تحويل القبلة.',
    ),
    IslamicMonthModel(
      id: 9,
      nameArabic: 'رمضان',
      nameEnglish: 'Ramaḍān',
      description: 'شهر الصيام المبارك ونزول القرآن الكريم وليلة القدر.',
    ),
    IslamicMonthModel(
      id: 10,
      nameArabic: 'شوال',
      nameEnglish: 'Shawwāl',
      description: 'فيه عيد الفطر وست أيام من شوال التابع للصيام.',
    ),
    IslamicMonthModel(
      id: 11,
      nameArabic: 'ذو القعدة',
      nameEnglish: 'Dhū al-Qaʿdah',
      description: 'من الأشهر الحرم العظيمة التي يمسك فيها عن القتال.',
    ),
    IslamicMonthModel(
      id: 12,
      nameArabic: 'ذو الحجة',
      nameEnglish: 'Dhū al-Ḥijjah',
      description:
          'شهر الحج وركن يوم عرفة وعيد الأضحى المبارك وهو من الأشهر الحرم.',
    ),
  ];

  // --- Islamic Baby Names ---
  static final List<IslamicNameModel> islamicNames = const [
    IslamicNameModel(
      id: 1,
      name: 'محمد',
      meaning:
          'الكثير الحمد، محمود الخصال في الدنيا والآخرة، اسم خاتم الأنبياء',
      gender: 'ذكر',
    ),
    IslamicNameModel(
      id: 2,
      name: 'أحمد',
      meaning:
          'الأكثر حمداً لله تعالى، اسم من أسماء النبي ﷺ في التوراة والإنجيل',
      gender: 'ذكر',
    ),
    IslamicNameModel(
      id: 3,
      name: 'فاطمة',
      meaning:
          'التي فطمها الله وشيعتها من النار، اسم سيدة نساء العالمين ابنة النبي ﷺ',
      gender: 'أنثى',
    ),
    IslamicNameModel(
      id: 4,
      name: 'عائشة',
      meaning:
          'الحية، ذات الحياة الطيبة والكريمة، اسم أم المؤمنين أحب زوجات النبي ﷺ',
      gender: 'أنثى',
    ),
    IslamicNameModel(
      id: 5,
      name: 'عمر',
      meaning:
          'ذو العمر الطويل، الشديد في الحق، اسم الفاروق عمر بن الخطاب رضي الله عنه',
      gender: 'ذكر',
    ),
    IslamicNameModel(
      id: 6,
      name: 'مريم',
      meaning:
          'العابدة الخادمة لربها، اسم السيدة مريم العذراء أم عيسى عليه السلام',
      gender: 'أنثى',
    ),
    IslamicNameModel(
      id: 7,
      name: 'يوسف',
      meaning: 'الله يزيد ويمنح، اسم نبي الله يوسف الصديق صاحب الجمال والصبر',
      gender: 'ذكر',
    ),
    IslamicNameModel(
      id: 8,
      name: 'خديجة',
      meaning:
          'المولودة الكريمة، اسم أول أمهات المؤمنين وأول من آمنت بالرسول ﷺ',
      gender: 'أنثى',
    ),
    IslamicNameModel(
      id: 9,
      name: 'علي',
      meaning:
          'الشريف العالي القدر والمرتفع، اسم أمير المؤمنين علي بن أبي طالب رضي الله عنه',
      gender: 'ذكر',
    ),
    IslamicNameModel(
      id: 10,
      name: 'زينب',
      meaning: 'الشجرة طيبة الرائحة، اسم ابنة النبي ﷺ واسم بطلة كربلاء',
      gender: 'أنثى',
    ),
  ];

  // --- Zakat Guide ---
  static final List<ZakatGuideModel> zakatGuides = const [
    ZakatGuideModel(
      id: 1,
      category: 'الذهب والفضة',
      description:
          'نصاب الذهب 85 غراماً عيار 24، ونصاب الفضة 595 غراماً، ونسبة الزكاة 2.5% بعد مرور حول كامل.',
      rate: 0.025,
    ),
    ZakatGuideModel(
      id: 2,
      category: 'أموال التجارة والسيولة النقدية',
      description:
          'تجمع الأموال والسيولة النقدية وبضائع التجارة وتقوم بسعر السوق ومقدار الزكاة 2.5%.',
      rate: 0.025,
    ),
    ZakatGuideModel(
      id: 3,
      category: 'الزروع والثمار والحبوب',
      description:
          'تجب الزكاة يوم الحصاد؛ 10% إذا سُقيت بماء المطر، و 5% إذا سُقيت بالآلات والتكلفة.',
      rate: 0.10,
    ),
    ZakatGuideModel(
      id: 4,
      category: 'الأنعام (الإبل والبقر والغنم)',
      description:
          'تجب في الأنعام السائمة التي ترعى معظم العام إذا بلغت النصاب الشرعي المحدد.',
      rate: 0.025,
    ),
    ZakatGuideModel(
      id: 5,
      category: 'أسهم الشركات والاستثمارات',
      description:
          'تزكى الأسهم المعدة للتجارة بقيمتها السوقية بنسبة 2.5%، أما الاستثمارية فتزكى عوائدها.',
      rate: 0.025,
    ),
  ];

  // --- Reciters ---
  static final List<ReciterModel> reciters = const [
    ReciterModel(
      id: 1,
      name: 'مشاري راشد العفاسي',
      serverUrl: 'https://server8.mp3quran.net/afs/',
      style: 'حفص عن عاصم',
    ),
    ReciterModel(
      id: 2,
      name: 'عبد الباسط عبد الصمد',
      serverUrl: 'https://server7.mp3quran.net/basit/',
      style: 'المصحف المجود',
    ),
    ReciterModel(
      id: 3,
      name: 'ماهر المعيقلي',
      serverUrl: 'https://server12.mp3quran.net/maher/',
      style: 'حفص عن عاصم',
    ),
    ReciterModel(
      id: 4,
      name: 'سعود الشريم',
      serverUrl: 'https://server7.mp3quran.net/shur/',
      style: 'حفص عن عاصم',
    ),
    ReciterModel(
      id: 5,
      name: 'محمود خليل الحصري',
      serverUrl: 'https://server13.mp3quran.net/hssr/',
      style: 'المصحف المعلم',
    ),
    ReciterModel(
      id: 6,
      name: 'أحمد بن علي العجمي',
      serverUrl: 'https://server10.mp3quran.net/ajm/',
      style: 'حفص عن عاصم',
    ),
  ];

  // --- Tafasir ---
  static final List<TafsirModel> tafasir = const [
    TafsirModel(
      id: 1,
      name: 'تفسير ابن كثير (تفسير القرآن العظيم)',
      author: 'الحافظ ابن كثير',
      language: 'العربية',
    ),
    TafsirModel(
      id: 2,
      name: 'تفسير السعدي (تيسير الكريم الرحمن)',
      author: 'الشيخ عبد الرحمن السعدي',
      language: 'العربية',
    ),
    TafsirModel(
      id: 3,
      name: 'تفسير الطبري (جامع البيان عن تأويل آي القرآن)',
      author: 'الإمام محمد بن جرير الطبري',
      language: 'العربية',
    ),
    TafsirModel(
      id: 4,
      name: 'التفسير الميسر',
      author: 'نخبة من علماء مجمع الملك فهد',
      language: 'العربية',
    ),
    TafsirModel(
      id: 5,
      name: 'تفسير القرطبي (الجامع لأحكام القرآن)',
      author: 'الإمام القرطبي',
      language: 'العربية',
    ),
  ];

  // --- Sample Ayahs for Quran Screen ---
  static final List<AyahModel> ayahs = const [
    AyahModel(
      number: 1,
      text: 'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
      surahId: 1,
      numberInSurah: 1,
      juz: 1,
      page: 1,
    ),
    AyahModel(
      number: 2,
      text: 'الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ',
      surahId: 1,
      numberInSurah: 2,
      juz: 1,
      page: 1,
    ),
    AyahModel(
      number: 3,
      text: 'الرَّحْمَٰنِ الرَّحِيمِ',
      surahId: 1,
      numberInSurah: 3,
      juz: 1,
      page: 1,
    ),
    AyahModel(
      number: 4,
      text: 'مَالِكِ يَوْمِ الدِّينِ',
      surahId: 1,
      numberInSurah: 4,
      juz: 1,
      page: 1,
    ),
    AyahModel(
      number: 5,
      text: 'إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ',
      surahId: 1,
      numberInSurah: 5,
      juz: 1,
      page: 1,
    ),
    AyahModel(
      number: 6,
      text: 'اهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ',
      surahId: 1,
      numberInSurah: 6,
      juz: 1,
      page: 1,
    ),
    AyahModel(
      number: 7,
      text:
          'صِرَاطَ الَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ الْمَغْضُوبِ عَلَيْهِمْ وَلَا الضَّالِّينَ',
      surahId: 1,
      numberInSurah: 7,
      juz: 1,
      page: 1,
    ),
  ];
}

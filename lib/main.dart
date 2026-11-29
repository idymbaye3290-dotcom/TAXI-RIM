// TAXI RIM - application complete en UN seul fichier (Codemagic / DartPad).
// Aucune base de donnees, aucun package externe.

import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// ===================== lib/core/theme.dart =====================

/// Palette de l'application.
class AppColors {
  static const Color navy = Color(0xFF102A43);
  static const Color navyDeep = Color(0xFF0A1C2E);
  static const Color teal = Color(0xFF16B8A6);
  static const Color tealDark = Color(0xFF0E8F81);
  static const Color cyan = Color(0xFF55C8F0);
  static const Color bg = Color(0xFFF5F8FA);
  static const Color taxi = Color(0xFFFFC93C);
  static const Color ink = Color(0xFF0F1B2A);
  static const Color muted = Color(0xFF6B7C93);
  static const Color line = Color(0xFFE3EAF0);
  static const Color soft = Color(0xFFF0F4F7);
  static const Color danger = Color(0xFFE5484D);

  static const LinearGradient gradient = LinearGradient(
    colors: [teal, cyan],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient night = LinearGradient(
    colors: [navyDeep, navy, Color(0xFF0E3B4F)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

const List<BoxShadow> kSoftShadow = [
  BoxShadow(color: Color(0x1A102A43), blurRadius: 24, offset: Offset(0, 10)),
];

ThemeData buildTheme() {
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.bg,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.teal,
      primary: AppColors.navy,
      secondary: AppColors.teal,
    ),
  );
}

// ===================== lib/core/i18n.dart =====================

/// Langue courante : 'fr' ou 'ar'.
final ValueNotifier<String> appLang = ValueNotifier<String>('fr');

bool get isArabic => appLang.value == 'ar';

TextDirection get appDirection =>
    isArabic ? TextDirection.rtl : TextDirection.ltr;

String tr(String key) =>
    kStrings[appLang.value]?[key] ?? kStrings['fr']?[key] ?? key;

const Map<String, Map<String, String>> kStrings = {
  'fr': {
    'appName': 'TAXI RIM',
    'tagline': 'Votre trajet, en toute confiance',
    'greeting': 'Bonjour 👋',
    'readyTitle': 'Prêt pour votre trajet ?',
    'currentArea': 'Tevragh Zeina, Nouakchott',
    'whereTo': 'Où allez-vous ?',
    'now': 'Maintenant',
    'home': 'Maison',
    'work': 'Travail',
    'airport': 'Aéroport',
    'services': 'Services',
    'srvTaxi': 'Taxi',
    'srvShared': 'Collectif',
    'srvPremium': 'Premium',
    'srvDelivery': 'Colis',
    'nearbyShort': 'à proximité',
    'safeTrip': 'Trajet sécurisé',
    'safeTripSub': 'Code PIN, suivi en direct et bouton SOS',
    'menuDemo': 'Menu (démo)',
    'soon': 'Bientôt disponible',
    'locateDemo': 'Position actualisée (démo)',
    'searchTitle': 'Votre trajet',
    'myPosition': 'Ma position actuelle',
    'searchHint': 'Rechercher une destination',
    'suggestions': 'Suggestions',
    'noResult': 'Aucun lieu trouvé',
    'chooseRide': 'Choisissez votre course',
    'eco': 'Éco',
    'shared': 'Collectif',
    'comfort': 'Confort',
    'premium': 'Premium',
    'van': 'Van famille',
    'perSeat': '/ place',
    'payment': 'Paiement',
    'payBankily': 'Bankily',
    'payMasrvi': 'Masrvi',
    'paySedad': 'Sedad',
    'payCash': 'Espèces',
    'proposePrice': 'Proposer mon prix',
    'proposeSub': 'Le chauffeur peut accepter votre offre',
    'confirm': 'Confirmer',
    'from': 'Départ',
    'to': 'Arrivée',
    'searching': 'Recherche du meilleur chauffeur',
    'step1': 'Analyse de votre trajet…',
    'step2': 'Contact des chauffeurs proches…',
    'step3': 'Un chauffeur a accepté !',
    'cancel': 'Annuler',
    'driverOnWay': 'Chauffeur en route',
    'inProgress': 'Course en cours',
    'driverFound': 'Votre chauffeur arrive',
    'arriving': 'Arrive dans',
    'onTrip': 'En route vers',
    'arrivalIn': 'Arrivée dans',
    'rides': 'courses',
    'tripCode': 'Code de sécurité',
    'tripCodeSub': 'Donnez ce code au chauffeur',
    'sharedWith': 'Suivi en direct par 2 proches',
    'sharedWithSub': 'Ils voient votre trajet en temps réel',
    'call': 'Appeler',
    'message': 'Message',
    'share': 'Partager',
    'sos': 'SOS',
    'callMsg': 'Appel du chauffeur… (démo)',
    'msgMsg': 'Messagerie ouverte (démo)',
    'shareMsg': 'Lien de suivi copié (démo)',
    'sosMsg': 'Alerte SOS envoyée à vos proches (démo)',
    'skipDemo': 'Avancer la démo',
    'arrived': 'Vous êtes arrivé !',
    'total': 'Total',
    'distance': 'Distance',
    'duration': 'Durée',
    'rateDriver': 'Notez votre chauffeur',
    'tip': 'Pourboire',
    'noTip': 'Aucun',
    'comment': 'Laisser un commentaire…',
    'done': 'Terminer',
    'thanks': 'Merci ! Bonne journée 🙏',
    'min': 'min',
    'km': 'km',
  },
  'ar': {
    'appName': 'TAXI RIM',
    'tagline': 'رحلتك بكل ثقة',
    'greeting': 'مرحبا 👋',
    'readyTitle': 'جاهز لرحلتك؟',
    'currentArea': 'تفرغ زينة، نواكشوط',
    'whereTo': 'إلى أين تذهب؟',
    'now': 'الآن',
    'home': 'المنزل',
    'work': 'العمل',
    'airport': 'المطار',
    'services': 'الخدمات',
    'srvTaxi': 'تاكسي',
    'srvShared': 'جماعي',
    'srvPremium': 'فاخر',
    'srvDelivery': 'طرود',
    'nearbyShort': 'بالقرب منك',
    'safeTrip': 'رحلة آمنة',
    'safeTripSub': 'رمز أمان، تتبع مباشر وزر طوارئ',
    'menuDemo': 'القائمة (تجربة)',
    'soon': 'قريبا',
    'locateDemo': 'تم تحديث الموقع (تجربة)',
    'searchTitle': 'رحلتك',
    'myPosition': 'موقعي الحالي',
    'searchHint': 'ابحث عن وجهة',
    'suggestions': 'اقتراحات',
    'noResult': 'لم يتم العثور على أي مكان',
    'chooseRide': 'اختر رحلتك',
    'eco': 'اقتصادي',
    'shared': 'جماعي',
    'comfort': 'مريح',
    'premium': 'فاخر',
    'van': 'عائلي',
    'perSeat': '/ مقعد',
    'payment': 'الدفع',
    'payBankily': 'بنكيلي',
    'payMasrvi': 'مصرفي',
    'paySedad': 'سداد',
    'payCash': 'نقدا',
    'proposePrice': 'اقترح سعري',
    'proposeSub': 'يمكن للسائق قبول عرضك',
    'confirm': 'تأكيد',
    'from': 'الانطلاق',
    'to': 'الوصول',
    'searching': 'البحث عن أفضل سائق',
    'step1': 'تحليل رحلتك…',
    'step2': 'التواصل مع السائقين القريبين…',
    'step3': 'قبل سائق رحلتك!',
    'cancel': 'إلغاء',
    'driverOnWay': 'السائق في الطريق',
    'inProgress': 'الرحلة جارية',
    'driverFound': 'سائقك في الطريق إليك',
    'arriving': 'يصل خلال',
    'onTrip': 'في الطريق إلى',
    'arrivalIn': 'الوصول خلال',
    'rides': 'رحلة',
    'tripCode': 'رمز الأمان',
    'tripCodeSub': 'أعط هذا الرمز للسائق',
    'sharedWith': 'يتابعك شخصان مباشرة',
    'sharedWithSub': 'يرون رحلتك في الوقت الحقيقي',
    'call': 'اتصال',
    'message': 'رسالة',
    'share': 'مشاركة',
    'sos': 'طوارئ',
    'callMsg': 'جاري الاتصال بالسائق… (تجربة)',
    'msgMsg': 'تم فتح المحادثة (تجربة)',
    'shareMsg': 'تم نسخ رابط التتبع (تجربة)',
    'sosMsg': 'تم إرسال تنبيه طوارئ لأقاربك (تجربة)',
    'skipDemo': 'تقديم العرض',
    'arrived': 'لقد وصلت!',
    'total': 'المجموع',
    'distance': 'المسافة',
    'duration': 'المدة',
    'rateDriver': 'قيّم سائقك',
    'tip': 'إكرامية',
    'noTip': 'بدون',
    'comment': 'اترك تعليقا…',
    'done': 'إنهاء',
    'thanks': 'شكرا! يوما سعيدا 🙏',
    'min': 'د',
    'km': 'كم',
  },
};

// ===================== lib/core/data.dart =====================

/// Donnees de demonstration (aucune base de donnees).

class Place {
  final String fr;
  final String ar;
  final String subFr;
  final String subAr;
  final IconData icon;
  final double km;
  const Place(this.fr, this.ar, this.subFr, this.subAr, this.icon, this.km);

  String get name => isArabic ? ar : fr;
  String get sub => isArabic ? subAr : subFr;
  int get minutes => (km * 2.0 + 4).round();
}

const Place kHome = Place('Maison', 'المنزل', 'Tevragh Zeina', 'تفرغ زينة',
    Icons.home_rounded, 3.2);
const Place kWork = Place('Travail', 'العمل', 'Centre-ville', 'وسط المدينة',
    Icons.work_rounded, 5.0);

const List<Place> kPlaces = [
  Place('Aéroport Oumtounsy', 'مطار أم التونسي', 'Nouakchott Nord',
      'شمال نواكشوط', Icons.flight_takeoff_rounded, 24.5),
  Place('Marché Capitale', 'سوق العاصمة', 'Ksar, Nouakchott', 'لكصر، نواكشوط',
      Icons.storefront_rounded, 6.2),
  Place('Plage des Pêcheurs', 'شاطئ الصيادين', 'Sebkha, Nouakchott',
      'السبخة، نواكشوط', Icons.beach_access_rounded, 8.4),
  Place('Université de Nouakchott', 'جامعة نواكشوط', 'Nouakchott', 'نواكشوط',
      Icons.school_rounded, 11.0),
  Place("Port de l'Amitié", 'ميناء الصداقة', 'Nouakchott Sud', 'جنوب نواكشوط',
      Icons.directions_boat_rounded, 14.3),
  Place('Hôpital National', 'المستشفى الوطني', 'Tevragh Zeina', 'تفرغ زينة',
      Icons.local_hospital_rounded, 4.1),
  Place('Mosquée Saoudienne', 'المسجد السعودي', 'Ksar, Nouakchott',
      'لكصر، نواكشوط', Icons.place_rounded, 5.3),
];

class RideType {
  final String key;
  final String descFr;
  final String descAr;
  final IconData icon;
  final int seats;
  final int base;
  final int perKm;
  final int eta;
  final bool perSeat;
  const RideType(this.key, this.descFr, this.descAr, this.icon, this.seats,
      this.base, this.perKm, this.eta,
      {this.perSeat = false});

  String get name => tr(key);
  String get desc => isArabic ? descAr : descFr;

  int priceFor(double km) {
    final p = base + perKm * km;
    return (p / 10).round() * 10;
  }
}

const List<RideType> kRides = [
  RideType('eco', 'Rapide et abordable', 'سريع وبسعر مناسب',
      Icons.local_taxi_rounded, 4, 50, 20, 3),
  RideType('shared', 'Payez seulement votre place', 'ادفع ثمن مقعدك فقط',
      Icons.groups_rounded, 1, 20, 8, 5,
      perSeat: true),
  RideType('comfort', 'Voitures récentes et climatisées', 'سيارات حديثة ومكيفة',
      Icons.directions_car_filled_rounded, 4, 80, 28, 4),
  RideType('premium', 'Berline haut de gamme', 'سيارة فاخرة',
      Icons.workspace_premium_rounded, 4, 150, 45, 6),
  RideType('van', "Jusqu'à 7 passagers", 'حتى 7 ركاب',
      Icons.airport_shuttle_rounded, 7, 120, 35, 8),
];

class PayMethod {
  final String key;
  final IconData icon;
  final Color color;
  const PayMethod(this.key, this.icon, this.color);
  String get name => tr(key);
}

const List<PayMethod> kPayments = [
  PayMethod('payBankily', Icons.account_balance_wallet_rounded,
      Color(0xFF1C6DD0)),
  PayMethod('payMasrvi', Icons.phone_iphone_rounded, Color(0xFF16B8A6)),
  PayMethod('paySedad', Icons.credit_card_rounded, Color(0xFFE08A1E)),
  PayMethod('payCash', Icons.payments_rounded, Color(0xFF2E9E5B)),
];

class Booking {
  final Place place;
  final RideType ride;
  final int price;
  final PayMethod payment;
  const Booking(
      {required this.place,
      required this.ride,
      required this.price,
      required this.payment});
}

/// Chauffeur de demo.
String get driverName => isArabic ? 'محمد الأمين' : 'Mohamed Lemine';
String get driverCar =>
    isArabic ? 'تويوتا كورولا · بيضاء' : 'Toyota Corolla · Blanche';
const String driverPlate = '2451 AB 00';
const String driverInitials = 'ML';

/// Trajets sur la carte (coordonnees relatives 0..1, alignees sur les rues).
const List<Offset> kRoute = [
  Offset(0.30, 0.70),
  Offset(0.30, 0.55),
  Offset(0.55, 0.55),
  Offset(0.55, 0.35),
  Offset(0.75, 0.35),
  Offset(0.75, 0.22),
];

const List<Offset> kApproach = [
  Offset(0.55, 0.92),
  Offset(0.55, 0.82),
  Offset(0.30, 0.82),
  Offset(0.30, 0.70),
];

/// Position le long d'une polyligne (t entre 0 et 1).
Offset pointAlong(List<Offset> pts, double t) {
  if (pts.length < 2) return pts.first;
  final tt = t < 0 ? 0.0 : (t > 1 ? 1.0 : t);
  final segs = <double>[];
  double total = 0;
  for (var i = 0; i < pts.length - 1; i++) {
    final d = (pts[i + 1] - pts[i]).distance;
    segs.add(d);
    total += d;
  }
  var target = tt * total;
  for (var i = 0; i < segs.length; i++) {
    if (target <= segs[i]) {
      final f = segs[i] == 0 ? 0.0 : target / segs[i];
      return Offset.lerp(pts[i], pts[i + 1], f)!;
    }
    target -= segs[i];
  }
  return pts.last;
}

// ===================== lib/widgets/ui_kit.dart =====================

/// Carte en verre depoli (glassmorphism).
class Glass extends StatelessWidget {
  final Widget child;
  final double radius;
  final EdgeInsetsGeometry padding;
  final double opacity;
  final bool dark;
  final bool shadow;

  const Glass({
    super.key,
    required this.child,
    this.radius = 24,
    this.padding = const EdgeInsets.all(16),
    this.opacity = 0.72,
    this.dark = false,
    this.shadow = true,
  });

  @override
  Widget build(BuildContext context) {
    final br = BorderRadius.circular(radius);
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: br,
        boxShadow: shadow ? kSoftShadow : null,
      ),
      child: ClipRRect(
        borderRadius: br,
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: Container(
            padding: padding,
            decoration: BoxDecoration(
              color: (dark ? AppColors.navy : Colors.white).withValues(alpha: opacity),
              borderRadius: br,
              border: Border.all(
                color: Colors.white.withValues(alpha: dark ? 0.14 : 0.7),
                width: 1,
              ),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// Bouton rond (verre ou plein).
class RoundIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool glass;
  final Color? color;
  final Color? iconColor;
  final double size;

  const RoundIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.glass = false,
    this.color,
    this.iconColor,
    this.size = 48,
  });

  @override
  Widget build(BuildContext context) {
    final inner = SizedBox(
      width: size,
      height: size,
      child: Icon(icon, color: iconColor ?? AppColors.ink, size: 22),
    );
    return GestureDetector(
      onTap: onTap,
      child: glass
          ? Glass(radius: size / 2, padding: EdgeInsets.zero, child: inner)
          : Container(
              decoration: BoxDecoration(
                color: color ?? Colors.white,
                shape: BoxShape.circle,
                boxShadow: kSoftShadow,
              ),
              child: inner,
            ),
    );
  }
}

/// Bouton principal avec degrade.
class GradientButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final IconData? icon;
  final Widget? trailing;

  const GradientButton({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Ink(
          height: 58,
          decoration: BoxDecoration(
            gradient: AppColors.gradient,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: AppColors.teal.withValues(alpha: 0.35),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                if (icon != null) ...[
                  Icon(icon, color: Colors.white),
                  const SizedBox(width: 10),
                ],
                Expanded(
                  child: Text(
                    label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                if (trailing != null) trailing!,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SheetHandle extends StatelessWidget {
  const SheetHandle({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 44,
        height: 5,
        decoration: BoxDecoration(
          color: AppColors.line,
          borderRadius: BorderRadius.circular(3),
        ),
      ),
    );
  }
}

void showDemoSnack(BuildContext context, String msg) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(msg),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColors.navy,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    );
}

/// Transition douce entre les ecrans.
Route<T> fadeRoute<T>(Widget page) {
  return PageRouteBuilder<T>(
    transitionDuration: const Duration(milliseconds: 450),
    reverseTransitionDuration: const Duration(milliseconds: 300),
    pageBuilder: (context, animation, secondary) => page,
    transitionsBuilder: (context, animation, secondary, child) {
      final curved =
          CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 0.04),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        ),
      );
    },
  );
}

// ===================== lib/widgets/fake_map.dart =====================

/// Carte dessinee (aucun service de cartes, aucune cle API).
class FakeMap extends StatelessWidget {
  final List<Offset>? route;
  final Offset? userPos;
  final List<Offset> idleCars;
  final Offset? carPos;

  const FakeMap({
    super.key,
    this.route,
    this.userPos,
    this.idleCars = const [],
    this.carPos,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        final w = c.maxWidth;
        final h = c.maxHeight;
        Offset px(Offset r) => Offset(r.dx * w, r.dy * h);
        final r = route;
        return Stack(
          clipBehavior: Clip.hardEdge,
          children: [
            Positioned.fill(
              child: CustomPaint(painter: MapPainter(route: r)),
            ),
            for (final car in idleCars)
              _mapPlace(px(car), const CarMarker(), 40),
            if (r != null) _mapPlace(px(r.first), const StartDot(), 22),
            if (r != null)
              _mapPlace(px(r.last), const DestinationPin(), 46,
                  anchorBottom: true),
            if (userPos != null) _mapPlace(px(userPos!), const PulseDot(), 90),
            if (carPos != null)
              _mapPlace(px(carPos!), const CarMarker(active: true), 46),
          ],
        );
      },
    );
  }
}

Widget _mapPlace(Offset p, Widget child, double size,
    {bool anchorBottom = false}) {
  return Positioned(
    left: p.dx - size / 2,
    top: anchorBottom ? p.dy - size : p.dy - size / 2,
    width: size,
    height: size,
    child: child,
  );
}

class MapPainter extends CustomPainter {
  final List<Offset>? route;
  MapPainter({this.route});

  static const List<double> vx = [0.08, 0.30, 0.42, 0.55, 0.75, 0.90];
  static const List<double> hy = [0.10, 0.22, 0.35, 0.45, 0.55, 0.70, 0.82, 0.92];

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Rues (fond blanc)
    canvas.drawRect(Offset.zero & size, Paint()..color = Colors.white);

    // Ilots et parcs
    final xs = <double>[0.0, ...vx, 1.0];
    final ys = <double>[0.0, ...hy, 1.0];
    final block = Paint()..color = const Color(0xFFEEF2F5);
    final building = Paint()..color = const Color(0xFFE3E9EE);
    final park = Paint()..color = const Color(0xFFDDF1E4);
    const gap = 7.0;
    for (var i = 0; i < xs.length - 1; i++) {
      for (var j = 0; j < ys.length - 1; j++) {
        final rect = Rect.fromLTRB(
          xs[i] * w + gap,
          ys[j] * h + gap,
          xs[i + 1] * w - gap,
          ys[j + 1] * h - gap,
        );
        if (rect.width <= 2 || rect.height <= 2) continue;
        final isPark = i > 0 && (i * 5 + j * 3) % 11 == 0;
        canvas.drawRRect(
          RRect.fromRectAndRadius(rect, const Radius.circular(6)),
          isPark ? park : block,
        );
        if (!isPark && rect.width > 40 && rect.height > 30) {
          final b = Rect.fromLTWH(
            rect.left + 6,
            rect.top + 6,
            rect.width * 0.42,
            rect.height * 0.45,
          );
          canvas.drawRRect(
            RRect.fromRectAndRadius(b, const Radius.circular(4)),
            building,
          );
        }
      }
    }

    // Grandes avenues
    final avenue = Paint()
      ..color = const Color(0xFFFFE9A8)
      ..strokeWidth = 9
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(0.55 * w, 0), Offset(0.55 * w, h), avenue);
    canvas.drawLine(Offset(0, 0.55 * h), Offset(w, 0.55 * h), avenue);

    // Ocean Atlantique (cote ouest de Nouakchott)
    final ocean = Path()..moveTo(0, 0);
    for (double y = 0; y <= h; y += 6) {
      ocean.lineTo(w * 0.045 + math.sin(y / 38) * 4, y);
    }
    ocean
      ..lineTo(0, h)
      ..close();
    canvas.drawPath(ocean, Paint()..color = const Color(0xFFBFE4F1));

    // Itineraire
    final pts = route;
    if (pts != null && pts.length > 1) {
      final path = Path()..moveTo(pts.first.dx * w, pts.first.dy * h);
      for (final p in pts.skip(1)) {
        path.lineTo(p.dx * w, p.dy * h);
      }
      canvas.drawPath(
        path,
        Paint()
          ..color = AppColors.navy.withValues(alpha: 0.12)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 13
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
      final bounds = path.getBounds().inflate(2);
      canvas.drawPath(
        path,
        Paint()
          ..shader = AppColors.gradient.createShader(bounds)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 6
          ..strokeCap = StrokeCap.round
          ..strokeJoin = StrokeJoin.round,
      );
    }
  }

  @override
  bool shouldRepaint(covariant MapPainter oldDelegate) =>
      oldDelegate.route != route;
}

class CarMarker extends StatelessWidget {
  final bool active;
  const CarMarker({super.key, this.active = false});

  @override
  Widget build(BuildContext context) {
    final s = active ? 44.0 : 34.0;
    return Center(
      child: Container(
        width: s,
        height: s,
        decoration: BoxDecoration(
          color: AppColors.taxi,
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white, width: 3),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.2),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Icon(
          Icons.local_taxi_rounded,
          size: active ? 22 : 17,
          color: AppColors.navy,
        ),
      ),
    );
  }
}

class StartDot extends StatelessWidget {
  const StartDot({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.teal, width: 6),
        boxShadow: kSoftShadow,
      ),
    );
  }
}

class DestinationPin extends StatelessWidget {
  const DestinationPin({super.key});

  @override
  Widget build(BuildContext context) {
    return const Icon(
      Icons.location_on_rounded,
      size: 46,
      color: AppColors.navy,
      shadows: [Shadow(color: Color(0x40000000), blurRadius: 8)],
    );
  }
}

/// Point bleu anime de la position utilisateur.
class PulseDot extends StatefulWidget {
  const PulseDot({super.key});

  @override
  State<PulseDot> createState() => _PulseDotState();
}

class _PulseDotState extends State<PulseDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2000),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) {
        final v = _c.value;
        return Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 20 + 66 * v,
              height: 20 + 66 * v,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.teal.withValues(alpha: 0.35 * (1 - v)),
              ),
            ),
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: AppColors.teal,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 3),
                boxShadow: kSoftShadow,
              ),
            ),
          ],
        );
      },
    );
  }
}

// ===================== lib/main.dart =====================

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
  );
  runApp(const TaxiApp());
}

class TaxiApp extends StatelessWidget {
  const TaxiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: appLang,
      builder: (context, lang, _) => MaterialApp(
        title: 'TAXI RIM',
        debugShowCheckedModeBanner: false,
        theme: buildTheme(),
        builder: (context, child) => Directionality(
          textDirection: appDirection,
          child: child ?? const SizedBox(),
        ),
        home: const SplashScreen(),
      ),
    );
  }
}

// ===================== lib/screens/splash_screen.dart =====================

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
  )..forward();

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 2800), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(fadeRoute(const HomeScreen()));
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  Widget _glow(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [color.withValues(alpha: 0.35), color.withValues(alpha: 0)],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.night),
        child: Stack(
          children: [
            Positioned(top: -80, right: -60, child: _glow(260, AppColors.teal)),
            Positioned(
                bottom: -100, left: -80, child: _glow(300, AppColors.cyan)),
            Center(
              child: AnimatedBuilder(
                animation: _c,
                builder: (context, _) {
                  final scale = Curves.easeOutBack.transform(_c.value);
                  final fade = Curves.easeOut.transform(_c.value);
                  return Opacity(
                    opacity: fade,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Transform.scale(
                          scale: 0.6 + 0.4 * scale,
                          child: Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              gradient: AppColors.gradient,
                              borderRadius: BorderRadius.circular(30),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.teal.withValues(alpha: 0.5),
                                  blurRadius: 40,
                                  offset: const Offset(0, 12),
                                ),
                              ],
                            ),
                            child: const Icon(Icons.local_taxi_rounded,
                                color: Colors.white, size: 52),
                          ),
                        ),
                        const SizedBox(height: 26),
                        Text(
                          tr('appName'),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 5,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          tr('tagline'),
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.7),
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 40),
                        SizedBox(
                          width: 140,
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(4),
                            child: LinearProgressIndicator(
                              value: _c.value,
                              minHeight: 4,
                              backgroundColor: Colors.white.withValues(alpha: 0.12),
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                  AppColors.teal),
                            ),
                          ),
                        ),
                      ],
                    ),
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

// ===================== lib/screens/home_screen.dart =====================

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: appLang,
      builder: (context, lang, _) => _HomeView(lang: lang),
    );
  }
}

class _HomeView extends StatelessWidget {
  final String lang;
  const _HomeView({required this.lang});

  void _openSearch(BuildContext context) {
    Navigator.of(context).push(fadeRoute(const SearchScreen()));
  }

  void _openPlace(BuildContext context, Place p) {
    Navigator.of(context).push(fadeRoute(RideSelectScreen(place: p)));
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).padding.bottom;
    return Scaffold(
      body: Stack(
        children: [
          const Positioned.fill(
            child: FakeMap(
              userPos: Offset(0.42, 0.30),
              idleCars: [
                Offset(0.30, 0.16),
                Offset(0.55, 0.40),
                Offset(0.75, 0.22),
                Offset(0.90, 0.40),
                Offset(0.55, 0.08),
              ],
            ),
          ),
          // Degrade sous la barre d'etat
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 140,
            child: IgnorePointer(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.bg.withValues(alpha: 0.9),
                      AppColors.bg.withValues(alpha: 0),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Row(
                children: [
                  RoundIconButton(
                    icon: Icons.menu_rounded,
                    glass: true,
                    onTap: () => showDemoSnack(context, tr('menuDemo')),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Glass(
                      radius: 18,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 13),
                      child: Row(
                        children: [
                          const Icon(Icons.location_on_rounded,
                              color: AppColors.teal, size: 18),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              tr('currentArea'),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                                color: AppColors.ink,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  GestureDetector(
                    onTap: () => appLang.value = isArabic ? 'fr' : 'ar',
                    child: Glass(
                      radius: 24,
                      padding: EdgeInsets.zero,
                      child: SizedBox(
                        width: 48,
                        height: 48,
                        child: Center(
                          child: Text(
                            isArabic ? 'FR' : 'ع',
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 16,
                              color: AppColors.navy,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            left: 12,
            right: 12,
            bottom: 12 + bottomInset,
            child: Glass(
              radius: 30,
              opacity: 0.84,
              padding: const EdgeInsets.all(18),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              tr('greeting'),
                              style: const TextStyle(
                                color: AppColors.muted,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              tr('readyTitle'),
                              style: const TextStyle(
                                color: AppColors.ink,
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const _NearbyBadge(),
                    ],
                  ),
                  const SizedBox(height: 14),
                  _SearchBar(onTap: () => _openSearch(context)),
                  const SizedBox(height: 12),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _QuickChip(
                          icon: Icons.home_rounded,
                          label: tr('home'),
                          onTap: () => _openPlace(context, kHome),
                        ),
                        const SizedBox(width: 8),
                        _QuickChip(
                          icon: Icons.work_rounded,
                          label: tr('work'),
                          onTap: () => _openPlace(context, kWork),
                        ),
                        const SizedBox(width: 8),
                        _QuickChip(
                          icon: Icons.flight_takeoff_rounded,
                          label: tr('airport'),
                          onTap: () => _openPlace(context, kPlaces[0]),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    tr('services'),
                    style: const TextStyle(
                      color: AppColors.ink,
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _ServiceTile(
                        icon: Icons.local_taxi_rounded,
                        label: tr('srvTaxi'),
                        highlight: true,
                        onTap: () => _openSearch(context),
                      ),
                      const SizedBox(width: 10),
                      _ServiceTile(
                        icon: Icons.groups_rounded,
                        label: tr('srvShared'),
                        onTap: () => _openSearch(context),
                      ),
                      const SizedBox(width: 10),
                      _ServiceTile(
                        icon: Icons.workspace_premium_rounded,
                        label: tr('srvPremium'),
                        onTap: () => _openSearch(context),
                      ),
                      const SizedBox(width: 10),
                      _ServiceTile(
                        icon: Icons.inventory_2_rounded,
                        label: tr('srvDelivery'),
                        onTap: () => showDemoSnack(context, tr('soon')),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const _SafetyBanner(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NearbyBadge extends StatelessWidget {
  const _NearbyBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.teal.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: AppColors.teal,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          Text(
            '12 ${tr('nearbyShort')}',
            style: const TextStyle(
              color: AppColors.tealDark,
              fontSize: 11,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  final VoidCallback onTap;
  const _SearchBar({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 58,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: kSoftShadow,
        ),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                gradient: AppColors.gradient,
                borderRadius: BorderRadius.circular(13),
              ),
              child: const Icon(Icons.search_rounded, color: Colors.white),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                tr('whereTo'),
                style: const TextStyle(
                  color: AppColors.muted,
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(
                color: AppColors.soft,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.schedule_rounded,
                      size: 14, color: AppColors.navy),
                  const SizedBox(width: 4),
                  Text(
                    tr('now'),
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.navy,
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

class _QuickChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _QuickChip(
      {required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.9),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.line),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: AppColors.teal),
            const SizedBox(width: 6),
            Text(
              label,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColors.ink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ServiceTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool highlight;
  final VoidCallback onTap;
  const _ServiceTile({
    required this.icon,
    required this.label,
    required this.onTap,
    this.highlight = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            gradient: highlight ? AppColors.gradient : null,
            color: highlight ? null : Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: highlight ? null : Border.all(color: AppColors.line),
          ),
          child: Column(
            children: [
              Icon(icon,
                  size: 26, color: highlight ? Colors.white : AppColors.navy),
              const SizedBox(height: 6),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: highlight ? Colors.white : AppColors.ink,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SafetyBanner extends StatelessWidget {
  const _SafetyBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.navy, AppColors.navyDeep],
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.teal.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.shield_rounded, color: AppColors.teal),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tr('safeTrip'),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  tr('safeTripSub'),
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.7),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right_rounded,
              color: Colors.white.withValues(alpha: 0.5)),
        ],
      ),
    );
  }
}

// ===================== lib/screens/search_screen.dart =====================

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _ctrl = TextEditingController();
  String _q = '';

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  List<Place> get _results {
    final all = <Place>[kHome, kWork, ...kPlaces];
    if (_q.trim().isEmpty) return all;
    final q = _q.toLowerCase();
    return all
        .where((p) =>
            p.fr.toLowerCase().contains(q) ||
            p.ar.contains(_q) ||
            p.subFr.toLowerCase().contains(q))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final results = _results;
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Row(
                children: [
                  RoundIconButton(
                    icon: Icons.arrow_back_rounded,
                    onTap: () => Navigator.of(context).pop(),
                  ),
                  const SizedBox(width: 14),
                  Text(
                    tr('searchTitle'),
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      color: AppColors.ink,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: kSoftShadow,
                ),
                child: Row(
                  children: [
                    Column(
                      children: [
                        Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.teal, width: 3),
                          ),
                        ),
                        Container(width: 2, height: 36, color: AppColors.line),
                        Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                            color: AppColors.navy,
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            height: 48,
                            child: Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: Text(
                                tr('myPosition'),
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.ink,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                          ),
                          const Divider(height: 1, color: AppColors.line),
                          TextField(
                            controller: _ctrl,
                            autofocus: true,
                            onChanged: (v) => setState(() => _q = v),
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontSize: 15,
                            ),
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: tr('searchHint'),
                              hintStyle:
                                  const TextStyle(color: AppColors.muted),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 8),
              child: Text(
                tr('suggestions'),
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                  color: AppColors.ink,
                ),
              ),
            ),
            Expanded(
              child: results.isEmpty
                  ? Center(
                      child: Text(tr('noResult'),
                          style: const TextStyle(color: AppColors.muted)),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: results.length,
                      itemBuilder: (context, i) => _PlaceRow(
                        place: results[i],
                        onTap: () => Navigator.of(context).push(
                            fadeRoute(RideSelectScreen(place: results[i]))),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlaceRow extends StatelessWidget {
  final Place place;
  final VoidCallback onTap;
  const _PlaceRow({required this.place, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColors.line),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.teal.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(place.icon, color: AppColors.tealDark),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    place.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 15,
                      color: AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    place.sub,
                    style:
                        const TextStyle(color: AppColors.muted, fontSize: 12),
                  ),
                ],
              ),
            ),
            Text(
              '${place.km.toStringAsFixed(1)} ${tr('km')}',
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                color: AppColors.muted,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ===================== lib/screens/ride_select_screen.dart =====================

class RideSelectScreen extends StatefulWidget {
  final Place place;
  const RideSelectScreen({super.key, required this.place});

  @override
  State<RideSelectScreen> createState() => _RideSelectScreenState();
}

class _RideSelectScreenState extends State<RideSelectScreen> {
  int _sel = 0;
  int _pay = 0;
  int? _offer;

  RideType get _ride => kRides[_sel];
  int get _basePrice => _ride.priceFor(widget.place.km);
  int get _price => _offer ?? _basePrice;

  void _changeOffer(int delta) {
    final min = (_basePrice * 0.7 / 10).round() * 10;
    final max = (_basePrice * 1.5 / 10).round() * 10;
    var next = _price + delta;
    if (next < min) next = min;
    if (next > max) next = max;
    setState(() => _offer = next);
  }

  void _confirm() {
    Navigator.of(context).push(fadeRoute(FindingDriverScreen(
      booking: Booking(
        place: widget.place,
        ride: _ride,
        price: _price,
        payment: kPayments[_pay],
      ),
    )));
  }

  @override
  Widget build(BuildContext context) {
    final place = widget.place;
    final bottomInset = MediaQuery.of(context).padding.bottom;
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, c) {
          final mapH = c.maxHeight * 0.36;
          return Stack(
            children: [
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: mapH + 30,
                child: const FakeMap(route: kRoute),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                  child: Row(
                    children: [
                      RoundIconButton(
                        icon: Icons.arrow_back_rounded,
                        onTap: () => Navigator.of(context).pop(),
                      ),
                      const Spacer(),
                      Glass(
                        radius: 16,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 10),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.timer_outlined,
                                size: 16, color: AppColors.teal),
                            const SizedBox(width: 6),
                            Text(
                              '${place.minutes} ${tr('min')} · ${place.km.toStringAsFixed(1)} ${tr('km')}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 13,
                                color: AppColors.ink,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: mapH,
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(30)),
                    boxShadow: kSoftShadow,
                  ),
                  child: Column(
                    children: [
                      const SizedBox(height: 10),
                      const SheetHandle(),
                      Expanded(
                        child: ListView(
                          padding: const EdgeInsets.fromLTRB(20, 14, 20, 12),
                          children: [
                            _RouteSummary(place: place),
                            const SizedBox(height: 18),
                            Text(tr('chooseRide'), style: _title),
                            const SizedBox(height: 10),
                            for (var i = 0; i < kRides.length; i++)
                              _RideTile(
                                ride: kRides[i],
                                km: place.km,
                                selected: i == _sel,
                                onTap: () => setState(() {
                                  _sel = i;
                                  _offer = null;
                                }),
                              ),
                            const SizedBox(height: 8),
                            Text(tr('payment'), style: _title),
                            const SizedBox(height: 10),
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: [
                                  for (var i = 0; i < kPayments.length; i++)
                                    Padding(
                                      padding: const EdgeInsetsDirectional.only(
                                          end: 8),
                                      child: _PayChip(
                                        method: kPayments[i],
                                        selected: i == _pay,
                                        onTap: () => setState(() => _pay = i),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 16),
                            _OfferRow(
                              price: _price,
                              onMinus: () => _changeOffer(-10),
                              onPlus: () => _changeOffer(10),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsets.fromLTRB(20, 4, 20, 16 + bottomInset),
                        child: GradientButton(
                          label: '${tr('confirm')} · ${_ride.name}',
                          onTap: _confirm,
                          trailing: Text(
                            '$_price MRU',
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w900,
                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

const TextStyle _title = TextStyle(
  fontSize: 15,
  fontWeight: FontWeight.w800,
  color: AppColors.ink,
);

class _RouteSummary extends StatelessWidget {
  final Place place;
  const _RouteSummary({required this.place});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.soft,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(tr('from'),
                    style:
                        const TextStyle(color: AppColors.muted, fontSize: 11)),
                const SizedBox(height: 2),
                Text(
                  tr('myPosition'),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      fontWeight: FontWeight.w800, color: AppColors.ink),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Icon(Icons.arrow_forward_rounded,
                color: AppColors.teal, size: 20),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(tr('to'),
                    style:
                        const TextStyle(color: AppColors.muted, fontSize: 11)),
                const SizedBox(height: 2),
                Text(
                  place.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      fontWeight: FontWeight.w800, color: AppColors.ink),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _RideTile extends StatelessWidget {
  final RideType ride;
  final double km;
  final bool selected;
  final VoidCallback onTap;
  const _RideTile({
    required this.ride,
    required this.km,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: selected ? AppColors.teal.withValues(alpha: 0.07) : Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected ? AppColors.teal : AppColors.line,
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: selected ? AppColors.navy : AppColors.soft,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                ride.icon,
                color: selected ? AppColors.taxi : AppColors.navy,
                size: 28,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          ride.name,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 15,
                            color: AppColors.ink,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Icon(Icons.person_rounded,
                          size: 14, color: AppColors.muted),
                      Text(
                        '${ride.seats}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors.muted,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${ride.desc} · ${ride.eta} ${tr('min')}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style:
                        const TextStyle(color: AppColors.muted, fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${ride.priceFor(km)} MRU',
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 15,
                    color: AppColors.ink,
                  ),
                ),
                if (ride.perSeat)
                  Text(
                    tr('perSeat'),
                    style:
                        const TextStyle(fontSize: 11, color: AppColors.muted),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _PayChip extends StatelessWidget {
  final PayMethod method;
  final bool selected;
  final VoidCallback onTap;
  const _PayChip(
      {required this.method, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        decoration: BoxDecoration(
          color: selected ? method.color.withValues(alpha: 0.1) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? method.color : AppColors.line,
            width: selected ? 2 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(method.icon, size: 18, color: method.color),
            const SizedBox(width: 8),
            Text(
              method.name,
              style: const TextStyle(
                fontWeight: FontWeight.w800,
                fontSize: 13,
                color: AppColors.ink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OfferRow extends StatelessWidget {
  final int price;
  final VoidCallback onMinus;
  final VoidCallback onPlus;
  const _OfferRow(
      {required this.price, required this.onMinus, required this.onPlus});

  Widget _btn(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.line),
        ),
        child: Icon(icon, size: 18, color: AppColors.navy),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.taxi.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          const Icon(Icons.local_offer_rounded, color: Color(0xFFB7860B)),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tr('proposePrice'),
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    color: AppColors.ink,
                  ),
                ),
                Text(
                  tr('proposeSub'),
                  style: const TextStyle(fontSize: 11, color: AppColors.muted),
                ),
              ],
            ),
          ),
          _btn(Icons.remove_rounded, onMinus),
          SizedBox(
            width: 64,
            child: Text(
              '$price',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.w900,
                fontSize: 16,
                color: AppColors.ink,
              ),
            ),
          ),
          _btn(Icons.add_rounded, onPlus),
        ],
      ),
    );
  }
}

// ===================== lib/screens/finding_driver_screen.dart =====================

class FindingDriverScreen extends StatefulWidget {
  final Booking booking;
  const FindingDriverScreen({super.key, required this.booking});

  @override
  State<FindingDriverScreen> createState() => _FindingDriverScreenState();
}

class _FindingDriverScreenState extends State<FindingDriverScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _radar = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2400),
  )..repeat();

  int _step = 0;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 1400), () => _setStep(1));
    Future.delayed(const Duration(milliseconds: 2900), () => _setStep(2));
    Future.delayed(const Duration(milliseconds: 4200), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
          fadeRoute(TripScreen(booking: widget.booking)));
    });
  }

  void _setStep(int s) {
    if (!mounted) return;
    setState(() => _step = s);
  }

  @override
  void dispose() {
    _radar.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final b = widget.booking;
    final steps = [tr('step1'), tr('step2'), tr('step3')];
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppColors.night),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const Spacer(),
                SizedBox(
                  width: 300,
                  height: 300,
                  child: AnimatedBuilder(
                    animation: _radar,
                    builder: (context, _) => _buildRadar(_radar.value),
                  ),
                ),
                const SizedBox(height: 36),
                Text(
                  tr('searching'),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 350),
                  child: Text(
                    steps[_step],
                    key: ValueKey<int>(_step),
                    style: TextStyle(
                      color: _step == 2
                          ? AppColors.teal
                          : Colors.white.withValues(alpha: 0.7),
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 28),
                Glass(
                  dark: true,
                  opacity: 0.35,
                  shadow: false,
                  radius: 20,
                  child: Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: AppColors.taxi.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(b.ride.icon, color: AppColors.taxi),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              b.place.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              '${b.ride.name} · ${b.payment.name}',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.6),
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        '${b.price} MRU',
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: OutlinedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: BorderSide(color: Colors.white.withValues(alpha: 0.3)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    child: Text(
                      tr('cancel'),
                      style: const TextStyle(
                          fontWeight: FontWeight.w700, fontSize: 15),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRadar(double t) {
    final rings = <Widget>[];
    for (var k = 0; k < 3; k++) {
      final v = (t + k / 3) % 1.0;
      final size = 90 + 210 * v;
      rings.add(Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.teal.withValues(alpha: 0.08 * (1 - v)),
          border: Border.all(
            color: AppColors.teal.withValues(alpha: 0.7 * (1 - v)),
            width: 1.5,
          ),
        ),
      ));
    }
    final cars = <Widget>[];
    for (var k = 0; k < 3; k++) {
      final angle = t * 2 * math.pi * 0.35 + k * 2 * math.pi / 3;
      final r = 105 + 12 * math.sin(t * 2 * math.pi + k);
      cars.add(Transform.translate(
        offset: Offset(math.cos(angle) * r, math.sin(angle) * r),
        child: const SizedBox(width: 38, height: 38, child: CarMarker()),
      ));
    }
    return Stack(
      alignment: Alignment.center,
      children: [
        ...rings,
        ...cars,
        Container(
          width: 88,
          height: 88,
          decoration: BoxDecoration(
            gradient: AppColors.gradient,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: AppColors.teal.withValues(alpha: 0.55),
                blurRadius: 30,
              ),
            ],
          ),
          child: const Icon(Icons.person_pin_circle_rounded,
              color: Colors.white, size: 42),
        ),
      ],
    );
  }
}

// ===================== lib/screens/trip_screen.dart =====================

class TripScreen extends StatefulWidget {
  final Booking booking;
  const TripScreen({super.key, required this.booking});

  @override
  State<TripScreen> createState() => _TripScreenState();
}

class _TripScreenState extends State<TripScreen> with TickerProviderStateMixin {
  late final AnimationController _approach;
  late final AnimationController _ride;
  int _phase = 0; // 0 = chauffeur en approche, 1 = course en cours
  bool _done = false;

  @override
  void initState() {
    super.initState();
    _approach = AnimationController(
        vsync: this, duration: const Duration(seconds: 7));
    _ride = AnimationController(
        vsync: this, duration: const Duration(seconds: 10));
    _approach.addStatusListener((s) {
      if (s == AnimationStatus.completed && mounted && _phase == 0) {
        setState(() => _phase = 1);
        _ride.forward();
      }
    });
    _ride.addStatusListener((s) {
      if (s == AnimationStatus.completed) _finish();
    });
    _approach.forward();
  }

  void _finish() {
    if (!mounted || _done) return;
    _done = true;
    Future.delayed(const Duration(milliseconds: 600), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
          fadeRoute(RatingScreen(booking: widget.booking)));
    });
  }

  void _skip() {
    if (_phase == 0) {
      _approach.animateTo(1.0, duration: const Duration(milliseconds: 500));
    } else {
      _ride.animateTo(1.0, duration: const Duration(milliseconds: 700));
    }
  }

  @override
  void dispose() {
    _approach.dispose();
    _ride.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final b = widget.booking;
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, c) {
          final mapH = c.maxHeight * 0.44;
          return AnimatedBuilder(
            animation: Listenable.merge([_approach, _ride]),
            builder: (context, _) {
              final carPos = _phase == 0
                  ? pointAlong(kApproach, _approach.value)
                  : pointAlong(kRoute, _ride.value);
              final int eta = _phase == 0
                  ? math.max(1, (3 * (1 - _approach.value)).ceil())
                  : math.max(1, (b.place.minutes * (1 - _ride.value)).ceil());
              final progress = _phase == 0
                  ? _approach.value * 0.25
                  : 0.25 + _ride.value * 0.75;
              return Stack(
                children: [
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    height: mapH + 30,
                    child: FakeMap(route: kRoute, carPos: carPos),
                  ),
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                      child: Row(
                        children: [
                          Expanded(
                            child: Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: Glass(
                                radius: 18,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 12),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      width: 8,
                                      height: 8,
                                      decoration: const BoxDecoration(
                                        color: AppColors.teal,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      _phase == 0
                                          ? tr('driverOnWay')
                                          : tr('inProgress'),
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w800,
                                        fontSize: 13,
                                        color: AppColors.ink,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          RoundIconButton(
                            icon: Icons.sos,
                            color: AppColors.danger,
                            iconColor: Colors.white,
                            onTap: () => showDemoSnack(context, tr('sosMsg')),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    top: mapH,
                    left: 0,
                    right: 0,
                    bottom: 0,
                    child: _panel(b, eta, progress),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }

  Widget _panel(Booking b, int eta, double progress) {
    final bottomInset = MediaQuery.of(context).padding.bottom;
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        boxShadow: kSoftShadow,
      ),
      child: ListView(
        padding: EdgeInsets.fromLTRB(20, 10, 20, 16 + bottomInset),
        children: [
          const SheetHandle(),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _phase == 0
                          ? tr('driverFound')
                          : '${tr('onTrip')} ${b.place.name}',
                      maxLines: 2,
                      style: const TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${_phase == 0 ? tr('arriving') : tr('arrivalIn')} $eta ${tr('min')}',
                      style: const TextStyle(
                          color: AppColors.muted, fontSize: 13),
                    ),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  gradient: AppColors.gradient,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Text(
                      '$eta',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Text(
                      tr('min'),
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.8),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6,
              backgroundColor: AppColors.line,
              valueColor: const AlwaysStoppedAnimation<Color>(AppColors.teal),
            ),
          ),
          const SizedBox(height: 18),
          const _DriverCard(),
          const SizedBox(height: 14),
          if (_phase == 0) const _SecurityCode() else const _LiveShare(),
          const SizedBox(height: 18),
          Row(
            children: [
              _TripAction(
                icon: Icons.call_rounded,
                label: tr('call'),
                color: AppColors.teal,
                onTap: () => showDemoSnack(context, tr('callMsg')),
              ),
              _TripAction(
                icon: Icons.chat_bubble_rounded,
                label: tr('message'),
                color: AppColors.cyan,
                onTap: () => showDemoSnack(context, tr('msgMsg')),
              ),
              _TripAction(
                icon: Icons.ios_share_rounded,
                label: tr('share'),
                color: AppColors.navy,
                onTap: () => showDemoSnack(context, tr('shareMsg')),
              ),
              _TripAction(
                icon: Icons.sos,
                label: tr('sos'),
                color: AppColors.danger,
                onTap: () => showDemoSnack(context, tr('sosMsg')),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.line),
            ),
            child: Row(
              children: [
                Icon(b.payment.icon, color: b.payment.color),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    '${b.payment.name} · ${b.ride.name}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppColors.ink,
                    ),
                  ),
                ),
                Text(
                  '${b.price} MRU',
                  style: const TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                    color: AppColors.navy,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Center(
            child: TextButton.icon(
              onPressed: _skip,
              icon: const Icon(Icons.fast_forward_rounded,
                  color: AppColors.muted),
              label: Text(
                tr('skipDemo'),
                style: const TextStyle(color: AppColors.muted),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _DriverCard extends StatelessWidget {
  const _DriverCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.soft,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: const BoxDecoration(
              gradient: AppColors.gradient,
              shape: BoxShape.circle,
            ),
            child: const Center(
              child: Text(
                driverInitials,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 18,
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  driverName,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 3),
                Row(
                  children: [
                    const Icon(Icons.star_rounded,
                        size: 16, color: AppColors.taxi),
                    const SizedBox(width: 3),
                    Flexible(
                      child: Text(
                        '4.9 · 1 240 ${tr('rides')}',
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: AppColors.muted,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                driverCar,
                style: const TextStyle(color: AppColors.muted, fontSize: 11),
              ),
              const SizedBox(height: 6),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: AppColors.navy, width: 1.5),
                ),
                child: const Text(
                  driverPlate,
                  textDirection: TextDirection.ltr,
                  style: TextStyle(
                    fontWeight: FontWeight.w900,
                    fontSize: 13,
                    letterSpacing: 1,
                    color: AppColors.navy,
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

class _SecurityCode extends StatelessWidget {
  const _SecurityCode();

  @override
  Widget build(BuildContext context) {
    const digits = ['4', '8', '2', '7'];
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.teal.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          const Icon(Icons.verified_user_rounded, color: AppColors.teal),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tr('tripCode'),
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    color: AppColors.ink,
                  ),
                ),
                Text(
                  tr('tripCodeSub'),
                  style: const TextStyle(fontSize: 11, color: AppColors.muted),
                ),
              ],
            ),
          ),
          Directionality(
            textDirection: TextDirection.ltr,
            child: Row(
              children: [
                for (final d in digits)
                  Container(
                    margin: const EdgeInsets.only(left: 4),
                    width: 28,
                    height: 36,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      boxShadow: kSoftShadow,
                    ),
                    child: Center(
                      child: Text(
                        d,
                        style: const TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 16,
                          color: AppColors.navy,
                        ),
                      ),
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

class _LiveShare extends StatelessWidget {
  const _LiveShare();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cyan.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          const Icon(Icons.people_alt_rounded, color: AppColors.navy),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  tr('sharedWith'),
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    color: AppColors.ink,
                  ),
                ),
                Text(
                  tr('sharedWithSub'),
                  style: const TextStyle(fontSize: 11, color: AppColors.muted),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.danger,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Text(
              'LIVE',
              style: TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TripAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;
  const _TripAction({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: color),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: AppColors.ink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ===================== lib/screens/rating_screen.dart =====================

class RatingScreen extends StatefulWidget {
  final Booking booking;
  const RatingScreen({super.key, required this.booking});

  @override
  State<RatingScreen> createState() => _RatingScreenState();
}

class _RatingScreenState extends State<RatingScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..forward();

  int _stars = 5;
  int _tip = 0;
  static const List<int> _tips = [0, 20, 50, 100];

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  void _done() {
    final messenger = ScaffoldMessenger.of(context);
    Navigator.of(context).popUntil((r) => r.isFirst);
    messenger.showSnackBar(SnackBar(
      content: Text(tr('thanks')),
      behavior: SnackBarBehavior.floating,
      backgroundColor: AppColors.navy,
    ));
  }

  @override
  Widget build(BuildContext context) {
    final b = widget.booking;
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
          children: [
            Center(
              child: ScaleTransition(
                scale: CurvedAnimation(parent: _c, curve: Curves.elasticOut),
                child: Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    gradient: AppColors.gradient,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.teal.withValues(alpha: 0.4),
                        blurRadius: 30,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: const Icon(Icons.check_rounded,
                      color: Colors.white, size: 54),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Text(
              tr('arrived'),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w900,
                color: AppColors.ink,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              b.place.name,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.muted, fontSize: 15),
            ),
            const SizedBox(height: 22),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(22),
                boxShadow: kSoftShadow,
              ),
              child: Column(
                children: [
                  _row(tr('total'), '${b.price} MRU', strong: true),
                  const Divider(height: 24, color: AppColors.line),
                  _row(tr('distance'),
                      '${b.place.km.toStringAsFixed(1)} ${tr('km')}'),
                  const SizedBox(height: 10),
                  _row(tr('duration'), '${b.place.minutes} ${tr('min')}'),
                  const SizedBox(height: 10),
                  _row(tr('payment'), b.payment.name),
                ],
              ),
            ),
            const SizedBox(height: 26),
            Text(
              tr('rateDriver'),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: AppColors.ink,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              driverName,
              textAlign: TextAlign.center,
              style: const TextStyle(color: AppColors.muted),
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 1; i <= 5; i++)
                  GestureDetector(
                    onTap: () => setState(() => _stars = i),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: AnimatedScale(
                        scale: i <= _stars ? 1.0 : 0.85,
                        duration: const Duration(milliseconds: 200),
                        child: Icon(
                          Icons.star_rounded,
                          size: 44,
                          color: i <= _stars ? AppColors.taxi : AppColors.line,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 22),
            Text(
              tr('tip'),
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w800,
                color: AppColors.ink,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                for (final t in _tips)
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _tip = t),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: _tip == t ? AppColors.navy : Colors.white,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: _tip == t ? AppColors.navy : AppColors.line,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            t == 0 ? tr('noTip') : '$t MRU',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 13,
                              color: _tip == t ? Colors.white : AppColors.ink,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 18),
            TextField(
              maxLines: 3,
              decoration: InputDecoration(
                hintText: tr('comment'),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: AppColors.line),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: const BorderSide(color: AppColors.line),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide:
                      const BorderSide(color: AppColors.teal, width: 2),
                ),
              ),
            ),
            const SizedBox(height: 24),
            GradientButton(
              label: tr('done'),
              icon: Icons.check_circle_rounded,
              onTap: _done,
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(String label, String value, {bool strong = false}) {
    return Row(
      children: [
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              color: strong ? AppColors.ink : AppColors.muted,
              fontWeight: strong ? FontWeight.w800 : FontWeight.w500,
            ),
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.w900,
            fontSize: strong ? 20 : 14,
            color: strong ? AppColors.navy : AppColors.ink,
          ),
        ),
      ],
    );
  }
}

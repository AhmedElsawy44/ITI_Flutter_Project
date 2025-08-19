class PlaceImage {
  static const String hotel1 =
      "assets/images/places/#egyptian #egypt #egyptians #thisisegypt.jpg";
  static const String hotel2 =
      "assets/images/places/⭐️Meraki Resort 4_ Хургада, Єгипет 🇪🇬….jpg";
  static const String hotel3 =
      "assets/images/places/1d9e60fe-78e5-4dae-a6a6-619b86082ce2.jpg";
  static const String hotel4 =
      "assets/images/places/4afd79d7-0f05-415f-a338-8d8465e8af18.jpg";
  static const String hotel5 =
      "assets/images/places/8f75bde6-aa65-4d25-8361-0dd9ddd8424f.jpg";
  static const String hotel6 =
      "assets/images/places/9e608b7f-9859-41d9-883b-4e4d3965fe74.jpg";
  static const String hotel7 =
      "assets/images/places/30ac07c1-08fb-4d3b-ba8f-e14f98d7bd96.jpg";
  static const String hotel8 =
      "assets/images/places/Ai Generated images of a Pharaonic-style hotel… (1).jpg";
  static const String hotel9 =
      "assets/images/places/Ai Generated images of a Pharaonic-style hotel….jpg";
  static const String hotel10 =
      "assets/images/places/be17914e-d88d-4deb-ba1d-620fa040a6d4.jpg";
  static const String hotel11 =
      "assets/images/places/Egypt nature 📍 tawila island hurghada.jpg";
  static const String hotel12 = "assets/images/places/Egypt.jpg";
  static const String hotel13 =
      "assets/images/places/Instagram @kisareva _ Отель эстетика, Алания….jpg";
  static const String hotel14 =
      "assets/images/places/Kaisol Romance Resort Sahl Hasheesh.jpg";
  static const String hotel15 = "assets/images/places/egypt.jpg";
  static const String hotel16 =
      "assets/images/places/Viagens e turismo logotipo com montanha e avião conceito _ Vetor Premium.jpg";
  static const String hotel17 =
      "assets/images/places/Mena House Hotel - Beautiful hotel close to the….jpg";
  static const String hotel18 =
      "assets/images/places/8f75bde6-aa65-4d25-8361-0dd9ddd8424f.jpg";
  static const String hotel19 =
      "assets/images/places/8f75bde6-aa65-4d25-8361-0dd9ddd8424f.jpg";

  static const List<String> allHotels = [
    hotel1,
    hotel2,
    hotel3,
    hotel4,
    hotel5,
    hotel6,
    hotel7,
    hotel8,
    hotel9,
    hotel10,
    hotel11,
    hotel12,
    hotel13,
    hotel14,
    hotel15,
    hotel16,
    hotel17,
    hotel18,
    hotel19,
  ];

  // دالة جديدة لتحويل id إلى مسار الصورة
  static String getImageFromId(String id) {
    switch (id) {
      case 'hotel1':
        return hotel1;
      case 'hotel2':
        return hotel2;
      case 'hotel3':
        return hotel3;
      case 'hotel4':
        return hotel4;
      case 'hotel5':
        return hotel5;
      case 'hotel6':
        return hotel6;
      case 'hotel7':
        return hotel7;
      case 'hotel8':
        return hotel8;
      case 'hotel9':
        return hotel9;
      case 'hotel10':
        return hotel10;
      case 'hotel11':
        return hotel11;
      case 'hotel12':
        return hotel12;
      case 'hotel13':
        return hotel13;
      case 'hotel14':
        return hotel14;
      case 'hotel15':
        return hotel15;
      case 'hotel16':
        return hotel16;
      case 'hotel17':
        return hotel17;
      case 'hotel18':
        return hotel18;
      case 'hotel19':
        return hotel19;
      default:
        return hotel1; // صورة افتراضية
    }
  }

  // أو باستخدام Map للكفاءة
  static final Map<String, String> _imageMap = {
    'hotel1': hotel1,
    'hotel2': hotel2,
    'hotel3': hotel3,
    'hotel4': hotel4,
    'hotel5': hotel5,
    'hotel6': hotel6,
    'hotel7': hotel7,
    'hotel8': hotel8,
    'hotel9': hotel9,
    'hotel10': hotel10,
    'hotel11': hotel11,
    'hotel12': hotel12,
    'hotel13': hotel13,
    'hotel14': hotel14,
    'hotel15': hotel15,
    'hotel16': hotel16,
    'hotel17': hotel17,
    'hotel18': hotel18,
    'hotel19': hotel19,
  };

  static String getImageFromIdMap(String id) {
    return _imageMap[id] ?? hotel1; // صورة افتراضية إذا لم يجد
  }
}

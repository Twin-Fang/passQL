import 'package:cupertino_ui/cupertino_ui.dart';

/// 뜻 > 아이콘 사전: 같은 뜻은 앱 전체에서 같은 아이콘 하나 (#1181)
/// PRO 등급 표시 자체는 아이콘 대신 PassqlProIcon(젬 그림)
abstract final class PassqlSemanticIcons {
  // 풀이 결과
  static const IconData wrongAnswer = CupertinoIcons.xmark_circle_fill;
  static const IconData correctAnswer = CupertinoIcons.checkmark_circle_fill;

  // 문제 표시
  static const IconData bookmark = CupertinoIcons.star_fill;
  static const IconData memorize = CupertinoIcons.bookmark_fill;

  // 반짝임은 AI 전용 (DEC-0059, design_system_rules_test 가 강제)
  static const IconData ai = CupertinoIcons.sparkles;
  static const IconData latestTrend = CupertinoIcons.flame_fill;

  // PRO 전용 기능 잠김 (등급 표시는 PassqlProIcon)
  static const IconData proLocked = CupertinoIcons.lock_fill;

  // 공부 메뉴
  static const IconData studyGuide = CupertinoIcons.map_fill;
  static const IconData mockExam = CupertinoIcons.doc_text_fill;
  static const IconData concept = CupertinoIcons.lightbulb_fill;

  // 앱 기능
  static const IconData notification = CupertinoIcons.bell_fill;
  static const IconData settings = CupertinoIcons.gear;

  // 계정·이용권 줄
  static const IconData nickname = CupertinoIcons.person;
  static const IconData loginMethod =
      CupertinoIcons.person_crop_circle_badge_checkmark;
  static const IconData date = CupertinoIcons.calendar;
  static const IconData number = CupertinoIcons.number;
  static const IconData pass = CupertinoIcons.ticket_fill;
  static const IconData passOffer = CupertinoIcons.tag;
  static const IconData purchaseHistory = CupertinoIcons.list_bullet;
  static const IconData purchaseRestore = CupertinoIcons.arrow_clockwise;
  static const IconData promoCode = CupertinoIcons.gift;
}

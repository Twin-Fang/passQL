import 'package:material_ui/material_ui.dart';

import '../../../core/utils/date_format.dart';
import '../../../data/models/exam/exam_schedule_response.dart';
import '../../../data/models/member/member_plan_response.dart';
import '../../design/design.dart';
import 'pro_benefits.dart';

/// 사면 받게 될 내 PRO 탑승권 미리보기 (#993)
/// 한 번만 보이는 값: 고른 이용권 만료일은 이용권 카드, 시험까지 남은 날은 시트 머리 제목
class ProOfferTicketPreview extends StatelessWidget {
  const ProOfferTicketPreview({
    super.key,
    required this.nickname,
    required this.examSchedule,
    required this.selectedOption,
    required this.benefits,
  });

  /// 수험생 칸
  final String nickname;

  /// 목적지 (없으면 SQLD)
  final ExamScheduleResponse? examSchedule;
  final PassOption? selectedOption;
  final List<ProBenefit> benefits;

  @override
  Widget build(BuildContext context) {
    final schedule = examSchedule;
    final selectedOption = this.selectedOption;
    return PassqlPassTicket(
      tier: PassqlPassTicketTier.pro,
      destination: schedule == null
          ? 'SQLD'
          : '${schedule.certType} ${schedule.round}회',
      fields: [PassqlPassTicketField('수험생', nickname)],
      benefitIcons: [for (final benefit in benefits) benefit.icon],
      stubLabel: 'PRO',
      hasSweep: true,
      hasHolo: true,
      isFloating: true,
      semanticLabel: selectedOption == null
          ? 'passQL PRO PASS 미리보기'
          : 'passQL PRO PASS 미리보기, ${formatDottedDate(selectedOption.expiresAtIfPurchased)}까지',
    );
  }
}

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../router/app_routes.dart';
import '../../design/design.dart';
import '../../providers/pro_ui_providers.dart';
import '../../widgets/account/account_info_section.dart';
import '../../widgets/account/account_pass_section.dart';
import '../../widgets/account/promo_code_section.dart';
import '../../widgets/settings/settings_group.dart';

/// 계정·이용권 관리 (#816, 프로필 계정 줄 `관리`에서 진입)
/// 내 계정(항상) > 이용권·프로모션 코드(결제 UI 대상일 때만) > 로그아웃·탈퇴는 설정으로
class AccountPage extends ConsumerWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isBillingUiTarget = ref.watch(isBillingUiTargetProvider);
    return Scaffold(
      // 이용권 묶음 유무와 상관없이 한 이름
      appBar: const PassqlNavBar(title: '내 계정', leading: PassqlNavLeading.back),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(PassqlSpacing.md),
        child: PassqlRevealColumn(
          children: [
            const AccountInfoSection(),
            if (isBillingUiTarget) ...const [
              SizedBox(height: PassqlSpacing.xl),
              AccountPassSection(),
              SizedBox(height: PassqlSpacing.xl),
              PromoCodeSection(),
            ],
            const SizedBox(height: PassqlSpacing.xl),
            // 로그아웃·탈퇴는 설정 한 곳에만 둠 (확인 창·탈퇴 흐름 중복 방지)
            SettingsGroup(
              footer: '로그아웃과 회원 탈퇴는 설정에 있어요',
              children: [
                SettingsRow(
                  icon: PassqlSemanticIcons.settings,
                  title: '설정',
                  onTap: () => context.push(AppRoutes.settings),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

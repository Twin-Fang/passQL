import SettingsRow from "../components/SettingsRow";
import SettingsSection from "../components/SettingsSection";
import SubpageLayout from "../components/SubpageLayout";
import { useBusinessInfoLines } from "../hooks/useBusinessInfoLines";
import { SETTINGS_ROW_ICONS } from "../constants/settingsRowIcons";

// 사업자 정보 줄 종류 > 아이콘
const BUSINESS_LINE_ICONS = {
  companyName: SETTINGS_ROW_ICONS.company,
  representativeName: SETTINGS_ROW_ICONS.representative,
  registrationNumber: SETTINGS_ROW_ICONS.number,
  mailOrderSalesNumber: SETTINGS_ROW_ICONS.mailOrderSales,
} as const;

/** 앱 정보 서브페이지 (#658): 버전 > 사업자 정보(값 있을 때) */
export default function SettingsAppInfo() {
  const businessInfoLines = useBusinessInfoLines();
  return (
    <SubpageLayout title="앱 정보">
      <SettingsSection label="앱">
        <div className="bg-surface-card border-y border-border divide-y divide-border">
          <SettingsRow icon={SETTINGS_ROW_ICONS.appInfo} label="버전" value={<p className="text-sm text-text-caption">{__APP_VERSION__}</p>} />
        </div>
      </SettingsSection>
      {businessInfoLines.length > 0 && (
        <SettingsSection label="사업자 정보">
          <div className="bg-surface-card border-y border-border divide-y divide-border">
            {businessInfoLines.map((line) => (
              <SettingsRow
                key={line.label}
                icon={BUSINESS_LINE_ICONS[line.kind]}
                label={line.label}
                value={<p className="text-sm text-text-secondary break-all">{line.value}</p>}
              />
            ))}
          </div>
        </SettingsSection>
      )}
    </SubpageLayout>
  );
}

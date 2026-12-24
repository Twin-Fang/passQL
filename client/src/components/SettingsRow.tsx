import type { ReactNode } from "react";
import type { LucideIcon } from "lucide-react";
import SettingsIconTile from "./SettingsIconTile";

// 제목 색 3종: 기본, 로그아웃(빨강), 탈퇴(흐림)
const LABEL_CLASS_NAME = {
  default: "text-text-primary",
  error: "text-semantic-error",
  muted: "text-text-caption",
} as const;

interface SettingsRowProps {
  /** 앞 아이콘 (원본 constants/settingsRowIcons) */
  readonly icon: LucideIcon;
  readonly label: string;
  readonly value?: ReactNode;
  /** 우측 아이콘 버튼 영역 (Copy, RefreshCw 등) */
  readonly action?: ReactNode;
  /** 클릭 핸들러 - 제공되면 row 전체가 인터랙티브 */
  readonly onClick?: () => void;
  readonly labelTone?: keyof typeof LABEL_CLASS_NAME;
  readonly isDisabled?: boolean;
}

/**
 * 설정 row: 아이콘 타일 > 제목·값(안 들어가면 값이 아래 줄) > action, 구분선은 부모의 divide-y
 */
export default function SettingsRow({
  icon,
  label,
  value,
  action,
  onClick,
  labelTone = "default",
  isDisabled,
}: SettingsRowProps) {
  const baseClass = `flex items-center gap-3 px-4 py-3 w-full text-left${
    onClick
      ? " cursor-pointer hover:bg-surface active:bg-surface transition-colors disabled:opacity-50 disabled:cursor-not-allowed"
      : ""
  }`;

  const content = (
    <>
      <SettingsIconTile icon={icon} tone={labelTone === "error" ? "error" : "neutral"} />
      <span className="flex-1 min-w-0 flex flex-wrap items-center justify-between gap-x-3 gap-y-1">
        <span className={`text-sm font-medium ${LABEL_CLASS_NAME[labelTone]}`}>{label}</span>
        {value && <span className="min-w-0 max-w-full">{value}</span>}
      </span>
      {action && <span className="shrink-0 flex">{action}</span>}
    </>
  );

  // onClick이 있으면 <button>으로 렌더링 — 키보드 포커스 및 Enter/Space 동작 보장
  if (onClick) {
    return (
      <button type="button" onClick={onClick} disabled={isDisabled} className={baseClass}>
        {content}
      </button>
    );
  }

  return <div className={baseClass}>{content}</div>;
}

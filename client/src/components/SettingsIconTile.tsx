import type { LucideIcon } from "lucide-react";

// 타일 색 3종: 일반 줄, 기능 줄, 위험 작업
const TONE_CLASS_NAME = {
  neutral: "bg-surface text-text-secondary",
  brand: "bg-brand-light text-brand",
  error: "bg-semantic-error-light text-semantic-error",
} as const;

interface SettingsIconTileProps {
  readonly icon: LucideIcon;
  readonly tone?: keyof typeof TONE_CLASS_NAME;
}

/** 설정 줄 앞 아이콘 타일 (뜻은 옆 글자가 전달, 아이콘은 읽지 않음) */
export default function SettingsIconTile({ icon: Icon, tone = "neutral" }: SettingsIconTileProps) {
  return (
    <span className={`w-8 h-8 rounded-tile flex items-center justify-center shrink-0 ${TONE_CLASS_NAME[tone]}`}>
      <Icon size={16} aria-hidden="true" />
    </span>
  );
}

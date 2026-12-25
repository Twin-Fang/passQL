import type { LucideIcon } from "lucide-react";

// 아이콘 색 2종: 일반 줄, 위험 작업
const TONE_CLASS_NAME = {
  neutral: "text-text-secondary",
  error: "text-semantic-error",
} as const;

interface SettingsIconTileProps {
  readonly icon: LucideIcon;
  readonly tone?: keyof typeof TONE_CLASS_NAME;
}

/** 설정 줄 앞 선 아이콘 (뜻은 옆 글자가 전달, 아이콘은 읽지 않음) */
export default function SettingsIconTile({ icon: Icon, tone = "neutral" }: SettingsIconTileProps) {
  return (
    <span className={`w-8 h-8 flex items-center justify-center shrink-0 ${TONE_CLASS_NAME[tone]}`}>
      <Icon size={20} aria-hidden="true" />
    </span>
  );
}

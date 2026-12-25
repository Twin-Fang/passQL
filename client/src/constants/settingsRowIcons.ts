import {
  Building2,
  CalendarDays,
  FileText,
  Hash,
  Info,
  LogOut,
  MessageCircle,
  Shield,
  Smartphone,
  UserRound,
  UserRoundCheck,
  UserRoundX,
  Zap,
} from "lucide-react";

/** 설정 줄 뜻 > 아이콘 단일 원본 (앱 PassqlSemanticIcons·설정 줄과 같은 뜻) */
export const SETTINGS_ROW_ICONS = {
  nickname: UserRound,
  loginMethod: UserRoundCheck,
  date: CalendarDays,
  number: Hash,
  freshChoices: Zap,
  feedback: MessageCircle,
  appInfo: Info,
  appDownload: Smartphone,
  termsOfService: FileText,
  privacyPolicy: Shield,
  logout: LogOut,
  withdraw: UserRoundX,
  company: Building2,
  representative: UserRound,
  mailOrderSales: FileText,
} as const;

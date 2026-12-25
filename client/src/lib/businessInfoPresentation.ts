import type { BusinessInfo } from "../types/api";

export type BusinessInfoLine = {
  readonly kind: "companyName" | "representativeName" | "registrationNumber" | "mailOrderSalesNumber";
  readonly label: string;
  readonly value: string;
};

/**
 * 사업자 정보 > 표시 줄 목록 (#658)
 * 상호 없음·구버전 서버(필드 없음) > 빈 목록, 그 외 빈 값 줄 제외, 문의 이메일은 표시하지 않음
 */
export function toBusinessInfoLines(businessInfo: BusinessInfo | null | undefined): readonly BusinessInfoLine[] {
  if (!businessInfo?.companyName) return [];
  const candidateLines: readonly (readonly [BusinessInfoLine["kind"], string, string | null])[] = [
    ["companyName", "상호", businessInfo.companyName],
    ["representativeName", "대표자", businessInfo.representativeName],
    ["registrationNumber", "사업자등록번호", businessInfo.registrationNumber],
    ["mailOrderSalesNumber", "통신판매업 신고번호", businessInfo.mailOrderSalesNumber],
  ];
  return candidateLines
    .filter((line): line is readonly [BusinessInfoLine["kind"], string, string] => Boolean(line[2]?.trim()))
    .map(([kind, label, value]) => ({ kind, label, value: value.trim() }));
}

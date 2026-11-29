"""한글 글꼴 부분 글꼴 만들기 (#849 D2Coding, #1186 Pretendard)

원본 TTF > 한글 음절은 KS X 1001 2,350자만, 그 밖의 글자(영문·기호·자모·문장부호)는 원본 그대로 > 출력 TTF
사설 영역(U+E000~F8FF)과 DSIG 표는 뺌. 드문 음절은 앱에서 시스템 글꼴로 대체

준비: python3 -m venv /tmp/fontvenv && /tmp/fontvenv/bin/pip install fonttools
실행: /tmp/fontvenv/bin/python tool/subset_korean_font.py <원본.ttf> <출력.ttf>
"""

import sys

from fontTools import subset
from fontTools.ttLib import TTFont

# 한글 음절 범위 (가 ~ 힣), 사설 영역
HANGUL_SYLLABLE_RANGE = range(0xAC00, 0xD7A4)
PRIVATE_USE_RANGE = range(0xE000, 0xF900)


def read_ks_x_1001_hangul_codepoints() -> set[int]:
    """EUC-KR 한글 영역(0xB0A1~0xC8FE) > 음절 2,350자 코드포인트"""
    codepoints = set()
    for lead_byte in range(0xB0, 0xC9):
        for trail_byte in range(0xA1, 0xFF):
            try:
                character = bytes([lead_byte, trail_byte]).decode("euc_kr")
            except UnicodeDecodeError:
                continue
            if ord(character) in HANGUL_SYLLABLE_RANGE:
                codepoints.add(ord(character))
    return codepoints


def subset_korean_font(source_path: str, output_path: str) -> None:
    """원본 글꼴 > 남길 코드포인트 계산 > 부분 글꼴 저장 (글꼴 기능·이름 표 유지)"""
    source_codepoints = TTFont(source_path).getBestCmap().keys()
    kept_codepoints = {
        codepoint
        for codepoint in source_codepoints
        if codepoint not in HANGUL_SYLLABLE_RANGE and codepoint not in PRIVATE_USE_RANGE
    } | read_ks_x_1001_hangul_codepoints()

    options = subset.Options()
    options.layout_features = ["*"]
    options.name_IDs = ["*"]
    options.name_languages = ["*"]
    options.notdef_outline = True
    options.drop_tables += ["DSIG"]
    font = subset.load_font(source_path, options)
    subsetter = subset.Subsetter(options)
    subsetter.populate(unicodes=kept_codepoints)
    subsetter.subset(font)
    subset.save_font(font, output_path, options)


if __name__ == "__main__":
    if len(sys.argv) != 3:
        sys.exit("usage: subset_korean_font.py <source.ttf> <output.ttf>")
    subset_korean_font(sys.argv[1], sys.argv[2])

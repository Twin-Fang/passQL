"""스토어 홍보 이미지 8장 생성 (2026-12 개편): 캡처 + campaign_scenes.json 문구 > 규격별 PNG

    python3 -I app/tool/store_art/campaign_render.py [출력 루트]

- 문구·크롭·팔레트는 campaign_scenes.json 만 고침
- 기본 출력: app/docs/store/promo/{규격}/NN.png (규격 4개 x 8장)
- 글꼴은 앱 번들 Pretendard (부분 폰트라 글자 누락 검사는 test_campaign_render.py)
"""

import json
import sys
from pathlib import Path

from PIL import Image, ImageDraw, ImageFont

APP_ROOT = Path(__file__).resolve().parents[2]
SCENES_PATH = Path(__file__).resolve().parent / "campaign_scenes.json"
SOURCE_DIR = APP_ROOT / "docs/store/promo/source"
DEFAULT_OUTPUT_ROOT = APP_ROOT / "docs/store/promo"
FONT_PATH = APP_ROOT / "assets/fonts/Pretendard-Bold.ttf"
SLIDE_COUNT = 8
# 원안은 모든 글줄을 Bold 로 그림 (승인된 시안과 동일하게 유지)


def load_scenes():
    return json.loads(SCENES_PATH.read_text(encoding="utf-8"))


def all_slide_texts(scenes):
    """글자 누락 검사용: 모든 헤드라인·서브카피 문자열"""
    texts = ["passQL"]
    for slide in scenes["slides"]:
        texts += slide["headline"] + [slide["subcopy"]]
    return texts


def load_font(pixel_size):
    return ImageFont.truetype(str(FONT_PATH), int(pixel_size))


def render_slide(scenes, index, size):
    width, height = size
    palette = scenes["palettes"][index % len(scenes["palettes"])]
    slide = scenes["slides"][index]
    canvas = Image.new("RGB", size, palette["background"])
    draw = ImageDraw.Draw(canvas)
    margin_x = int(width * .067)

    def write_line(y, text, pixel_size, color):
        # 가로 여백을 넘으면 글자 크기를 줄여 맞춤
        font = load_font(pixel_size)
        while draw.textlength(text, font=font) > width - 2 * margin_x:
            pixel_size -= 1
            font = load_font(pixel_size)
        draw.text((margin_x, y), text, font=font, fill=color, anchor="lt")

    write_line(height * .046, "passQL", width * .064, palette["subtext"])
    write_line(height * .14, slide["headline"][0], width * .104, palette["headline"])
    write_line(height * .14 + width * .13, slide["headline"][1], width * .104, palette["headline"])
    write_line(height * .14 + width * .295, slide["subcopy"], width * .041, palette["subtext"])

    capture = Image.open(SOURCE_DIR / f"{slide['capture']}.png").convert("RGB").crop(tuple(slide["crop"]))
    shot_width = int(width * .87)
    capture = capture.resize((shot_width, round(capture.height * shot_width / capture.width)), Image.Resampling.LANCZOS)
    shot_height = min(capture.height, int(height * .535))
    capture = capture.crop((0, 0, shot_width, shot_height))
    mask = Image.new("L", (shot_width, shot_height))
    ImageDraw.Draw(mask).rounded_rectangle((0, 0, shot_width - 1, shot_height - 1), radius=width * .031, fill=255)
    canvas.paste(capture, (margin_x, int(height * .42)), mask)
    return canvas


def main():
    output_root = Path(sys.argv[1]) if len(sys.argv) > 1 else DEFAULT_OUTPUT_ROOT
    scenes = load_scenes()
    for group, size in scenes["targets"].items():
        group_dir = output_root / group
        group_dir.mkdir(parents=True, exist_ok=True)
        for index in range(SLIDE_COUNT):
            render_slide(scenes, index, tuple(size)).save(group_dir / f"{index + 1:02}.png", compress_level=3)


if __name__ == "__main__":
    main()

"""스토어 홍보 이미지 생성 (2026-12 개편): 캡처 + campaign_scenes.json 문구 > 규격별 PNG 8장 + Play 그래픽 이미지

    python3 -I app/tool/store_art/campaign_render.py [출력 루트]

- 문구·크롭·팔레트·그래픽 이미지 배치는 campaign_scenes.json 만 고침
- 기본 출력: app/docs/store/promo/{규격}/NN.png (규격 4개 x 8장) + app/docs/store/promo/feature-graphic.png
- 글꼴은 앱 번들 Pretendard Bold (부분 폰트라 글자 누락 검사는 test_campaign_render.py)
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
FEATURE_GRAPHIC_FILE = "feature-graphic.png"
# Pretendard 는 Bold 가 가장 두꺼워서, 같은 색 테두리를 글자 크기에 비례해 둘러 획을 더 굵게 함 (멀리서도 읽히게)
# 큰 제목은 테두리가 두꺼우면 글자 속 빈 공간이 메워져서 보조 문구보다 약하게 줌
TEXT_STROKE_RATIO = 0.024
HEADLINE_STROKE_RATIO = 0.011
# 보조 문구는 글자가 작아 테두리가 두꺼우면 받침·획 사이가 메워지므로 1px 안팎으로만 줌
SUBCOPY_STROKE_RATIO = 0.012
# 서브카피 최대 줄 수 (넘치면 글자 크기를 줄여 맞춤)
SUBCOPY_MAX_LINES = 2
SUBCOPY_LINE_HEIGHT_RATIO = 1.32


def load_scenes():
    return json.loads(SCENES_PATH.read_text(encoding="utf-8"))


def all_slide_texts(scenes):
    """글자 누락 검사용: 모든 헤드라인·서브카피·그래픽 이미지 문자열"""
    texts = ["passQL", scenes["feature_graphic"]["brand"]["text"]]
    for slide in scenes["slides"]:
        texts += slide["headline"] + [slide["subcopy"]]
    texts += scenes["feature_graphic"]["headline"]["lines"]
    return texts


def load_font(pixel_size):
    return ImageFont.truetype(str(FONT_PATH), int(pixel_size))


def stroke_width_of(pixel_size, stroke_ratio=TEXT_STROKE_RATIO):
    return max(1, round(pixel_size * stroke_ratio))


def measure(draw, text, pixel_size, stroke_ratio=TEXT_STROKE_RATIO):
    """테두리까지 포함한 글줄 폭"""
    return draw.textlength(text, font=load_font(pixel_size)) + 2 * stroke_width_of(pixel_size, stroke_ratio)


def write_line(draw, x, y, text, pixel_size, color, max_width, stroke_ratio=TEXT_STROKE_RATIO):
    """굵은 글줄 한 줄. 최대 폭을 넘으면 글자 크기를 줄여 맞춤. 쓴 글자 크기 반환"""
    pixel_size = int(pixel_size)
    while measure(draw, text, pixel_size, stroke_ratio) > max_width:
        pixel_size -= 1
    stroke = stroke_width_of(pixel_size, stroke_ratio)
    draw.text((x, y), text, font=load_font(pixel_size), fill=color, anchor="lt",
              stroke_width=stroke, stroke_fill=color)
    return pixel_size


def wrap_words(draw, text, pixel_size, max_width, stroke_ratio=TEXT_STROKE_RATIO):
    """띄어쓰기 기준 줄바꿈. 한 줄에 들어가면 그대로, 아니면 두 줄이 비슷한 길이가 되게 나눔(한 단어만 떨어지는 것 방지)"""
    if measure(draw, text, pixel_size, stroke_ratio) <= max_width:
        return [text]
    words = text.split(" ")
    best_pair, best_longest = None, None
    for split in range(1, len(words)):
        pair = [" ".join(words[:split]), " ".join(words[split:])]
        longest = max(measure(draw, line, pixel_size, stroke_ratio) for line in pair)
        if longest <= max_width and (best_longest is None or longest < best_longest):
            best_pair, best_longest = pair, longest
    if best_pair:
        return best_pair
    # 두 줄로도 안 들어가면 3줄 이상이 되어 호출쪽이 글자 크기를 줄임
    lines, current = [], ""
    for word in words:
        candidate = f"{current} {word}".strip()
        if current and measure(draw, candidate, pixel_size, stroke_ratio) > max_width:
            lines.append(current)
            current = word
        else:
            current = candidate
    lines.append(current)
    return lines


def write_subcopy(draw, x, y, text, pixel_size, color, max_width):
    """서브카피: 최대 2줄, 넘치면 글자 크기를 줄임"""
    pixel_size = int(pixel_size)
    lines = wrap_words(draw, text, pixel_size, max_width, SUBCOPY_STROKE_RATIO)
    while len(lines) > SUBCOPY_MAX_LINES:
        pixel_size -= 1
        lines = wrap_words(draw, text, pixel_size, max_width, SUBCOPY_STROKE_RATIO)
    for line_index, line in enumerate(lines):
        write_line(draw, x, y + line_index * pixel_size * SUBCOPY_LINE_HEIGHT_RATIO, line, pixel_size, color, max_width,
                   SUBCOPY_STROKE_RATIO)


def rounded_capture(capture_name, crop, target_width, radius, max_height=None):
    """캡처를 크롭·축소해 모서리를 둥글게 자른 RGBA 이미지"""
    capture = Image.open(SOURCE_DIR / f"{capture_name}.png").convert("RGB").crop(tuple(crop))
    capture = capture.resize((target_width, round(capture.height * target_width / capture.width)), Image.Resampling.LANCZOS)
    if max_height is not None:
        capture = capture.crop((0, 0, target_width, min(capture.height, max_height)))
    mask = Image.new("L", capture.size)
    ImageDraw.Draw(mask).rounded_rectangle((0, 0, capture.width - 1, capture.height - 1), radius=radius, fill=255)
    capture.putalpha(mask)
    return capture


def render_slide(scenes, index, size):
    width, height = size
    palette = scenes["palettes"][index % len(scenes["palettes"])]
    slide = scenes["slides"][index]
    canvas = Image.new("RGB", size, palette["background"])
    draw = ImageDraw.Draw(canvas)
    margin_x = int(width * .067)
    max_width = width - 2 * margin_x

    write_line(draw, margin_x, height * .04, "passQL", width * .07, palette["subtext"], max_width)
    write_line(draw, margin_x, height * .14, slide["headline"][0], width * .104, palette["headline"], max_width, HEADLINE_STROKE_RATIO)
    write_line(draw, margin_x, height * .14 + width * .13, slide["headline"][1], width * .104, palette["headline"], max_width, HEADLINE_STROKE_RATIO)
    write_subcopy(draw, margin_x, height * .14 + width * .295, slide["subcopy"], width * .056, palette["subtext"], max_width)

    shot_width = int(width * .87)
    shot = rounded_capture(slide["capture"], slide["crop"], shot_width, width * .031, int(height * .535))
    canvas.paste(shot, (margin_x, int(height * .42)), shot)
    return canvas


def render_feature_graphic(scenes):
    """Play 그래픽 이미지 (1024x500): 왼쪽 굵은 문구, 오른쪽 캡처 두 장이 아래로 잘려 나감. 배지·가격 문구 없음"""
    config = scenes["feature_graphic"]
    width, height = config["size"]
    canvas = Image.new("RGB", (width, height), config["background"])
    draw = ImageDraw.Draw(canvas)
    margin_x = config["margin_x"]
    text_width = config["text_width"]
    brand = config["brand"]
    write_line(draw, margin_x, brand["y"], brand["text"], brand["size"], brand["color"], text_width)
    headline = config["headline"]
    for line_index, line in enumerate(headline["lines"]):
        write_line(draw, margin_x, headline["y"] + line_index * headline["line_height"], line,
                   headline["size"], headline["color"], text_width, HEADLINE_STROKE_RATIO)
    for phone in config["phones"]:
        # 화면 위쪽만 정하고 아래는 캔버스 밖으로 잘려 나가게 크롭 높이를 자동 계산
        source_width, source_height = Image.open(SOURCE_DIR / f"{phone['capture']}.png").size
        needed_height = round((height - phone["y"]) * source_width / phone["width"]) + 1
        crop_top = min(phone["crop_top"], max(0, source_height - needed_height))
        crop = (0, crop_top, source_width, min(source_height, crop_top + needed_height))
        shot = rounded_capture(phone["capture"], crop, phone["width"], phone["radius"])
        canvas.paste(shot, (phone["x"], phone["y"]), shot)
    return canvas


def main():
    output_root = Path(sys.argv[1]) if len(sys.argv) > 1 else DEFAULT_OUTPUT_ROOT
    scenes = load_scenes()
    for group, size in scenes["targets"].items():
        group_dir = output_root / group
        group_dir.mkdir(parents=True, exist_ok=True)
        for index in range(SLIDE_COUNT):
            render_slide(scenes, index, tuple(size)).save(group_dir / f"{index + 1:02}.png", compress_level=3)
    output_root.mkdir(parents=True, exist_ok=True)
    render_feature_graphic(scenes).save(output_root / FEATURE_GRAPHIC_FILE, compress_level=3)


if __name__ == "__main__":
    main()

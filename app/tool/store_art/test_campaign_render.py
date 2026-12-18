"""campaign_render.py 검사: python3 -m pytest app/tool/store_art -q"""

import sys
from pathlib import Path

from PIL import Image
from fontTools.ttLib import TTFont

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

import campaign_render


def test_texts_have_glyphs_in_bundled_font():
    cmap = TTFont(str(campaign_render.FONT_PATH)).getBestCmap()
    missing = {ch for text in campaign_render.all_slide_texts(campaign_render.load_scenes())
               for ch in text if not ch.isspace() and ord(ch) not in cmap}
    assert not missing, missing


def test_outputs_are_eight_files_with_target_size():
    scenes = campaign_render.load_scenes()
    for group, size in scenes["targets"].items():
        for number in range(1, campaign_render.SLIDE_COUNT + 1):
            with Image.open(campaign_render.DEFAULT_OUTPUT_ROOT / group / f"{number:02d}.png") as image:
                assert image.size == tuple(size), (group, number, image.size)
    # Play 그래픽 이미지도 같은 생성기 산출물
    with Image.open(campaign_render.DEFAULT_OUTPUT_ROOT / campaign_render.FEATURE_GRAPHIC_FILE) as image:
        assert image.size == tuple(scenes["feature_graphic"]["size"]), image.size

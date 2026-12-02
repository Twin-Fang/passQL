from pathlib import Path
from PIL import Image, ImageDraw, ImageFont
import sys
root=Path(sys.argv[1])
out=Path(sys.argv[2])
src=root/'app/docs/store/promo/source'
slides=[
('이 SQL, 실행하면','몇 줄 나올까?','보기 속 SQL을 직접 실행하고 결과를 확인하세요.','s1_execute', (0,1010,1206,2360)),
('최근 SQLD,','뭐가 달라졌을까?','최근 회차의 출제 경향을 보고 풀 유형을 골라요.','s5_trend',(0,1150,1206,2370)),
('랜덤 문제풀이','무제한','PRO 이용권으로 원하는 만큼 연습하세요.','s1_execute',(0,360,1206,1650)),
('찍어서 맞힌 답,','설명할 수 있나요?','헷갈린 선택지를 AI 해설로 짚어 보세요.','s4_ai',(0,1400,1206,2590)),
('눈으로 익힌 SQL,','직접 써볼 차례','테이블을 보고 조건에 맞는 쿼리를 작성하세요.','s3_real_mode',(0,290,1206,2000)),
('흩어진 개념을','한 장에 정리','단원별 핵심을 읽고 확인 문제로 기억을 굳혀요.','s7_concept_light',(0,210,1206,2540)),
('합격까지','어디가 부족할까?','과목별 학습 기록으로 다음에 풀 주제를 정하세요.','s6_stats',(0,420,1206,2380)),
('오늘의 다섯 문제,','나는 몇 등일까?','같은 문제를 푼 사람들과 오늘의 점수를 비교해요.','s8_leader',(0,220,1206,1940))]
pal=[('#091337','#D5FA81','#FFFFFF'),('#223DE8','#FFFFFF','#FFFFFF'),('#D5FA81','#101C43','#15214A')]
def render(index,size):
    w,h=size
    bg,ink,sub=pal[index%3]
    canvas=Image.new('RGB',size,bg)
    d=ImageDraw.Draw(canvas)
    def font(px,bold=True):
        return ImageFont.truetype('/usr/share/fonts/opentype/noto/NotoSansCJK-'+('Bold' if bold else 'Regular')+'.ttc',int(px),index=1)
    x=int(w*.067)
    def write(y,s,px,color,bold=True):
        f=font(px)
        while d.textlength(s,font=f)>w-2*x:
            px-=1
            f=font(px)
        d.text((x,y),s,font=f,fill=color,anchor='lt')
    a,b,c,file,box=slides[index]
    write(h*.046,'passQL',w*.064,sub)
    write(h*.14,a,w*.104,ink)
    write(h*.14+w*.13,b,w*.104,ink)
    write(h*.14+w*.295,c,w*.041,sub,False)
    shot=Image.open(src/(file+'.png')).convert('RGB').crop(box)
    sw=int(w*.87)
    shot=shot.resize((sw,round(shot.height*sw/shot.width)),Image.Resampling.LANCZOS)
    y=int(h*.42)
    sh=min(shot.height,int(h*.535))
    shot=shot.crop((0,0,sw,sh))
    mask=Image.new('L',(sw,sh))
    ImageDraw.Draw(mask).rounded_rectangle((0,0,sw-1,sh-1),radius=w*.031,fill=255)
    canvas.paste(shot,(x,y),mask)
    return canvas
for group,size in [('ios-6.9',(1320,2868)),('ios-6.5',(1284,2778)),('ios-6.3',(1206,2622)),('android-phone',(2160,3840))]:
    dest=out/group
    dest.mkdir(parents=True,exist_ok=True)
    for i in range(8):
        im=render(i,size)
        im.save(dest/f'{i+1:02}.png',compress_level=3)
        if group=='ios-6.3':
            (out/'preview').mkdir(exist_ok=True)
            im.resize((276,600),Image.Resampling.LANCZOS).save(out/'preview'/f'{i+1:02}.jpg',quality=85)

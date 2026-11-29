"""Real OCR integration on a synthetic card, never personal data."""
from PIL import Image, ImageDraw, ImageFont
import io, base64, json, urllib.request
image=Image.new("RGB",(1200,640),"white")
draw=ImageDraw.Draw(image)
font=ImageFont.truetype("/usr/share/fonts/truetype/dejavu/DejaVuSans.ttf",58)
for y,line in enumerate(["SYNTHETIC RATION CARD","MAHARASHTRA","PHH","TOTAL MEMBERS: 4"]):
    draw.text((60,50+y*125),line,font=font,fill="black")
buf=io.BytesIO(); image.save(buf,format="PNG")
req=urllib.request.Request("http://localhost:3000/api/ocr",data=json.dumps({"image":base64.b64encode(buf.getvalue()).decode()}).encode(),headers={"Content-Type":"application/json"})
with urllib.request.urlopen(req,timeout=40) as res:
    text=json.load(res)["text"].upper()
assert "PHH" in text and "MEMBERS" in text and "4" in text,repr(text)
print("Synthetic card OCR integration passed.")

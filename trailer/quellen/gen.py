from el import post
from concurrent.futures import ThreadPoolExecutor as P
V="L5f6XUiahRwTp8JeKvYE"
L=["[slow, ominous] Es gibt einen See, der auf keiner Karte steht.",
"[slow, ominous] Die Alten sagten, er habe keinen Grund.",
"[whispering, ominous] Nur etwas, das wartet.",
"[slow, grave] Sie warfen ihm alles hin. Silber. ... Eisen. ... Blut.",
"[slow, grave] Nichts davon kam je zurück.",
"[slow, mysterious] Bis einer aufhörte, Köder zu bauen ...",
"[slow, mysterious] ... und anfing, Wesen zu erschaffen.",
"[slow, ominous] Sie leben nicht.",
"[whispering, ominous] Aber das weiß da unten niemand.",
"[slow, grave] Wirf sie nur aus, wenn du bereit bist ...",
"[whispering, ominous] ... für das, was antwortet.",
"[slow, ominous] Wecke, was unten schläft."]
J=[]
for i,t in enumerate(L): J.append((f'text-to-speech/{V}?output_format=mp3_44100_128',dict(text=t,model_id='eleven_v3',language_code='de',voice_settings=dict(stability=.5)),f'l{i:02d}.mp3'))
S=dict(wind=("lonely night wind over a dark lake, gentle small waves lapping against a wooden boat, faint creaking wood, eerie calm",12),
under=("deep underwater ambience, low rumbling pressure, slow distant bubbles, dark abyss",15),
splash=("heavy object plunging into water heard from below the surface, big underwater splash with rush of bubbles, muffled",4),
creature=("colossal ancient sea creature deep groan, very low guttural whale-like growl echoing underwater, terrifying",6),
eye=("huge wet creature eye opening, slow slimy stretch followed by deep sub rumble, horror",3),
clack=("single heavy mechanical metal joint locking into place, dark metallic clank with long reverb",2),
ignite=("dark magical energy igniting, low whoosh swelling into electric hum, cinematic",3),
riser=("cinematic trailer riser, tension building rapidly with reversed cymbals and distorted strings, ends abruptly",5),
whoosh=("fast underwater creature swimming past, deep whoosh with bubbles, cinematic pass by",2),
heart=("slow deep heartbeat, single low thumps, sub bass, horror",6),
reel=("fishing reel drag screaming, line ripping off spool very fast, violent big fish run",3),
roar=("enormous monster attacks, deep underwater roar rushing toward camera, massive jaw snap at the end",4))
for k,(t,d) in S.items(): J.append(('sound-generation?output_format=mp3_44100_128',dict(text=t,duration_seconds=d,prompt_influence=.45),f's_{k}.mp3'))
def sec(n,ms,p,neg=[]): return dict(section_name=n,positive_local_styles=p,negative_local_styles=neg,duration_ms=ms,lines=[])
J.append(('music?output_format=mp3_44100_128',dict(model_id='music_v1',composition_plan=dict(
 positive_global_styles=["cinematic movie trailer score","dark mythic","hybrid orchestral","instrumental","deep sub bass","D minor","huge reverb","horror epic"],
 negative_global_styles=["vocals lyrics","pop","happy","acoustic guitar","edm drop","lo-fi"],
 sections=[sec("Dark lake",14000,["sparse ambient drone","single low piano notes","bowed metal","distant deep horn","no drums"],["drums"]),
 sec("The legend",14000,["low cello ostinato begins softly","slow deep taiko pulses","wordless dark male choir hum","growing dread"],["fast"]),
 sec("The forging",12000,["string ostinato rising","ticking metallic percussion","accelerating tension","crescendo","riser into silence"],[]),
 sec("The awakening",22000,["massive epic trailer percussion","braams","full brass and choir fortissimo","pounding taiko at 120 bpm","aggressive string ostinato","explosive start"],["quiet"]),
 sec("The answer",14000,["sudden drop to quiet","single deep drone","dissonant whispering strings","one final gigantic braam hit with very long reverb tail"],["drums groove"])])),'music.mp3'))
with P(3) as p: list(p.map(lambda j:post(*j),J))

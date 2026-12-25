# Skill havuzu

Claude'un bu projede kullanabildiği araçlar. Claude Code, `.claude/skills/` altındakileri kendiliğinden tanır.

| Araç | Klasör | Ne zaman | Kaynak (sabitlenen sürüm) | Lisans |
|---|---|---|---|---|
| Anti-Algorithm | `antialgorithm` | Afiş, isim, slogan, metin gibi yaratıcı işlerde ilk akla gelen fikri eleyip başka bir yön denemek | [mankidev/antialgorithm](https://github.com/mankidev/antialgorithm) `71e13cd` | MIT |
| Visualize | `visualize` | "Bu nasıl çalışıyor?" sorusuna çevrilebilen 3D kesit veya etkileşimli anlatım | [Aaryan1524/Visualize](https://github.com/Aaryan1524/Visualize) `0ac6c1f` | MIT |
| Scrolltide AI Studio | `scrolltide-ai-studio` | Aşağı kaydırdıkça sahneleri değişen web siteleri | [scrolltide/ai-studio-skill](https://github.com/scrolltide/ai-studio-skill) `c8c10b2` | MIT; hazır siteler ayrı lisanslı |
| Claude Shorts | `cartoon-3d-short`, `captions` | Seslendirmeli dikey 3D çizgi film ve ayrı altyazı klibi | [fahniazz/shorts-studio-skills](https://github.com/fahniazz/shorts-studio-skills) (eski adı `claude-shorts-skills`) `63b9d9f` | MIT |
| Sprite Stacking | `sprite-stacking` | Piksel çizimi kat kat dizip dört yandan dönen nesneye çevirmek | [danielwh2/sprite-stacking](https://github.com/danielwh2/sprite-stacking) `d375859` | MIT |

## Kurulum

```sh
bash kur.sh
```

Scrolltide'ın 12 hazır sitesini ve Visualize'ın npm paketlerini indirir. Hazır siteler müşteri işi dahil site yapmakta kullanılabilir, ama şablon olarak yeniden dağıtılamaz; bu yüzden depoya konmadı.

## Kaynaktan farkları

- **Visualize:** ders galerisi, tanıtım görselleri ve hazır ses kayıtları (yaklaşık 140 MB) alınmadı. Galeriye dayanan testler bu yüzden çalışmaz.
- **Claude Shorts:** kaynaktaki iki Minecraft aracı alınmadı.
- **Anti-Algorithm, Sprite Stacking:** yalnızca aracın kendisi alındı.

## Claude Shorts için gerekenler

- Bir Remotion projesi, Python 3 ve ffmpeg.
- Seslendirme: `ELEVENLABS_API_KEY` ya da kendi ses kaydın. Anahtarı depoya koyma.
- Altyazı zamanlaması: `faster-whisper`. Türkçe için `words_from_voice.py` komutunun sonuna `tr` yaz; varsayılanı Endonezce.
- Bazı sahnelerin ağaç ve gökyüzü dosyaları kaynakta yok, ayrıca eklenmeli.

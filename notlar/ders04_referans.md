# Ders 4: Filtre ve referans değişince ne değişir?

**Veri:** ERP CORE N170, katılımcı 1 (doğru yanıtlı denemeler: yüz 61, araba 53)
**Okuma:** Luck, Bölüm 4 (filtreleme) ve Bölüm 5 (referans). Özetler: `Luck_Bolum4_Filtreleme.pdf`, `Luck_Bolum5_Referans.pdf`
**Not defteri:** `notebooks/04_referans.ipynb`

## 1. Filtre öncesi ve sonrası spektrum (Luck 4.3–4.4)

![](gorseller/12_filtre_oncesi_sonrasi.png)

- **60 Hz'te sivri tepe:** Şebeke gürültüsü. ERP CORE ABD'de (UC Davis) kaydedildi; Türkiye'de olsaydı 50 Hz'te olurdu.
- **~10 Hz'te tepe:** **Alfa** (8–12 Hz), başın arkasında en güçlü. Ders 1'deki gözler kapalı kayıtla aynı (gorseller 01, 02).
- **30 Hz'in üstü:** Çok azaldı ama sıfır olmadı.

- **60 Hz tepesi bazı kanallarda daha belirgin:** Şebeke gürültüsü en çok deriyle teması zayıf (empedansı yüksek) elektrotlara biner; o elektrot anten gibi ortamdaki elektriği toplar. Laboratuvarda kayıttan önce empedans bu yüzden kontrol edilir.
- **~20 Hz'teki küçük tümsek:** Alfanın **harmoniği** (10 × 2 = 20). Alfa düzgün bir sinüs değil, düzgün olmayan dalgalar Fourier'de kendi frekansının katlarında da görünür (SSVEP kitinde 10 Hz ışıkta 20 Hz tepesi gibi). Kas gürültüsü olsaydı tek tepe değil, 20 Hz'ten yukarı yayılan geniş bir yükselme görürdüm.
- **Yarım genlik:** 30 Hz'te sinyal yarıya iner; filtre bir kapı gibi aniden kapanmaz. 20–30 Hz arası da hafifçe düştü.

## 2. BioSemi tuzağı: referanssız veri (Luck 5.2)

![](gorseller/13_referanssiz_vs_ortalama.png)

- BioSemi veriyi **referanssız** kaydeder; referansı yazılımda ben almalıyım.
- Referanssız dalga daha düzensiz: resimden önceki kısımda daha çok iniş çıkış, P1 ve geç pozitiflik daha az net. Ortalama referansta ortak gürültü her kanaldan çıkarılıyor.
- Bu veride fark çok büyük değil, çünkü ortalama alma ve filtre ortak gürültünün bir kısmını zaten azaltıyor.

## 3. Aynı veri, üç referans (Luck 5.5)

![](gorseller/14_uc_referans_PO8.png)

**PO8, 110–150 ms ortalama genlik (µV):**

| Referans | Yüz | Araba | Fark |
|---|---|---|---|
| Ortalama | 4,99 ± 1,23 | 5,19 ± 1,13 | −0,20 |
| P9/P10 (mastoide yakın) | 1,78 ± 1,11 | 3,64 ± 1,07 | −1,86 |
| Cz | 6,13 ± 1,66 | 6,47 ± 1,58 | −0,34 |

- P9/P10 PO8'e yakın ve aynı dalganın bir kısmını taşıyor; referans olarak çıkarılınca PO8 küçülüyor. Cz uzakta, PO8 en büyük orada.
- **Dalgaların kendisi** referansa göre çok oynuyor (yüz: 1,78 → 6,13 µV).
- **Fark** her referansta negatif: yönü sağlam, büyüklüğü değişiyor. Koşullar arası fark, tek bir dalganın kendisinden daha sağlam.
- Hiçbir referans "doğru" değil; Cz de sadece bir bakış noktası.
- **Fark var mı?** Hayır: farkın belirsizliği ≈ 1,5–2,3 µV, en büyük fark (−1,86) bile kendi belirsizliği kadar. Ders 3'teki sonucun aynısı: tek kişide bu farka güvenemem.

## 4. Ayna görüntüsü testi (Luck 5.6)

Ders 2'deki 400 ms kafa haritasında önde koyu mavi vardı. Bu, ortalama referansın yarattığı bir ayna görüntüsü mü?

![](gorseller/15_kafa_haritasi_uc_referans.png)

- **Testin mantığı:**
  - Mavi başka referansta da **kalırsa** → referansa bağlı değil, **gerçek** bir ön negatiflik.
  - **Kaybolursa** → ortalama referansın yarattığı **ayna görüntüsü**.
- **Sonuç:** Mavi üç referansta da kaldı, P9/P10'da daha da koyu. **Ayna görüntüsü değil**, gerçek bir ön negatiflik.

## 5. GFP: referanstan bağımsız bakış (Luck 5.9)

![](gorseller/16_gfp_uc_referans.png)

- Üç referansın GFP eğrisi **tamamen üst üste**: tek çizgi gibi. Çünkü GFP kanalların birbirinden farkına bakar; referans bütün kanalları eşit kaydırır.
- En yüksek GFP ~330–440 ms (büyük geç pozitiflik). ~100 ms (P1) ve ~170–200 ms civarında daha küçük tümsekler. N170 tümseğinin küçük olması, bu kişide N170'in zayıf olmasıyla tutarlı.

## 6. Tek taraflı referans: PO8 − PO7 (Luck 5.3)

| Referans | PO7 | PO8 | PO8 − PO7 |
|---|---|---|---|
| P9/P10 | 0,71 | 1,78 | **1,07** |
| Sadece P10 | 0,87 | 1,94 | **1,07** |
| Sadece P9 | 0,54 | 1,61 | **1,07** |

- Referans değişince PO7 ve PO8 **aynı miktarda** değişti (±0,16 µV); farkları sabit kaldı.
- **Neden:** Referans değiştirmek her an bütün kanallardan aynı sayıyı çıkarmak demek.
  (PO8 − P10) − (PO7 − P10) = **PO8 − PO7** → referans sadeleşip gidiyor.
- **Sonuç:** Sağ–sol N170'i karşılaştırmak için **PO8 − PO7 farkını** kullanırım; referanstan etkilenmez. Her tarafın sıfıra göre değerini ayrı ayrı vermek ise referansa bağlıdır.
- Tek mastoid referansın yanlılığı, her yarıküreyi **ayrı ayrı sıfırla** karşılaştırınca ortaya çıkar.

## 7. Özet: filtre ve referans seçimi

**Neden 0,1–30 Hz ve neden sürekli kayda?**
0,1 Hz'lik yüksek geçiren ter ve deriden gelen yavaş kaymaları, 30 Hz'lik alçak geçiren kas gürültüsü gibi hızlı titreşimleri temizliyor. N170 gibi ERP dalgaları bu iki sınırın arasında kaldığı için bozulmuyor. Filtre sürekli kayda uygulandı, çünkü filtre kaydın başında ve sonunda kenar artefaktı üretir; 1 saniyelik epoklara uygulasaydık epoğun neredeyse tamamı bozulurdu.

**Neden ortalama referans? Unicorn'da?**
BioSemi referanssız kaydettiği için referans almak zorunlu. Ortalama referans seçildi, çünkü N170'te gelenek bu ve ERP CORE'un 30 kanalı yeterli. Unicorn'da uygun değil: 8 elektrot başın her yerini kaplamıyor. Orada referans elektrodun takıldığı **mastoid** (kulak arkasındaki kemik) kullanılır.

## 8. Öğrendiklerim
- **Önce gürültüye bak:** Spektrum, filtreyi neden seçtiğimi gösteriyor (60 Hz, alfa, harmonik).
- **Voltaj her zaman iki noktanın farkı.** Grafikte "PO8" = PO8 − referans.
- **Referans tek bir dalganın büyüklüğünü çok değiştirir,** kanallar arası farkı hiç değiştirmez.
- **Doğru referans yok:** Alanın geleneğini kullan, önemli sonucu iki referansla kontrol et.

## Sıradaki
EEG Kitabım **Bölüm 3** (Hafta 5–6): Artefaktlar ve ICA. Luck Bölüm 7 (kötü kanallar ve interpolasyon), Bölüm 8 (artefakt tespiti ve reddi), Bölüm 9 (ICA ile düzeltme). Ders 1'deki Oz kanalı ve göz kırpmaları bu bölümün konusu.

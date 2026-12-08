# Ders 3: Sadece doğru denemeler ve veri kalitesi

**Veri:** ERP CORE N170, katılımcı 1
**Okuma:** Luck, Bölüm 6 (özellikle 6.4 bin'ler ve 6.7 SME). Özet: `Luck_Bolum6_Gunluk_Hayattan.pdf`
**Not defteri:** `notebooks/03_dogru_denemeler.ipynb`

## 1. Hazırlık
Ders 2'deki ön işlemenin aynısı, tek hücrede: göz kanalları `eog`, Oz kötü, ortalama referans, 0,1–30 Hz filtre. Olay kodlarını `event_id=lambda kod: int(kod)` ile olduğu gibi korudum. Örnekleme hızı 1024 Hz, toplam 640 olay.

## 2. Her resimden sonra ne gelmiş? (Luck 6.3)

| Resimden sonra gelen | Sayı |
|---|---|
| 201 (doğru) | 244 |
| 202 (yanlış) | 74 |
| Yine bir resim (158, 177) | 2 |

- **Kontrol:** 320 resim − ~76 hata ≈ 244 doğru yanıt.
- **Arkasından resim gelen 2 deneme:** Kişi yanıtı atlamış. Doğru da yanlış da sayılmaz.
- **Tepki süresi:** en kısa 102 ms, ortanca 511 ms, en uzun 1550 ms.

![](gorseller/09_tepki_suresi.png)

## 3. Bin kuralı (Luck 6.4)
Luck'ın yazımıyla `.{1-40}{t<200-1000>201}`: **resim + ardından 200–1000 ms içinde doğru yanıt.**
- 200 ms'den hızlı yanıt → muhtemelen tahmin; 1000 ms'den yavaş → muhtemelen dalgınlık.
- Bu kural yüzünden doğru olduğu hâlde 4 yanıt daha atıldı.

| Kategori | Toplam | Doğru ve zamanında | Atılan |
|---|---|---|---|
| Yüz | 80 | 61 | 19 |
| Araba | 80 | 53 | **27** |
| Karışık yüz | 80 | 65 | 15 |
| Karışık araba | 80 | 61 | 19 |

Arabada daha çok deneme atıldı. Göz kırpması reddinden sonra: **yüz 60, araba 51** (hepsini alınca 78 / 78).

## 4. Hepsi mi, sadece doğrular mı?

![](gorseller/10_hepsi_vs_dogrular.png)

- Hatalı denemeleri atmak sinyali **temizler**, ama deneme sayısı azaldığı için **gürültü artar** (√N). İkisi ters yöne çekiyor: daha temiz ama daha gürültülü bir ortalama.
- Gözle en büyük değişiklik ~150–200 ms'de: doğrularda araba yükseldi. 110–150 ms'de (ERP CORE'un N170 penceresi) iki dalga hâlâ çok yakın.

## 5. Veri kalitesi: aSME (Luck 6.7)
Her denemenin pencere ortalaması → standart sapma ÷ √N. **PO8, 110–150 ms:**

| | Yüz | Araba | Fark |
|---|---|---|---|
| Hepsi | 4,53 ± 1,21 µV (N=78) | 5,07 ± 1,04 µV (N=78) | −0,54 µV |
| Doğrular | 4,99 ± 1,23 µV (N=60) | 5,19 ± 1,13 µV (N=51) | −0,20 µV |

- **aSME arttı** (araba 1,04 → 1,13). Deneme azalınca gürültü artar. √(78/51) ≈ 1,24 kat beklenirdi; 1,09 kat arttı. Doğru denemeler biraz daha temiz olduğu için tam oran tutmuyor.
- **Ders 2'deki "fark gürültünün yanında küçük" cümlesinin sayılı hâli:** Fark −0,20 µV, tek bir ölçümün aSME'si ~±1,2 µV. Fark ölçüm belirsizliğinin altında. Bu tek kişide **"yüzler arabadan daha negatif" diyemem.**

## 6. Pencere tuzağı

| Pencere | Hepsi: fark | Doğrular: fark |
|---|---|---|
| 110–150 ms (önceden seçilmiş) | −0,54 µV | −0,20 µV |
| 150–200 ms (deneme) | −0,03 µV | **−1,59 µV** |

- Aynı veri, pencereyi kaydırınca fark neredeyse sıfırdan −1,59'a çıkıyor.
- Pencereleri deneyip farkın en büyük çıktığını seçersem gürültünün en "şanslı" anını yakalarım. Fark gerçek değil, seçimin kendisinden gelebilir (EEG Kitabım, sızıntı laboratuvarı).
- −1,59 bile güvenilir değil: farkın belirsizliği ≈ √(1,14² + 1,12²) ≈ 1,6 µV, yani fark kendi belirsizliği kadar.
- ⚠️ **Uygulamada dikkat:** Ölçüm fonksiyonunun varsayılan penceresini değiştirmek, ana ölçümü istemeden "en iyi görünen" pencereye kaydırır. Ana ölçüm 110–150 ms'de kalır, başka pencereler ayrı hücrede denenir.
- **Ders:** Pencere veriye bakmadan önce seçilir. Yapay zekâ yüzü deneyinde bunu analizden önce yazacağım (ön kayıt).

## 7. Bonus: bootstrap SME ile N170 gecikmesi
Denemeleri yerine koyarak 1000 kez yeniden çektim, her seferinde 110–220 ms içindeki en negatif noktayı buldum.

![](gorseller/11_bootstrap_gecikme.png)

- **Gerçek veride tepe:** 147 ms. **bSME:** ±18,8 ms.
- Histogram tek yerde toplanmıyor: **~147 ms ve ~178 ms'de iki yığılma** ve pencerenin kenarında (220 ms) küçük bir yığın var.
- Anlamı: Bu kişide tek, net bir N170 tepesi yok. En negatif nokta bazen birine, bazen öbürüne düşüyor. Kenara yığılma, bazen pencerenin içinde gerçek bir çukur bulunamadığını gösteriyor.
- Tek kişide gecikme ölçmek ortalama genlikten çok daha zor.

## 8. Öğrendiklerim
- **Bin = hangi denemeleri ortalayacağımın kuralı.** Doğru yanıt ve tepki süresi şartı eklenebilir.
- **Hatalı denemeyi atmak** sinyali temizler ama gürültüyü artırır; ikisini birlikte düşün.
- **aSME,** "fark küçük" demek yerine **ne kadar küçük** olduğunu sayıyla söylememi sağlıyor.
- **Pencereyi veriye bakıp seçme.** Ana ölçüm önceden belirlenir, denemeler ayrı yapılır.

## Sıradaki
EEG Kitabım **Bölüm 2** (Hafta 3–4): Luck Bölüm 4 (filtreleme) ve Bölüm 5 (referans). Ders 2'de "önizleme" olarak yaptığım 0,1–30 Hz filtreyi ve ortalama referansı bu sefer nedenleriyle öğreneceğim.

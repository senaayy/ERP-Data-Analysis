# Ders 7: Birden çok katılımcı: büyük ortalama, puan ve t-testi

**Veri:** ERP CORE N170, katılımcı 1–10 (OSF, "N170 Raw Data and Scripts Only")
**Okuma:** Luck, Bölüm 3 (birden çok katılımcı) ve Bölüm 10 (skorlama ve istatistik). Özet: `Luck_Bolum3_10_Olcme_Istatistik.pdf`
**Not defteri:** `notebooks/07_grup.ipynb`
**Önceden belirlenen ölçüm:** PO8 (ve PO7/PO8 kümesi), 110–150 ms ortalama genlik (ERP CORE makalesi, Tablo 2)

## 1. Her katılımcıya aynı ön işleme

Ders 2–6'daki bütün adımlar tek bir fonksiyonda:

1. Göz kanalları, montaj, 0,1–30 Hz filtre, kötü kanallar
2. Ortalama referans, bipolar VEOG (VEOG_lower − FP2) ve HEOG
3. ICA: 1–30 Hz / 100 Hz kopyada eğit, VEOG ile en çok benzeşen bileşeni çıkar
4. Resim olay kodlarını **26 ms ileri kaydır** (monitör gecikmesi, bkz. bölüm 3)
5. Doğru yanıtlı yüz ve araba denemeleri, epoklar (−200 ile 800 ms)
6. Uyaran anında kırpılan denemeleri at (±50 ms'de VEOG > 100 µV)
7. **C.R.A.P.:** ICA'dan sonra herhangi bir EEG kanalında tepeden tepeye > 200 µV olan denemeleri at (Luck 9.7: göz artefaktını düzelt, C.R.A.P.'i reddet)

## 2. Kötü kanallar: önce sayı, sonra göz

- Her kanalın oynaklığı (standart sapma) ortanca kanalın kaç katı ("×") hesaplandı. ×3 ve üstü şüpheli.
- FP1 ve FP2 birlikte yüksekse (3, 4, 7, 9, 10. kişiler) sebep göz kırpmasıdır; kanal sağlamdır (simetri kuralı).
- Üç şüpheli, kaydın tamamı boyunca komşuları ve simetriğiyle karşılaştırıldı:

| Kişi | Kanal | Ne görüldü | Karar |
|---|---|---|---|
| 5 | Oz (×3,9) | Büyük iniş çıkışlar aynı anlarda O1 ve O2'de de var (baş hareketi) | Sağlam |
| 6 | FP2 (×3,9) | Tek bir büyük sıçrama (5. sn, deney başı); gerisi FP1 ile aynı | Sağlam |
| 8 | P9 (×4,2) | Tek bir sıçrama (703. sn, 2600 µV); gerisi P10 gibi | Sağlam |

![](gorseller/kanal_yorum_k5_Oz.png)

- **Ders:** Oynak kanal ≠ kötü kanal. Sorun elektrotta değil, bazı anlardaysa kanal tutulur; o anlara denk gelen denemeler C.R.A.P. adımıyla atılır.
- **Sonuç:** Sadece katılımcı 1'de Oz kötü işaretlendi.

## 3. Monitör gecikmesi: 26 ms

![](gorseller/28_kayma_oncesi_pencere.png)

- İlk çalıştırmada 110–150 ms penceresi (gri) çoğu kişide **P1'in tepesine ya da inişine** düştü; N170'in dibi yaklaşık 26 ms sonraydı.
- **Sebep:** ERP CORE'da resim, olay kodundan 26 ms sonra LCD monitörde beliriyor. ERP CORE olay kodlarını bu kadar kaydırmış ve 110–150 ms penceresini kaydırılmış zamana göre belirlemiş. Ders 2'den beri kaydırma yapılmamıştı; "110–150 ms" aslında resimden sonraki 84–124 ms'ydi.
- **Bu, veriye bakıp pencere değiştirmek değil:** Pencere aynı kaldı; veri setinin belgelediği zaman düzeltmesi uygulandı.
- **Ders 3–6'ya etkisi:** O derslerdeki katılımcı 1 sayıları (PO8, 110–150 ms) büyük ölçüde P1'i ölçüyordu. Yöntemler geçerli, sayılar değişir.

## 4. Her katılımcıyı kontrol et (Luck 3.3–3.4)

| Kişi | Göz IC (r) | Kalan yüz / araba | Atılan % yüz / araba | Uyaran anı | C.R.A.P. |
|---|---|---|---|---|---|
| 1 | 0 (0,93) | 54 / 49 | 11,5 / 7,5 | 8 | 3 |
| 2 | 0 (0,81) | 79 / 79 | 0,0 / 0,0 | 0 | 0 |
| 3 | 0 (0,97) | 75 / 74 | 3,8 / 1,3 | 0 | 4 |
| 4 | 0 (0,96) | 75 / 70 | 3,8 / 1,4 | 4 | 0 |
| 5 | 0 (0,98) | 72 / 68 | 10,0 / 13,9 | 19 | 0 |
| 6 | 0 (0,82) | 59 / 58 | 1,7 / 1,7 | 0 | 2 |
| 7 | 0 (0,95) | 78 / 76 | 2,5 / 0,0 | 0 | 2 |
| 8 | 0 (0,98) | 80 / 68 | 0,0 / 1,4 | 1 | 0 |
| 9 | 0 (0,98) | 78 / 78 | 0,0 / 0,0 | 0 | 0 |
| 10 | 0 (0,97) | 64 / 67 | 1,5 / 2,9 | 3 | 0 |

- ICA herkeste göz kırpmasını ayırdı: bileşen 000, VEOG korelasyonu 0,81–0,98.
- En yüksek atılma %13,9 (katılımcı 5); herkes %25'in altında → **kimse dışlanmadı.**
- Uyaran anında en çok kırpanlar 5 (19) ve 1 (8).
- 5 ve 8'deki büyük olaylar denemelerin dışına (molalara) denk gelmiş; C.R.A.P. sıfır.

## 5. Her kişinin dalgası (önizleme, Luck 3.7)

![](gorseller/25_kisi_dalgalari_PO8.png)

- Sıra herkeste aynı: **P1** (~100 ms, yukarı) → **N170** (~130–160 ms, aşağı) → büyük geç pozitiflik.
- Gri pencere (110–150 ms) düzeltmeden sonra N170'in dibine oturuyor.
- Yüz açıkça daha negatif: 4, 6, 7, 9. Yakın: 2, 3, 10. Araba biraz daha negatif: 5, 8 (arabanın dibi daha geç). Belirsiz: 1 (en gürültülü kişi).

## 6. Büyük ortalama ve fark dalgası (Luck 3.5, 3.11)

![](gorseller/26_buyuk_ortalama_yorum.png)

- Fark dalgası (yüz − araba) pencerede negatif: **PO8'de ≈ −5,5 µV, PO7'de ≈ −2,5 µV.**
- **Sağ yarıküre baskın:** Etki PO8'de iki kat güçlü. Yüz işlemede sağ fusiform bölge baskındır (sağ arka hasarda prosopagnozi, "yüz körlüğü").
- **Yüzün N170'i daha erken:** Mavi dip turuncudan önce iniyor. Arabanın dibi sürerken fark kısa süre pozitife çıkıyor; bu ayrı bir etki değil, zamanlama farkının yan etkisi.
- **Daha negatif = daha büyük N170:** Görme bölgeleri yüzlere arabalardan daha güçlü ve daha erken tepki veriyor; bu, resim göründükten yaklaşık 130–150 ms sonra oluyor.

## 7. Puanlar ve t-testi (Luck 3.7–3.8)

PO8, 110–150 ms ortalama genlik (µV):

| Kişi | Yüz | Araba | Fark |
|---|---|---|---|
| 1 | 1,07 | 6,33 | −5,25 |
| 2 | −1,36 | 1,83 | −3,18 |
| 3 | 9,13 | 11,90 | −2,77 |
| 4 | 3,00 | 1,29 | 1,71 |
| 5 | −1,66 | 0,22 | −1,89 |
| 6 | −2,61 | 2,35 | −4,96 |
| 7 | −5,28 | −0,85 | −4,44 |
| 8 | −6,97 | −5,09 | −1,88 |
| 9 | −5,96 | −2,76 | −3,19 |
| 10 | −0,14 | 3,73 | −3,86 |

| Ölçüm | Yüz ort. | Araba ort. | Fark | Negatif | t(9) | p | dz |
|---|---|---|---|---|---|---|---|
| PO8 | −1,08 | 1,89 | −2,97 | 9/10 | −4,67 | 0,0012 | −1,48 |
| PO7/PO8 kümesi | −0,32 | 1,94 | −2,27 | 9/10 | −5,14 | 0,0006 | −1,63 |

![](gorseller/27_kisi_cizgileri.png)

- Ortalamalar büyük ortalama grafiğiyle uyuşuyor (Luck 3.8 kontrolü).
- **Kişiler arası fark çok büyük** (araba −5 ile +12 µV), ama **10 kişiden 9'unda yüz daha negatif.** Eşleştirilmiş test bu yüzden güçlü: herkes kendi içinde karşılaştırılıyor.
- **Küme daha güçlü sonuç verdi:** Ortalama fark daha küçük, ama iki kanalın ortalaması gürültüyü azalttı (Luck 3.10, 10.10).
- **Katılımcı 1:** Ders 3–6'da fark ≈ 0 çıkmıştı; düzeltmeden sonra −5,25 µV. Önceki sıfır sonucunun bir kısmı zamanlama hatasındanmış.

## 8. Tepe genliği ve gecikme (Luck 10.6–10.8)

| Ölçüm | Yüz | Araba | Fark | t | p |
|---|---|---|---|---|---|
| Ortalama genlik (110–150 ms) | −1,08 µV | 1,89 µV | −2,97 µV | t(9) = −4,67 | 0,00118 |
| Tepe genliği (110–200 ms) | −4,12 µV | −2,94 µV | −1,18 µV | t(9) = −1,37 | 0,20 |
| Tepe gecikmesi | 136,1 ms | 154,2 ms | −18,1 ms | t(9) = −4,66 | 0,00118 |
| %50 kesirli alan (6 kişi) | | | −11,9 ms | t(5) = −6,64 | 0,00117 |

- **Üç satırdaki p ≈ 0,0012 kopyalama hatası değil:** Aynı veriden yeniden hesaplandı (0,001176; 0,001180; 0,001171). Üç farklı testin p değerlerinin dört basamakta aynı çıkması bir tesadüf.

- **Yüz daha erken:** İki gecikme ölçümü de aynı sonucu veriyor; kesirli alanın hesaplanabildiği 6 kişinin 6'sında yüz daha erken.
- **Tepe genliğinde fark anlamlı değil:** Tepe ölçümü her koşulun dibini kendi zamanında bulur; derinlikler yakın. Ortalama genlik ise sabit pencereye bakar; yüzün dibi pencerenin içinde, arabanınki kısmen dışında. **Ortalama genlikteki farkın bir kısmı zamanlama farkından geliyor olabilir.** (İki koşucuyu 10. saniyede fotoğraflamak: biri önde görünür, ama sadece daha önce başlamış olabilir.)
- **10 kişiyle "tepe genliğinde fark yok" kesin değil**, sadece gösterilemedi; tepe ölçümü zaten gürültüye duyarlı.
- **Kesirli alan 4 kişide hesaplanamadı (1, 3, 4, 6):** Bir koşulda dalga sıfırın altına inmiyor (N170, P1'in üstüne biniyor). Sıfıra göre tanımlanan ölçümlerin zayıf noktası; fark dalgası üzerinde ölçmek bir çözüm (Luck 10.8).
- Kesirli alan satırında yüz ve araba ortalamaları yazılmadı: hesaplanabilen kişi grupları iki koşulda farklı olduğu için fark sütunuyla tutarsız olurdu. Doğru okuma: 6 kişide yüz ortalama 12 ms daha erken.

## 9. Öğrendiklerim
- **Tek kişiden sonuç çıkmaz:** 10 kişide etki net, katılımcı 1 tek başına en gürültülü kişiydi.
- **Veri setinin belgesini oku:** 26 ms'lik monitör gecikmesi Ders 2'den beri ölçümü kaydırıyordu.
- **Oynak kanal ≠ kötü kanal:** Komşular, süre, simetri.
- **Pencere ve kanal önceden:** PO8, 110–150 ms, ERP CORE makalesinden.
- **Önce ortalamalara bak, sonra t-testi;** eşleştirilmiş test kişiler arası farkı yok sayar.
- **Kanal kümesi gürültüyü azaltır.**
- **Farklı ölçümler farklı soruları yanıtlar:** Genlik "ne kadar", gecikme "ne zaman". Sabit pencerede ortalama genlik, zamanlama farkından da etkilenebilir.

## Sıradaki
EEG Kitabım **Bölüm 5**: Luck Bölüm 12.

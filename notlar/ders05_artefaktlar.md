# Ders 5: Kötü kanallar ve artefaktlar

**Veri:** ERP CORE N170, katılımcı 1 (doğru yanıtlı denemeler: yüz 61, araba 53)
**Okuma:** Luck, Bölüm 7 (kötü kanallar ve interpolasyon) ve Bölüm 8 (artefakt tespiti ve reddi). Özet: `Luck_Bolum7_8_Kanallar_Artefaktlar.pdf`
**Not defteri:** `notebooks/05_artefaktlar.ipynb`

## 1. Kötü kanal nasıl tanınır? (Luck 7.2)

![](gorseller/kafa_haritasi.png)

**Kanal adları:** Harf bölgeyi söyler (FP alın, F ön, C tepe, P arka-üst, PO, O ense). Tek sayı sol, çift sayı sağ; sayı büyüdükçe kulağa yaklaşır. **z** orta çizgi.

**Kötü kanal ile kötü an farklı:**
- **Kötü kanal:** Elektrot bozuk; kaydın çoğunda anlamsız sinyal. Çözüm: kanalı at ya da interpole et.
- **Kötü an:** Kanal sağlam, o anda bir artefakt oldu (göz kırpması gibi). Çözüm: o denemeyi at, kanal kalır.

**Üç soru:**
1. **Komşular:** Yanındaki kanallara benziyor mu?
2. **Süre:** Sorun kaydın çoğunda mı, bir anlık mı?
3. **Simetri:** Öbür taraftaki eşi (F7–F8, FP1–FP2, PO7–PO8) aynı şeyi gösteriyor mu? Gösteriyorsa kaynak vücut (göz, kas), elektrot değil.

| Kötü kanal | Kötü kanal değil |
|---|---|
| Komşularından çok büyük yavaş kayma (Oz) | Göz kırpması: FP1 ve FP2 birlikte tümsek |
| Uzun süre düz çizgi | İki taraflı kas gürültüsü (F7 ve F8 birlikte) |
| Tek kanalda sürekli gürültü | Alfa ritmi: arka kanallarda düzenli 10 Hz |
| Sürekli tekrar eden sıçramalar | Tek seferlik sıçrama |

- Kanalın oynaklığı (standart sapma) bir ipucudur: Oz 100 µV, ortanca kanal 20,8 µV. Ama FP1 (79,2) ve FP2 (85,8) da yüksek, çünkü kırpmaları taşıyorlar. Sayı "buna bak" der, karar gözle verilir.
- Oz kaydın her yerinde bozuk değil (örneğin 74–82. saniye). Kötü kanalı bulmak için kaydın tamamını kaydırarak izlemek gerekir.

## 2. Bozuk Oz: unut, at ya da tahmin et (Luck 7.3–7.5)

**PO8, 110–150 ms ortalama genlik (µV):**

| Seçenek | Yüz | Araba |
|---|---|---|
| Unut (Oz ortalama referansa girdi) | 5,10 ± 1,20 | 5,21 ± 1,13 |
| At (Oz kötü işaretli) | 4,99 ± 1,23 | 5,19 ± 1,13 |
| Tahmin et (Oz interpole edildi) | 5,01 ± 1,20 | 5,09 ± 1,12 |

![](gorseller/17_oz_unut_at_PO8.png)

- **Oz, uzaktaki PO8'i nasıl bozdu?** Ortalama referans 30 kanalın ortalaması; Oz kayınca ortalama da kaydı ve her kanaldan çıkarıldığı için PO8'e geçti. 78–81. saniyede PO8 yaklaşık 50 µV kaydı.
- **Sayılar neden az değişti?** (1) Oz 30 kanaldan biri, etkisi yaklaşık 30'da bir. (2) Oz'un bozukluğu yavaş bir kayma; 1 saniyelik epokta neredeyse sabit, taban çizgisi düzeltmesi onu siliyor.
- **"Unut" güvenli değil:** Oz sık sık sıçrasaydı taban çizgisi silemezdi, bozukluk bütün kanallara bulaşırdı.
- **At ile tahmin et arasında fark yok** (< 0,1 µV): PO8 Oz'dan uzak. Seçim önemli olurdu: bozuk kanal ölçüm kanalı ya da komşusu olsaydı, ya da kanal sayısı azsa (Unicorn, 8 kanal).

## 3. Göz kanalları: VEOG ve HEOG (Luck 8.6–8.7)

- **VEOG (dikey):** Göz altı − göz üstü. Göz kırpmasını yakalar, tümsek ya da çukur gibi görünür. ERP CORE'da göz üstü elektrotu yok, en yakını FP2: **VEOG = VEOG_lower − FP2**.
- **HEOG (yatay):** Sol göz kenarı − sağ göz kenarı. Sağa sola bakışı (sakkad) yakalar, basamak gibi görünür. **HEOG = HEOG_left − HEOG_right**.
- **Tepeden tepeye:** Bir denemede en yüksek nokta eksi en düşük nokta.

![](gorseller/kirpma_nasil_taninir.png)

- **Kırpma şekliyle tanınır:** Bir kere olan, yaklaşık 300 ms süren, yüzlerce µV'luk tek bir çukur (deneme 60: 372 µV).
- **Gürültü kırpma değildir:** Deneme 52 sürekli ve düzenli inip çıkıyor (yaklaşık 20 Hz). Tepeden tepeye 110 µV, ama tek bir büyük olay yok.
- **Ölçek:** N170 yaklaşık 5–10 µV, kırpma yaklaşık 300 µV, yani 30–60 kat büyük.
- **Zamanlama:** Deneme 60'taki kırpma 250 ms'de başlıyor, N170 penceresinden (110–150 ms) sonra. Kişi resmi görüp sonra kırpıyor.

## 4. Eşiği veriyle seçmek (Luck 8.8)

![](gorseller/18_veog_histogram.png)

- **İki küme:** Solda kırpmasız denemeler (50–200 µV), sağda kırpmalı denemeler (320–400 µV). Arada 250–320 µV civarında boşluk.
- Bu katılımcının göz kanalı gürültülü: kırpmasız denemeler bile ortanca 109 µV. Hazır bir "100 µV" eşiği her kişiye uymaz, önce histograma bakılır.

| Eşik (µV) | Atılan | Kalan yüz / araba | Fark ± belirsizlik (µV) |
|---|---|---|---|
| 75 | %85,1 | 8 / 9 | 2,54 ± 4,42 |
| 100 | %58,8 | 29 / 18 | 0,48 ± 2,79 |
| 150 | %24,6 | 48 / 38 | −0,12 ± 1,90 |
| 200 | %17,5 | 51 / 43 | 0,33 ± 1,88 |
| 250 | %14,0 | 53 / 45 | 0,41 ± 1,81 |
| 300 | %13,2 | 54 / 45 | 0,54 ± 1,79 |
| 400 | %2,6 | 60 / 51 | −0,20 ± 1,67 |
| yok | %0 | 61 / 53 | 0,27 ± 1,66 |

![](gorseller/19_esik_belirsizlik.png)

- **Eşik sıkılaştıkça iki şey olur:** Kirli denemeler gider (belirsizlik azalır), ama deneme sayısı da azalır (belirsizlik artar). 75 µV temiz denemeleri attığı için belirsizlik en yüksek.
- **Seçtiğim eşik: 250 µV.** Histogramdaki boşlukta; sadece kırpmaları atıyor. 200 µV ile belirsizlik neredeyse aynı.
- **"Hiç ret yapma" en düşük belirsizliği verse de doğru değil:** Belirsizlik sadece gürültüyü (zarar 1) ölçer; karıştırıcıyı (zarar 2) ve uyaranın görülmemesini (zarar 3) ölçmez.
- **Fark eşikten eşiğe işaret değiştiriyor** (+0,48, −0,12, +0,33...). Fark sıfır civarında, belirsizlik farktan çok büyük: bu katılımcıda 110–150 ms'de güvenilir bir yüz–araba farkı yok. Tek kişiden sonuç çıkmaz.

## 5. Karıştırıcı kontrolü (Luck 8.3)

| Eşik (µV) | Yüz atılan | Araba atılan | Fark |
|---|---|---|---|
| 100 | %52,5 | %66,0 | 13,5 puan |
| 150 | %21,3 | %28,3 | 7 puan |
| 250 | %13,1 | %15,1 | 2 puan |

- **250 µV'ta oranlar yakın:** Gerçek kırpmalar iki koşulda neredeyse eşit sıklıkta. Kırpmalar karıştırıcı değil.
- **100 µV'ta uzak:** Bu eşik çoğunlukla temiz ama gürültülü denemeleri atıyor. Kötü eşik, kendisi koşullar arası dengesizlik yaratır.
- Ortalama VEOG iki koşulda N170 penceresinde üst üste; ikisi de 400 ms'den sonra birlikte iniyor (resmi gördükten sonraki kırpmalar).

## 6. Uyaran anında kırpma (Luck 8.3, zarar 3)

- Uyaranın −50 ile +50 ms arasında VEOG'da 100 µV'tan büyük değişim: **114 denemenin 10'unda**.
- Bunların sadece **3'ü** 250 µV'luk genel eşikle yakalanıyor.
- Uyaran anında göz kapalıysa kişi resmi görmedi; bu denemeler eşik ne olursa olsun ayrı bir kontrolle atılmalı.

## 7. Hareketli pencere (Luck 8.9)

![](gorseller/kayma_vs_kirpma.png)

- **Yavaş kayma:** Ter, jel kuruması ya da hafif kafa hareketiyle sinyalin yavaşça bir yöne gitmesi. Beyinden gelmez.
- **Bütün epok yöntemi** sadece "en yüksek − en düşük" sorar; yavaş kaymayı kırpma sanır (yanlış alarm).
- **Hareketli pencere** 200 ms'lik parçalara (100 ms kayarak) bakar, en büyüğünü alır: "kısa bir anda ne kadar değişti?" Kayma yavaş olduğu için elenmez, kırpma hızlı olduğu için yakalanır.

| Eşik (µV) | Bütün epok | Hareketli pencere |
|---|---|---|
| 100 | %58,8 | %44,7 |
| 150 | %24,6 | %17,5 |
| 250 | %14,0 | %10,5 |

- Hareketli pencere her eşikte daha az deneme atıyor; kurtarılanlar yavaş kayan ama kırpmasız denemeler.
- 100 µV'ta hâlâ %45: hareketli pencere yavaş kaymayı çözer, bu katılımcıdaki hızlı 20 Hz uğultuyu çözmez.
- 200 ms'den uzun süren bir kırpma tek pencereye sığmayabilir; kurtarılan denemelere gözle bakmak gerekir.

## 8. Öğrendiklerim
- **Önce gözle bak, sonra otomatikleştir.** Eşik de kötü kanal kararı da veriye bakarak verilir.
- **Kötü kanal ile kötü an farklı:** Kanal komşularından farklı, kaydın çoğunda bozuk ve simetriğinde yoksa kötüdür.
- **Kötü kanalı referanstan önce işaretle;** yoksa ortalama referans bozukluğu bütün kanallara dağıtır.
- **Eşiği histograma ve belirsizliğe bakarak seç,** sonra koşullar arası atılma oranlarını karşılaştır.
- **Artefaktın üç zararı ayrı ayrı kontrol edilir:** gürültü (belirsizlik), karıştırıcı (koşul başına atılma oranı), duyusal girdi (uyaran anında kırpma).

## Sıradaki
Luck **Bölüm 9**: ICA ile artefakt düzeltme. Kırpmalı denemeleri atmak yerine kırpmayı sinyalden çıkarmak; deneme kaybetmeden temizlemek.

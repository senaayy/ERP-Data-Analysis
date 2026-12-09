# Ders 10: Tek pipeline: ham veriden sonuca

**Veri:** ERP CORE N170, 10 katılımcı
**Okuma:** Luck, Bölüm 11 (betik yazma), Ek 2 (sorun giderme), Ek 3 (örnek ön işleme). Özet: `Luck_Bolum11_Ek2_Ek3_Pipeline.pdf`
**Not defteri:** `notebooks/10_tek_pipeline.ipynb`

## 1. Pipeline'ın yapısı

![](gorseller/pipeline_akis.png)

- **Bütün sayılar en üstte, tek bir `AYARLAR` sözlüğünde.** Kodun içinde sayı yok.
- **Küçük fonksiyonlar, Luck'ın sırasıyla:** oku ve hazırla → ICA → interpolasyon → ortalama referans → olaylar (26 ms kayma) → epok ve uyaran anı kırpması.
- **ICA ağırlıkları kaydediliyor;** ikinci çalıştırmada yeniden hesaplanmıyor.
- **Ön işleme ayarı değişirse dosya adı da değişiyor;** eski sonuç yanlışlıkla kullanılmıyor.
- **C.R.A.P. reddi ve ölçüm ayrı:** Bunları değiştirmek için ön işlemeyi baştan yapmak gerekmiyor.

**Ders 7'den farklar:**

| Adım | Ders 7 | Ders 10 |
|---|---|---|
| Referans | ICA'dan önce (n − 1 bileşenle telafi) | ICA'dan sonra |
| Kötü kanal | Referansa girmedi | Önce interpolasyon, sonra referans |
| %25 kuralı | Koşul başına | Koşullar birleşik (Luck) |
| ICA | Her seferinde yeniden | Kaydediliyor |
| Göz bileşeni bulunamazsa | Sessizce devam | Uyarı veriyor, en yüksek korelasyonlu bileşeni alıyor |

**Körü körüne izleme:** Luck'ın "ICA kopyasından molaları ve çılgın bölümleri at" önerisi katılımcı 1'de denendi. Göz bileşeninin VEOG korelasyonu 0,87'den 0,64'e düştü ve kırpma iki bileşene bölündü. Bu adım ayarlarda var ama kapalı.

## 2. Sonuç: Ders 7 ile aynı mı?

PO8 ve PO7/PO8, 110–150 ms ortalama genlik, 10 kişi:

| | Ders 7 | Ders 10 |
|---|---|---|
| PO8 fark | −2,97 µV | −2,91 µV |
| PO8 t(9), p | −4,67, 0,0012 | −4,83, 0,0009 |
| PO8 dz | | 1,53 |
| PO7/PO8 t(9), p | −5,14 | −5,61, 0,0003 |
| Negatif fark | 9/10 | 9/10 |

- **Pipeline tekrarlanabilir:** Farklı sırayla yazılmış iki pipeline aynı sonucu verdi. Küçük farklar referansın yeri, interpolasyon, %25 kuralı ve yanıt süresinin tam hesabından.
- **Sonuç büyük ölçüde değişseydi** önce mantık hatası aranırdı (Ek 2).

**Grafikte gecikme farkı:**
- Büyük ortalamada yüzün N170 tepesi arabanınkinden önce geliyor; iki tepenin derinliği neredeyse aynı (≈ −2 µV). Kişi bazında ölçülen fark Ders 7'de: tepe gecikmesi 18,1 ms (10 kişi), %50 kesirli alan 11,9 ms (6 kişi).
- 110–150 ms'de araba hâlâ P1 tepesinde. Pencerede ölçülen farkın bir kısmı zamanlamadan kaynaklanıyor olabilir: Luck'ın "gecikme gibi görünen genlik farkı" (11.4). (İki koşucuyu 10. saniyede fotoğraflamak: biri önde görünür, ama sadece daha önce başlamış olabilir.)
- Yüzün P1'i de daha erken (≈ 90'a karşı ≈ 110 ms): Basit görsel farklar olabilir; karıştırılmış resimlerle kontrol edilmeli.

## 3. Decoding: Ders 8 ile aynı mı?

- Tepe ≈ %68, ≈ 125 ms'de (Ders 8: ≈ %67, 120–130 ms). Yükseliş ≈ 70 ms'de başlıyor, 400 ms'den sonra yavaşça şansa iniyor.
- İki pipeline aynı sonucu verdi.

## 4. Ayarları değiştirmek

| Deneme | Analize giren | PO8 fark | p |
|---|---|---|---|
| Önceden seçilen (110–150 ms, 200 µV) | 10 | −2,91 µV | 0,0009 |
| Pencere 150–190 ms | 10 | **+2,91 µV** (0/10 negatif) | 0,0029 |
| C.R.A.P. 150 µV | 8 (1 ve 3 dışlandı) | −2,67 µV | 0,0072 |

- **Pencereyi 40 ms kaydırınca farkın işareti tersine döndü,** ikisi de anlamlı. 150–190 ms'de yüzün N170'i bitmiş, araba tam N170'inin dibinde. Pencereyi sonuçlara bakarak seçen biri istediği yönde sonuç bulabilir. **Pencere önceden seçilir (ön kayıt).**
- **Sıkı ret eşiği** iki kişiyi %25 kuralıyla dışladı. Etki aynı yönde ve büyüklükte kaldı (dz 1,33); p'deki artış kişi kaybından. Sonuç ret eşiğine duyarlı değil. Sıkı eşik güç kaybettirir; eşik de önceden ve veri kalitesine bakarak seçilir.

## 5. Yapay zeka yüzü deneyi için

- **Koşullar:** gerçek yüz, yapay zeka yüzü, ev. Ölçüm ve decoding aynı kalır.
- **Unicorn için değişecekler:**
  - Ekran gecikmesi fotosensörle **ölçülecek**; ERP CORE'un 26 ms'si geçerli değil.
  - 8 kanal ve göz kanalı yok: ICA zayıf, kırpmalar reddetmeyle yakalanacak.
  - Çentik filtre 50 Hz.
- **Ön kayıt (OSF), veri toplamadan önce:** hipotez, kanal ve pencere (literatürden), dışlama kuralları, istatistik testi, katılımcı sayısı.

## 6. Öğrendiklerim

- **İyi bir pipeline:** ayarlar en üstte, küçük parçalar, kaydedilen ara sonuçlar, sessiz hatalara karşı uyarılar.
- **Tekrarlanabilirlik bir kontroldür:** Farklı yazılmış iki pipeline aynı sonucu veriyorsa kod büyük ihtimalle doğrudur.
- **Analiz kararları sonucu değiştirebilir:** 40 ms'lik pencere kayması farkın işaretini çevirdi. Kararlar veriye bakmadan önce verilir.
- **Körü körüne izleme:** Kitaptaki bir öneri bile her veride işe yaramayabilir; kontrol et.

## Kitap bitti

EEG Kitabım Bölüm 1–6 tamamlandı (Luck Bölüm 1–12, Ek 1–3, zaman-frekans). Sıradaki: kodu GitHub'a koymak ve yapay zeka yüzü deneyinin ön kaydını yazmak.

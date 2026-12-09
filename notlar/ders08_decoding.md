# Ders 8: Decoding: tek denemeden yüz mü araba mı?

**Veri:** ERP CORE N170, 10 katılımcı. Ders 7'de işlenen epoklar (ICA'lı, 26 ms düzeltmeli), 100 Hz'e indirildi.
**Okuma:** Luck, Bölüm 12 (decoding). Özet: `Luck_Bolum12_Decoding.pdf`
**Not defteri:** `notebooks/08_decoding.ipynb`

## 1. Soru değişti

- **Ders 7, ortalama genlik:** "10 kişinin ortalamasında yüz, arabadan farklı mı?"
- **Ders 8, decoding:** "Tek bir denemeye bakıp yüz mü araba mı olduğunu tahmin edebilir miyim? Bu bilgi beyinde ne zaman var?" BCI'ın sorusu bu.

![](gorseller/decoding_ozu.png)

**Nasıl yapıldı:**
- Her 10 ms'de ayrı bir doğrusal SVM. Girdisi o andaki bütün kanalların voltajı, çıktısı yüz ya da araba.
- **Çapraz doğrulama:** 5 katlı (4 parçayla eğit, 1 parçayla test et), farklı bölmelerle 5 kez tekrar.
- **Ölçekleme pipeline'ın içinde:** `make_pipeline(StandardScaler(), LinearSVC())`. Her katta sadece eğitim verisinden hesaplanıyor, test verisi eğitime sızmıyor.
- **Deneme sayıları eşitlendi:** `ep.equalize_event_counts(["yuz", "araba"], method="random")`. Fazla olan sınıftan (genelde yüz) rastgele denemeler çıkarıldı.

## 2. Tek kişi: gürültü büyük

- Katılımcı 1: en yüksek doğruluk ≈ %68, 160 ms'de, N170 zamanında.
- Uyarandan önce doğruluk %40–64 arasında inip çıkıyor. Sebep az deneme: her sınıfta ≈ 50 deneme, her test katında ≈ 20. Yazı tura gibi; 20 atışta 13 yazı tesadüf olabilir.
- Tek kişinin dalgasından "şu milisaniyede başladı" denemez.

## 3. 10 kişi: grup doğruluk dalgası

![](gorseller/29_decoding_grup.png)

Her zaman noktasında 10 kişinin doğruluğu %50 ile karşılaştırıldı (tek örneklem t-testi, FDR düzeltmesi).

- **Uyarandan önce:** Ortalama %50 civarında; −120 ve −20 ms'de iki tek anlamlı nokta. Sızıntı ya da dengesizlik olsaydı bütün dönem yüksek olurdu. Bunlar yanlış alarm: FDR yanlış alarmları sıfırlamaz, anlamlı noktaların ≈ %5'inde tutar.
- **Başlangıç:** Kesintisiz anlamlılık ≈ 70 ms'de başlıyor. Tepe ≈ %67, 120–130 ms'de, Ders 7 penceresinin içinde.
- **70 ms, P1'in zamanı:** Yüz ve araba resimlerinin şekli, kontrastı, parlaklığı farklı. Görme sistemi bu basit farkları çok erken ayırıyor.
- **Başlangıç zamanı "beynin yüzü tanıdığı an" değil:** Gürültüye, kişi sayısına ve filtreye bağlı. Söylenebilecek: "En geç 70 ms'de bilgi var."
- **Sonrası:** ≈ 480 ms'ye kadar %55–60'ta, kesintisiz anlamlı. Bilgi N170'ten sonra da sürüyor. Ortalama genlik sadece PO8'e ve 110–150 ms'ye baktığı için bunu görmemişti.

## 4. Decoding mi, ortalama genlik mi daha hassas? (Luck 12.8)

Aynı pencere (110–150 ms), aynı 10 kişi:

| Ölçüm | Ortalama | t(9) | p | \|dz\| |
|---|---|---|---|---|
| Ortalama genlik, PO8 (yüz − araba) | −2,56 µV | −4,20 | 0,0023 | 1,33 |
| Decoding (doğruluk − %50) | +15,5 puan | 10,28 | < 0,0001 | 3,25 |

- **Decoding'in etki büyüklüğü ≈ 2,5 kat daha büyük** (aynı 10 kişi, aynı 110–150 ms penceresi: |dz| 3,25'e karşı 1,33). Luck'ın ERP CORE N170 sonucuyla tutarlı.
- Ders 7'den biraz farklı sayılar (−2,97 µV, p = 0,0012): 100 Hz'e indirildiği için pencere daha az ve biraz kaymış noktalardan hesaplanıyor.

![](gorseller/30_genlik_vs_decoding.png)

- **10 kişinin hepsi şansın üstünde** (%59–72). Ortalama genlikte ise bir kişi (4) ters yönde.
- **İki ölçüm kişiden kişiye pek birlikte gitmiyor** (r = 0,33, beklenenin tersi yönde).
  - **Katılımcı 4:** PO8'de fark ters (+1,6 µV), doğruluk %71. Bilgi başka kanallarda ya da başka zamanda olabilir. Decoding PO8'e bağlı değil.
  - **Katılımcı 1:** PO8 farkı en büyük (−5 µV), doğruluk en düşük (%59). En çok deneme kaybeden kişi (%13) ve Oz'u yok. Az deneme sınıflandırıcıyı zorluyor.
- **Sınırı:** Decoding "ayırt edilebiliyor" der; hangi kanalın, hangi yönde, zamandan mı büyüklükten mi farklı olduğunu söylemez. İki ölçüm birlikte raporlanır.

## 5. Unicorn'un 8 kanalıyla decoding

Kanallar: Fz, C3, Cz, C4, Pz, PO7, Oz, PO8.

![](gorseller/31_unicorn_8kanal.png)

- 110–150 ms: **8 kanal %64,1** (t(9) = 7,71, p < 0,0001), bütün kanallar %65,5. Neredeyse kayıp yok.
- Sebep: PO7, PO8 ve Oz arkada, N170'in olduğu yerde. Öndeki ve ortadaki kanallar pek bilgi eklemiyor.
- **Dikkat:**
  - Bu veri jelli laboratuvar elektrotlarıyla kaydedildi; Unicorn daha gürültülü olabilir.
  - Tek denemede %64 bir BCI için az (100 kararın 36'sı yanlış). Birkaç denemenin ortalaması gerekir.

## 6. Zamansal genelleme (Luck 12.9)

![](gorseller/zamansal_genelleme_yorum.png)

**Okuma:** Satır "kuralı hangi anda öğrendim", sütun "hangi anda denedim". Kırmızı işe yarıyor, beyaz şans, mavi ters cevap.

1. **İnce köşegen (80–250 ms):** En güçlü bilgi N170 zamanında, ama 120 ms'de öğrenilen kural 200 ms'de işe yaramıyor. Temsil her an değişiyor.
2. **Mavi lekeler (şansın altında):** 200 ms'de öğrenilen kural 120 ms'de ters cevap veriyor. Erken dönemde ve N170'te yüz–araba farkı zıt işaretli.
3. **300–450 ms:** Köşegen biraz kalınlaşıyor; örüntü daha kalıcı.
4. **Uyarandan önce eğitilen satırlar:** Öğrenilecek bir şey yok, renkler gürültü.

## 7. Dengesizlik tuzağı (Luck 12.11–12.13)

Etiketler bilerek karıştırıldı (gerçekte hiç bilgi yok), sınıflar dengesiz yapıldı (bir sınıfta bütün denemeler, öbüründe 15).

![](gorseller/32_dengesiz_rastgele_etiket.png)

| Ölçü | Ortalama | Neden |
|---|---|---|
| Doğruluk | %63, uyarandan önce bile | Sınıflandırıcı kalabalık sınıfı tahmin ederek puan topluyor |
| AUC | 0,50 | Her seferinde iki sınıftan birer deneme karşılaştırılıyor; sınıf büyüklüğü önemsiz |

- **Dengesiz sınıflarda şans %50 değil.** Hep kalabalık sınıfı söylemek ≈ %79 verirdi.
- **Çözüm:** Deneme sayılarını eşitle (1. bölüm) ya da AUC kullan.
- **Uyarandan önceki dönem kontrol aracıdır:** Orada doğruluk şansın üstündeyse bir hata var.

## 8. Sahte-denemeler (Luck 12.3)

**Yöntem:** Her sınıfın ≈ 50 denemesi rastgele 3 gruba ayrılıyor, her grubun ortalaması alınıyor. Her sınıftan 3 temiz "deneme" kalıyor. Sınıflandırıcı 2 + 2 ile eğitiliyor, 1 + 1 ile test ediliyor. Gruplar karıştırılıp 20 kez tekrarlanıyor.

![](gorseller/33_sahte_deneme.png)

- **Tepe daha yüksek:** ≈ %90, tek denemede %68. 17 denemenin ortalaması gürültüyü azaltıyor.
- **Dalgalanma çok daha büyük:** Uyarandan önce %27–89. Her testte sadece 2 sahte-deneme var (tek test %0, %50 ya da %100 verir), eğitimde 4 örnek. Luck 100+ tekrar kullanıyor.
- **Bilim için sahte-deneme, BCI için tek deneme.** BCI tek denemede karar verir; sahte-deneme başarıyı olduğundan yüksek gösterir.

## 9. Öğrendiklerim

- **Decoding, tek denemeden sınıf tahmini:** Bütün kanalların örüntüsünü kullanır; N170'te etki büyüklüğü (dz) ortalama genliğinkinin ≈ 2,5 katı.
- **Sızıntı yok:** Ölçekleme ve her ön işleme adımı çapraz doğrulamanın içinde.
- **Deneme sayılarını eşitle;** dengesizse doğruluk yalan söyler. AUC sınıf büyüklüğünden etkilenmez.
- **Uyarandan önceki dönem kontrol:** Orada şans düzeyi beklenir.
- **Başlangıç zamanı** gürültüye, kişi sayısına ve filtreye bağlı; "en geç" diye raporlanır.
- **Unicorn'un 8 kanalı** bu ayrım için yeterli bilgi taşıyor; ama tek denemede %64 bir BCI için az.

## Sıradaki

EEG Kitabım **Bölüm 6**: Luck Bölüm 11 (istatistik), Ek 2 ve Ek 3.

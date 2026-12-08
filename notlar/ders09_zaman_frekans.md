# Ders 9: Zaman-frekans: hangi ritim ne zaman değişiyor?

**Veri:** ERP CORE N170, 10 katılımcı. Ders 7'nin ön işlemesi (ICA, 26 ms düzeltme), uzun epoklarla.
**Okuma:** `Zaman_Frekans_Analizi.pdf` (Cohen, *Analyzing Neural Time Series Data*; MNE zaman-frekans eğitimleri)
**Not defteri:** `notebooks/09_zaman_frekans.ipynb`

## 1. Temel fikir

![](gorseller/tf1_erp_gormez.png)

- **ERP** voltajın zamanla değişimini gösterir. **Zaman-frekans** hangi ritmin ne zaman güçlenip zayıfladığını gösterir.
- **Faz kilitli (evoked):** Her denemede aynı anda, aynı yönde (N170). Ortalamada kalır; ERP görür.
- **Faz kilitli olmayan (induced):** Ritim her denemede güçleniyor ama tepeler başka yerde. Ortalamada birbirini götürür; ERP göremez.
- **Çözüm:** Önce her denemenin gücü, sonra ortalama. Güç hep pozitif, birbirini götürmez.

## 2. Yöntem

| Adım | Seçim | Neden |
|---|---|---|
| Epok | −0,8 ile 1,2 s | Yavaş frekansların dalgacığı uzun; kenarlar için yer. Denemeler arası ≈ 1,5 s, daha uzun olamaz |
| Kötü kanal | İnterpole edildi | Herkesin kanalları aynı olsun, grup ortalaması alınabilsin |
| Örnekleme | 250 Hz | 30 Hz'e kadar bakılıyor |
| Frekanslar | 4–30 Hz, 1 Hz adım | Veri 30 Hz'te filtrelendi; gama yok |
| Dalgacık | Morlet, döngü = frekans / 2 | Düşük frekansta zaman, yüksek frekansta frekans keskin |
| Kenarlar | −0,4 ile 0,8 s tutuldu | Dalgacığın taştığı kısım atıldı |
| Taban | −400 ile −150 ms | Uyarana ve epok kenarına uzak |
| Ölçü | dB = 10 × log10(güç / taban) | Her frekans kendi tabanına göre; +3 dB ≈ 2 kat |

![](gorseller/tf2_morlet.png)

**Deneme kaybı:** Epok 1 s'den 2 s'ye uzadığı için C.R.A.P. (200 µV) daha çok artefakt yakaladı. Toplam ≈ %2 kayıp; en çok katılımcı 3 (yüz 75 → 68). %25'i aşan yok, 10 kişinin hepsi dahil.

## 3. Tek kişi: ham güç ve dB (katılımcı 1, PO8)

![](gorseller/tf_kisi1_yorum.png)

- **Ham güç:** En parlak frekans 10 Hz (alfa), resimden önce: kişi beklerken beynin "boşta bekleme" ritmi. Resim gelince ≈ 200 ms'den sonra sönüyor. Diğer frekanslar alfa yanında görünmüyor; bu yüzden dB'ye çevriliyor.
- **dB:**
  - Resimden önce her yer beyaz (0 dB).
  - 100 ms'den sonra 8–13 Hz'te güçlü mavi: **alfa azalması (ERD)**, görme korteksi çalışmaya başladı.
  - 100–300 ms'de 4–6 Hz'te kırmızı: yavaş güç artışı, büyük kısmı ERP'nin (P1/N170) kendisi.
  - 18–23 Hz'te hafif mavi: beta azalması.

## 4. ERP'yi çıkarmak: toplam ve faz kilitli olmayan güç

- Her denemeden o koşulun ERP'si (ortalama dalga) çıkarılıp güç yeniden hesaplanıyor. Deneme ya da zaman atılmıyor; sadece her denemede ortak olan dalga çıkıyor.
- **Alfa değişmez:** Alfa faz kilitli olmadığı için ERP'nin içinde neredeyse yok.
- **Yavaş frekanslardaki erken kırmızı leke küçülür:** O kısım ERP'ydi.

## 5. Kafa haritaları (iki koşulun ortalaması, toplam güç)

![](gorseller/34_tf_kafa_haritalari.png)

- **Teta 4–7 Hz, 100–300 ms:**
  - En güçlü artış arkada, iki yanda (PO7/P7, PO8/P8): P1 ve N170'in kendisi.
  - Önde ortada (Fz–Cz) da artış var: muhtemelen N170'in tepedeki pozitif eşi (VPP). Güç işarete bakmadığı için ikisi de kırmızı.
  - Sağ ve sol neredeyse simetrik.
- **Alfa 8–12 Hz, 300–600 ms:**
  - Her yerde azalma. En güçlü yer sağ arka (PO8/O2): görme korteksi.
  - Sol ortada (C3) da güçlü azalma: muhtemelen tuşa basma için el hareketi hazırlığı, yani **mu** azalması. Motor imgeleme BCI'ının kullandığı değişimin gerçek veride bir örneği.

## 6. Yüz ile araba (önceden seçilen ölçüm, PO7/PO8 kümesi)

| Ölçüm | Yüz (dB) | Araba (dB) | Fark | t(9) | p |
|---|---|---|---|---|---|
| Teta 4–7 Hz, 100–300 ms, toplam | 3,18 | 2,81 | 0,37 | 1,25 | 0,24 |
| Alfa 8–12 Hz, 300–600 ms, toplam | −2,77 | −3,33 | 0,55 | 1,39 | 0,20 |
| Alfa 8–12 Hz, 300–600 ms, faz kilitli olmayan | −3,06 | −3,59 | 0,53 | 1,38 | 0,20 |

- **Teta'da yüz–araba farkı yok.** Ders 7'de N170 çok anlamlıydı (p = 0,0012), ama bu şaşırtıcı değil. Güç işarete bakmaz ve 100–300 ms'deki bütün ERP enerjisini (P1, N170, P2) toplar. İki koşulda da güçlü bir ERP var; N170'teki fark bu toplamın içinde küçük kalıyor. **N170 farkı için doğru araç ortalama genlik ya da decoding.**
- **Alfa iki koşulda da ≈ −3 dB** (güç yaklaşık yarıya iniyor). Yüz–araba farkı yok.
- **Toplam ve faz kilitli olmayan alfa aynı:** Alfa azalması ERP'den değil, gerçek bir ritim değişiminden geliyor.

## 7. Döngü sayısı (katılımcı 1, PO8)

![](gorseller/35_tf_dongu_sayisi.png)

![](gorseller/tf_uc_ayar.png)

Üç harita aynı veri; sadece dalgacığın uzunluğu farklı.

| Ayar | 25 Hz dalgacığı | Haritada |
|---|---|---|
| 3 döngü | ≈ 80 ms | Yüksek frekanslarda dikey çizgiler (zaman keskin, frekans bulanık); alfa 6–17 Hz'e yayılmış |
| frekans / 2 | ≈ 320 ms | Yatay, yumuşak bantlar; alfa 7–13 Hz'te net, beta ayrı bir şerit |
| 5 döngü | ≈ 130 ms | Ara durum; düşük frekanstaki ERP lekesi zamanda biraz daha yayılmış |

- Düşük frekanslarda üçü benzer, çünkü orada döngü sayıları birbirine yakın.
- **Bu veri için en dengeli seçim: frekans / 2.**
- Daha fazla döngü (örneğin 7) bu epoklarda "wavelet longer than the signal" hatası verir: 4 Hz'te dalgacık epoktan uzun olur.

## 8. Öğrendiklerim

- **Zaman-frekans, ERP'nin göremediğini gösterir:** Alfa azalması N170 verisinde ERP'de hiç görünmüyordu.
- **Güç işarete bakmaz:** N170 gibi bir genlik farkını ölçmek için uygun değil. Her yöntem farklı bir soruya cevap verir: ortalama genlik (bileşen farkı), decoding (ayırt edilebilirlik), zaman-frekans (ritim değişimi).
- **Kırmızı leke ritim olmayabilir:** Yavaş frekanslardaki erken artışın büyük kısmı ERP; ERP'yi çıkarıp kontrol et.
- **Epok uzunluğu ve filtre deneyden önce düşünülür:** Kısa denemeler arası süre yavaş frekansları, 30 Hz filtre gamayı sınırladı.
- **BCI bağlantısı:** C3'teki mu azalması, motor imgeleme BCI'ının kullandığı sinyal. Unicorn'da C3 ve C4 var.

## Sıradaki

EEG Kitabım **Bölüm 6**: Luck Bölüm 11 (betik yazma), Ek 2 (sorun giderme) ve Ek 3 (örnek ön işleme boru hattı). Ders 10: bütün adımları tek bir tekrar çalıştırılabilir pipeline'da birleştirmek ve yapay zeka yüzü deneyi için ayarları yazmak.

# Ders 2: İlk ortalama ERP'm

**Veri:** ERP CORE N170, katılımcı 1
**Okuma:** Luck, Bölüm 2 (2.3, 2.5–2.7, 2.9)
**Not defteri:** `notebooks/02_ilk_erp.ipynb`

## 1. Hazırlık adımları

| Adım | Ne yaptım | Neden |
|---|---|---|
| Kanal türü | HEOG_left, HEOG_right, VEOG_lower → `eog` | Göz kanalları referans ve analiz hesabına girmesin. Sonuç: 30 EEG + 3 EOG. |
| Kötü kanal | `bads = ["Oz"]` | Ders 1'de Oz'da büyük kaymalar ve basamaklar görmüştüm. |
| Referans | Ortalama referans | BioSemi referanssız kaydeder; N170 çalışmalarında gelenek bu. Oz'u kötü işaretlemeseydim, onun büyük sıçramaları ortalamaya girip **her kanala** eklenirdi. |
| Filtre | 0,1–30 Hz, **sürekli veriye** | Yavaş kaymaları ve kas gürültüsünü azaltır. F8'deki tüylülük azaldı ama tamamen gitmedi, çünkü kas gürültüsü ~20 Hz'den başlıyor; 20–30 Hz arası kalıyor. |

## 2. Olaylar ve kategoriler

- **Toplam olay ≈ 640:** 320 resim + her resimden sonra bir yanıt kodu (201 doğru, 202 yanlış).
- **Kategoriler:** yüz 1–40, araba 41–80, karışık yüz 101–140, karışık araba 141–180. Yanıt kodlarını attım.
- **Her kategoride 80 deneme:** 40 farklı resim × 2 gösterim. `np.bincount` → `[0 80 80 80 80]`. Baştaki 0, attığım yanıt kodlarının kategorisi.
- ⚠️ **Basitleştirme:** Luck sadece doğru yanıtlı denemeleri alıyor; ben şimdilik hepsini aldım. Bu katılımcı ~76 hata yapmış. Ders 3'te düzelteceğim.

## 3. Epoklama ve taban çizgisi

Her resmin 200 ms öncesinden 800 ms sonrasına kadar bir parça (**epok**) kestim. Sonra her epoktan, resimden önceki 200 ms'nin ortalamasını çıkardım (**taban çizgisi düzeltmesi**). Böylece yavaş kayma yüzünden farklı yüksekliklerde duran epoklar aynı sıfır noktasından başlıyor.

![](gorseller/05_epoklama_nasil.png)

### Göz kırpmalı epokları atma
`reject=dict(eog=250e-6)`: göz kanalında tepeden tepeye fark 250 µV'u geçen epok atılır.

- **Tahminim:** 2. **Sonuç:** 6 atıldı, 314 kaldı (%2 kayıp).
- **Dağılım:** yüz 78, araba 78, karışık yüz 78, karışık araba 80. Dengeli.
- **90 kırpmaya rağmen neden bu kadar az?** Kırpmaların çoğu resme bakarken değil, tuşa bastıktan sonra iki resim arasında oluyor. Ayrıca 250 µV eşiği sadece büyük kırpmaları yakalıyor.
- **Neden göz kanalına bakarak?** Göz kanalı bir dedektör gibi çalışır: kırpma orada en büyük, beyin sinyali neredeyse yok. Kafa kanallarında büyük bir sapmanın kırpma mı, kas mı, gerçek beyin tepkisi mi olduğunu ayırmak zor.
- **Atılan epoklar koşullar arasında neden dengeli olmalı?**
  1. Az epoklu koşulun ortalaması daha gürültülü olur; fark gerçek değil gürültü kaynaklı olabilir.
  2. Bir koşulda daha çok kırpılıyorsa (örneğin zor denemelerde), kalan epoklar sistematik olarak farklılaşır ve kategoriyle birlikte zorluğu da karşılaştırmış olurum. Ders 1'deki ilk kırpmam da yanlış yanıtın hemen ardından gelmişti (Luck Bölüm 8, karıştırıcı).

## 4. İlk ERP'm: PO8, yüz ve araba

![](gorseller/06_ilk_erp_PO8.png)

- **P1 var:** ~110–130 ms'de pozitif tepe (yüz ~7 µV, araba ~6,7 µV).
- **Yüz daha negatif mi? Net değil.** ~140–160 ms'de yüz biraz daha aşağıda, ~170–200 ms'de ise araba daha aşağıda. Hiçbir dalga 0'ın altına inmiyor; kitaptaki gibi net bir negatif çukur yok.
- **Tahminim "araba" idi, sonra "yüz daha negatif" dedim.** Grafikte ikisi de net değildi. **Beklenti yanlılığı:** Soru bir şeyi sorunca göz onu arıyor. Bu yüzden analiz göz kararıyla değil, önceden belirlenmiş bir pencerede sayıyla yapılır.
- **Tırtıklı:** Resimden önceki kısımda bile ±5 µV dalgalanma var; bu tamamen gürültü. Sebepleri: 80 deneme az ve bu kişide güçlü alfa var.
- **Geç pozitif dalga:** 300–450 ms'de ~10 µV. N170 değil, daha geç bir bileşen.

## 5. Fark dalgası: yüz − araba

![](gorseller/07_fark_dalgasi.png)

- **PO8, 110–150 ms ortalama fark: −0,54 µV.** Tahminim (negatif) tuttu.
- Ama resimden önceki gürültü −8 ile +7 µV arası; fark bunun yanında çok küçük. **Tek kişide güvenilir değil.**
- **N_ave = 39:** İki gürültülü dalgayı çıkarınca gürültüler toplanır. 78'lik iki ortalamanın farkı, "39 denemelik" bir ortalama kadar gürültülü olur.
- **Küçük fark ≠ N170 yok.** Tek kişi, yüksek gürültü, hatalı denemeler de içeride. ERP CORE'da 40 kişinin ortalamasında N170 net. Etki yok değil, ölçüm yeterince hassas değil. (TÜBİTAK projesindeki "güven aralığı 1'i içeriyorsa etki yok değil, örneklem sınırlı" fikriyle aynı mantık.)

## 6. Kelebek grafiği ve kafa haritası

![](gorseller/08_kafa_haritasi.png)

- **100 ms:** Sağ arkada (PO8/P8) kırmızı → **P1**.
- **170 ms:** Arka yanlar açık kırmızı/beyaz. PO7/PO8'de **negatiflik yok**. Önceki adımlarla tutarlı.
- **400 ms:** Arka-üst bölgede iki yanda büyük pozitiflik.

### İki farklı renk sistemi (karıştırdığım yer!)
- **Kafa haritası:** renk = **voltaj**. Kırmızı pozitif, mavi negatif. Renk çubuğuna bak.
- **Alttaki çizgiler:** renk = **elektrotun yeri**. Yeşil önde, mor/kırmızı arkada. Pozitif mi negatif mi olduğunu 0 çizgisinin üstünde mi altında mı olduğundan anlarım.
- **Ders:** Yorumlamadan önce "bu renk neyi gösteriyor?" diye sor.

### Ortalama referans tuzağı
Ortalama referansta her an tüm elektrotların ortalaması sıfır. Arkada büyük bir pozitiflik varsa, ön taraf **otomatik olarak** negatif görünür. 400 ms'deki öndeki koyu mavi, ayrı bir beyin tepkisi değil, arkadaki kırmızının ayna görüntüsü olabilir.

## 7. Karşılaştığım hatalar

- **Hata 4: `NameError: name 'raw' is not defined`.** Kernel yeniden başlamıştı ve değişkenler silinmişti. Çözüm: not defterini baştan çalıştır.
- **Hata 5: `electrodes have overlapping positions: FP1, FP2`.** Dosyada adlar **FP1/FP2**, MNE'nin standart haritasında **Fp1/Fp2**. `on_missing="ignore"` yazdığım için MNE sessizce geçti; iki elektrot kafanın merkezine yerleşti. Sorun 4. hücrede oluştu, ancak 9. hücrede ortaya çıktı.
  - Çözüm: `raw.set_montage("standard_1020", match_case=False, on_missing="warn")`, sonra Kernel → Restart and Run All.
  - **Ders:** Hataları susturan ayarlar sorunları ileriye taşır. `ignore` yerine `warn` kullan.

## 8. Öğrendiklerim

- ERP'ye giden yol: **olay bul → kategoriye ayır → epokla → taban çizgisi → artefakt reddi → ortala.**
- Tek kişide ERP gürültülü. Gürültünün büyüklüğünü görmek için **resimden önceki kısma** bak; aradığın fark bundan küçükse tek başına güvenme.
- Fark dalgaları, tek tek dalgalardan daha gürültülüdür.
- Tahmin et, sonra bak; gördüğünü tahminine uydurmamaya dikkat et.

## Sıradaki
Ders 3: Sadece doğru yanıtlı denemeler + birkaç katılımcının ortalaması (grand average). N170 kişiler ortalamasında netleşiyor mu?

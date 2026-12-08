# Ders 6: ICA ile göz kırpmasını çıkarmak

**Veri:** ERP CORE N170, katılımcı 1 (doğru yanıtlı denemeler: yüz 61, araba 53)
**Okuma:** Luck, Bölüm 9 (ICA ile artefakt düzeltme). Özet: `Luck_Bolum9_ICA.pdf`
**Not defteri:** `notebooks/06_ica.ipynb`

## 1. ICA'nın mantığı (Luck 9.3)

- **Kokteyl partisi:** Her elektrot birçok kaynağın (beyin, göz, kas) bir karışımını kaydeder. ICA bu karışımdan birbirinden en bağımsız sinyalleri (bileşenleri) ayırır.
- **Saf istatistik:** ICA beyni, gözü, elektrot yerlerini bilmez. Hangi bileşenin göz olduğuna ben karar veririm.
- **Düzeltme:** Göz bileşeni her zaman noktasında sıfırlanır, veri geri kurulur. Denemeler atılmaz.

## 2. Kopya veride eğit, asıl veriye uygula (Luck 9.4–9.6)

- ICA, **1–30 Hz filtrelenmiş ve 100 Hz'e indirilmiş bir kopyada** eğitildi; öğrenilen ağırlıklar 0,1–30 Hz'lik asıl veriye uygulandı.
- **Neden 1 Hz?** Yavaş kaymalar ICA'nın bileşenleri ayırmasını zorlaştırır. Asıl analizde 0,1 Hz kullanılır, çünkü 1 Hz filtre ERP'nin şeklini bozar (yavaş dalgaları küçültür, sahte tepe ekler).
- Algoritma: Infomax (extended). Oz (kötü kanal) ve göz kanalları ICA'ya katılmadı. Ortalama referans rank'i bir düşürdüğü için 28 bileşen.

## 3. Bileşenleri tanımak (Luck 9.3)

![](gorseller/ica_bilesen_rehberi.png)

| Bileşen | Kafa haritası | Zaman seyri | Spektrum |
|---|---|---|---|
| Göz kırpması | Önde, iki yan aynı renk | Seyrek, büyük tümsekler | Gücün çoğu düşük frekansta |
| Yatay göz hareketi | Önde, bir yan kırmızı öbür yan mavi | Basamaklar | Düşük frekans |
| Kas | Şakakta küçük, keskin bir nokta | Tüylü, sık titreşim | 20 Hz'in üstünde yükselen |
| Beyin (alfa gibi) | Arkada, geniş ve yumuşak | Sürekli salınım | 10 Hz'te tepe |

- **Renkler keyfi:** ICA'da işaret rastgeledir; göz kırpması tamamen mavi de çıkabilir. Önemli olan iki yanın aynı mı zıt mı olduğu.
- **Ayna görüntüsü:** Ortalama referansta önde güçlü bir bileşenin arkası hafif ters renkte görünür; bu göz kırpmasını dışlamaz.
- **Sıralama:** MNE bileşenleri açıkladıkları değişkenliğe göre sıralar; göz kırpması genelde ilk sıralarda çıkar. 20'den sonrakiler verinin çok küçük bir kısmını açıklar.

![](gorseller/20_ica_bilesenler_000_014.png)

**Bu katılımcının bileşenleri:**

| Grup | Bileşenler |
|---|---|
| Göz kırpması | 000 |
| Yatay göz hareketi | 003 |
| Kas | 001, 016, 019, 021, 022 (belki 017) |
| Beyin | 002 (alfa), 004, 005, 006, 015, 018, 023 |
| Gürültü / karışık | 020, 024–027 |

- **015 ve 018:** Sol ve sağ oksipitotemporal bölgede. N170'in bulunduğu yer; dokunulmaz.
- **002:** Haritası önde kırmızı, arkada çok koyu maviydi; göz kırpması gibi görünüyordu. Zaman seyrinde düzenli 10 Hz salınım (alfa) çıktı. **Harita tek başına yanıltabilir.**

## 4. Bilgisayarla kontrol: VEOG korelasyonu

![](gorseller/21_ica_veog_korelasyon.png)

- `find_bads_eog`, her bileşenin zaman seyrini VEOG kanalıyla karşılaştırır (korelasyon). Diğerlerinden çok farklı olanları seçer (ortalamadan 3 standart sapma uzak).
- **000:** r ≈ 0,93. Diğer bütün bileşenler 0,1'in altında. 002 ≈ 0,03, yani göz kırpmasıyla ilgisi yok.
- HEOG ile en çok benzeşen: 003, sonra 000.
- **Harita "nerede", zaman seyri "ne zaman" sorusuna cevap verir.** Bir bileşenin göz kırpması olması için kırpma anlarında hareket etmesi gerekir.

![](gorseller/22_ica000_ozellikler.png)

**ICA000'ın üç ipucu:**
- **Harita:** En önde, simetrik; arkası hafif mavi (ayna).
- **Segment görüntüsü / varyans:** Çoğu zaman sessiz, rastgele anlarda büyük patlamalar.
- **Spektrum:** Gücün çoğu 0–3 Hz'te, 10 Hz tepesi yok.

![](gorseller/23_ica_kaynaklar_60_70s.png)

- 60–70. saniyede ICA000'ın tümsekleri ile VEOG'un çukurları aynı anlarda (≈62, 62,9 ve 69,6. saniye).
- ICA001 tüylü (kas), ICA002 düzenli 10 Hz salınım (alfa). HEOG bu aralıkta neredeyse düz.
- 69,6. saniyedeki kırpma 201 (doğru cevap) kodundan hemen sonra: kişi resmi görüp cevap verdikten sonra kırpıyor.

## 5. Üç yöntemin karşılaştırması

PO8, 110–150 ms ortalama genlik (µV):

| Yöntem | Deneme (yüz / araba) | Yüz | Araba | Fark ± belirsizlik |
|---|---|---|---|---|
| Hiçbir şey | 61 / 53 | 5,12 | 4,85 | 0,27 ± 1,66 |
| Ders 5: at (VEOG ≥ 250 µV) | 53 / 45 | 5,51 | 5,09 | 0,41 ± 1,81 |
| ICA (000) + uyaran anı reddi | 56 / 48 | 4,63 | 4,62 | 0,01 ± 1,65 |
| ICA (000 + 003) + uyaran anı reddi | 56 / 48 | 4,60 | 4,71 | −0,11 ± 1,66 |

- **ICA, Ders 5'e göre 6 denemeyi kurtardı** (98 yerine 104). Sadece uyaran anında (±50 ms) kırpılan 10 deneme atıldı; kişi o resimleri görmedi.
- **Belirsizlik 1,81'den 1,65'e düştü:** Kırpma temizlendi ama deneme kaybedilmedi; "hiçbir şey yapma" ile neredeyse aynı (1,66).
- **Fark her yöntemde belirsizliğin çok altında:** Bu katılımcıda 110–150 ms'de güvenilir bir yüz–araba farkı yok.
- **PO8 neden az değişti?** PO8 gözden uzak ve kırpmalar N170 penceresinden sonra (≈250 ms ve sonrası) başlıyor.
- **Yatay bileşeni (003) de çıkarmak** sonucu değiştirmedi. Katılımcı ekranın ortasına baktığı için yatay göz hareketi azdı. Muhafazakâr kullanım: sadece 000 çıkarıldı.

## 6. Karıştırıcı kontrolü (Luck 9.9–9.11)

![](gorseller/24_fp2_ica_once_sonra.png)

- **ICA'dan önce:** FP2'de 500 ms'den sonra iki koşulda da +15 µV'luk tırmanış (cevaptan sonraki göz kırpması).
- **ICA'dan sonra:** Tırmanış tamamen kayboldu. Geriye 200 ms'den sonra −5 ile −10 µV arasında öndeki negatiflik kaldı: Ders 2'deki "öndeki mavi", Ders 4'te her referansta kalan gerçek beyin aktivitesi.

| Luck'ın sorusu | Cevap |
|---|---|
| 1. Göz kırpması karıştırıcı mıydı? | Hayır. Tırmanış iki koşulda aynı; Ders 5'teki atılma oranları da yakındı (%13, %15). |
| 2. Düzeltme kırpmayı giderdi mi? | Evet. 500 ms sonrası tırmanış kayboldu. |
| 3. Veri kalitesi arttı mı? | Evet. Belirsizlik Ders 5'e göre 1,81'den 1,65'e düştü. |

## 7. Öğrendiklerim
- **ICA atmanın alternatifi:** Kırpmayı sinyalden çıkarıp denemeyi tutar. Uyaran anındaki kırpmalar ve büyük gürültü yine atılır.
- **Kopyada eğit, asıl veriye uygula:** ICA için 1 Hz, ERP için 0,1 Hz.
- **Üç ipucu birlikte:** Harita, zaman seyri, spektrum. Harita tek başına yanıltabilir (002).
- **Muhafazakâr ol:** Sadece emin olduğun ve sonuca etkisi olan bileşeni çıkar. Beyin bileşenlerine (özellikle N170'i taşıyan 015, 018) dokunma.
- **Her zaman kontrol et:** Karıştırıcı var mıydı, giderildi mi, SME arttı mı?

## Sıradaki
EEG Kitabım **Bölüm 4**: Luck Bölüm 3 (ERP bileşenleri ve deney tasarımı) ve Bölüm 10 (genlik ve gecikme ölçümü).

# Ders 1: Ham veriyi tanımak

**Veri:** ERP CORE N170, katılımcı 1 (`1_N170.set` / `.fdt`), Kappenman ve ark. (2021)
**Okuma:** Luck, Ek 1 ve Bölüm 1
**Araçlar:** Docker + Jupyter Lab + MNE-Python 1.8.0

## 1. Ortam
- Docker ile Jupyter kuruldu. `data/` ve `notebooks/` klasörleri konteynere bağlı; konteynerin içinde veri yolu `/proje/data/...`.
- **Karşılaştığım hata 1:** `cannot import name 'sph_harm' from 'scipy.special'`. Sebep: MNE 1.8.0 sabitti ama scipy sabit değildi; en yeni scipy'de bu fonksiyon kaldırılmış. Çözüm: `scipy==1.14.1`.
- **Karşılaştığım hata 2:** `dockerfile parse error ... unknown instruction`. Sebep: `\` işaretinden sonra boşluk kalmış ve son satırda gereksiz `\` vardı.
- **Ders:** Bir paketi sabitlersen, kullandığı paketleri de sabitle.

## 2. Verinin özellikleri

| Özellik | Değer | Anlamı |
|---|---|---|
| Kanal | 33 | 30 kafa elektrodu + 3 göz kanalı (HEOG_left, HEOG_right, VEOG_lower). MNE hepsini "EEG" saydı; göz kanallarının türü sonra düzeltilecek. |
| Örnekleme hızı | 1024 Hz | 699.392 nokta ÷ 1024 = 683 sn. Unicorn 250 Hz; karşılaştırmak için örnekleme düşürülebilir (MNE önce koruma filtresi uygular). |
| Süre | 11:23 | Molalar dahil bütün deney |
| Filtre | 0–512 Hz | Hiç filtre yok. 512 = 1024/2 (Nyquist frekansı). |
| Referans | yok | BioSemi dosyaya referanssız kaydeder; referansı ben alacağım (Luck Bölüm 5). |

**N170 kanallarım:** PO7 (sol), PO8 (sağ)

## 3. Ham veride ne gördüm?

### Gözler kapalı ve alfa (≈77–87 sn, mola)
Fp1, Fp2 ve VEOG'da saniyelerce süren büyük bir sapma, arka kanallarda düzenli ~10 Hz dalgalar. Mola sırasında gözler kapalı; alfa, gözler kapanınca büyür (Ek 1).

![](gorseller/01_gozler_kapali_alfa.png)

### Görev sırasında alfa ve F8'de kas gürültüsü (130–140 sn)
- Dikey renkli çizgiler = uyaranlar, aralarında ~1.4 sn (300 ms uyaran + 1100–1300 ms boşluk).
- Görevde bile alfa var: katılımcı biraz uykulu ya da sıkılmış olabilir.
- **F8 sürekli tüylü:** kas gürültüsü (EMG). Kötü kanal adayı, ama N170 kanalı değil.

![](gorseller/02_gorev_sirasinda_alfa_F8.png)

### İlk göz kırpmam (≈144.4 sn)
- FP2'de yukarı tümsek, **VEOG_lower'da aynı anda aşağı çukur**. Bu ters yönlü ayna görüntüsü göz kırpmasının imzasıdır.
- Önde büyük, arkada yok.
- **Olay kodları:** 52 = araba, 202 = **yanlış yanıt**, 172 = karışık araba, 201 = doğru yanıt. Kırpma, yanlış yanıtın hemen ardından geliyor. Göz kırpması koşullar arasında farklı olabilir ve bu bir karıştırıcıdır (Luck Bölüm 8).

![](gorseller/03_ilk_goz_kirpmam.png)

### Otomatik bulucu ve moladaki yavaş kırpma
- `mne.preprocessing.find_eog_events(raw, ch_name="VEOG_lower")` → **90 kırpma**, yani dakikada ~8. Bu az (normalde 15–20); ekrana odaklanan kişiler az kırpar ya da bulucu küçükleri kaçırmış olabilir.
- **Hata 3:** `zero-size array`. İlk kırpma 0.73. sn'deydi, `start = 0.73 − 2` negatif çıktı. `print(ilk)` ile hipotezimi test ettim ve doğruladım.
- 10. kırpma (~77 sn) **0.7–0.8 sn** sürüyor, çünkü molada. Görevdeki kırpmalar kısa (~0.2–0.4 sn), molada ya da uykuluyken uzun. HEOG_left ve HEOG_right **aynı yönde**, yani dikey hareket (yana bakış olsaydı ters yönde olurdu).

![](gorseller/04_moladaki_yavas_kirpma.png)

### Beyin olmayan diğer sinyaller
- **Oz (düzeltme!):** İlk bakışta sıçramaları Pz ve O1'e ait sandık. Sadece F8, Fz, Pz, O1 ve Oz kanallarını büyütüp bakınca (75–81 sn) asıl sorunun **Oz** olduğu anlaşıldı. Oz'un çizgisi kendi satırında görünmüyor; çok büyük kaymalar ve basamaklar yüzünden ekranın dışına taşıp Pz ile O1'in satırlarını kesiyor (~78.2 sn'deki dik çizgi ve ~80.5 sn'deki eğri). Pz aslında temiz. Zayıf elektrot teması büyük ihtimalle Oz'de. Bölüm 7'de kötü kanal kararı için not.
- **O1:** Yakından bakınca yüksek frekanslı gürültüsü fazla.
- **F8:** Fz'ye göre çok daha sık ve sivri; kas gürültüsü doğrulandı. Göz kırpması sırasında (~77 sn) F8'de gürültü patlaması da var: göz çevresindeki kaslar kırpma anında kasılıyor.
- **Ders:** Çok kanallı görünümde bir kanalın çizgisi başka satırlara taşabilir. Emin olmak için az sayıda kanalı büyütüp bak.

Karşılaştırma için yapay rehber:

![](gorseller/00_rehber_yapay.png)

## 4. Öğrendiklerim
- Kafa derisinden yakaladığımız şey **postsinaptik potansiyeller**. Binlerce piramidal nöronda eşzamanlı ve uzun sürdükleri için toplanırlar; aksiyon potansiyelleri kısa ve eşzamansız olduğu için birbirini götürür.
- **Zaman kilitleme:** Denemeler uyaran anına göre hizalanır. ERP her denemede aynı yere düşer ve korunur; gürültü rastgele olduğu için ortalamada kaybolur.
- **Gürültü √N ile azalır:** 4 kat deneme → yarı gürültü. Deneme sayısı: literatürden aralık al → pilotta SME eğrisinin düzleştiği yeri bul → atılacaklar için %25 fazlası ekle → süreyi kontrol et.
- **Hata ayıklama:** Önce gözle, sonra hipotez kur, sonra test et (Luck Ek 2).
- MNE'de kanal adına tıklamak kanalı "kötü" olarak işaretler (`raw.info['bads']`), dikkat.

## Sıradaki
Ders 2: Luck Bölüm 2 → olayları bul, epokla, ilk ortalama ERP.

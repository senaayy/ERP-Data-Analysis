# N170 projem: yüzler beyinde nasıl işleniyor?

ERP CORE N170 verisinin (10 katılımcı) MNE-Python ile baştan sona analizi. Steven J. Luck'ın *Applied Event-Related Potential Data Analysis* (2. baskı, 2026) kitabı eşliğinde, Kasım–Aralık 2026.

*An end-to-end MNE-Python analysis of the ERP CORE N170 dataset (10 participants): preprocessing, ICA, ERP measurement and statistics, decoding and time-frequency analysis, following Luck's* Applied ERP Data Analysis *(2nd ed.). Notes are in Turkish.*

## Sonuçlar (10 kişi)

| Analiz | Sonuç |
|---|---|
| N170, PO8, 110–150 ms ortalama genlik | Yüz − araba = −2,91 µV, t(9) = −4,83, p = 0,0009, dz = 1,53 |
| Decoding (bütün kanallar, doğrusal SVM) | Tepe doğruluk ≈ %68, ≈ 125 ms; 110–150 ms'de etki büyüklüğü ortalama genliğinkinin ≈ 2,5 katı (aynı 10 kişi: \|dz\| 3,25'e karşı 1,33) |
| Decoding, sadece Unicorn'un 8 kanalı | 110–150 ms'de %64 |
| Zaman-frekans | Resimden sonra arkada alfa azalması (≈ −3 dB); yüz ve arabada benzer |

Yüzün N170'i daha erken: tepe gecikmesi farkı 18,1 ms (10 kişi, p = 0,0012), %50 kesirli alan farkı 11,9 ms (6 kişi). Tepe genliğinde anlamlı fark yok (p = 0,20); bu yüzden pencerede ölçülen genlik farkının bir kısmı bu zamanlama farkından kaynaklanıyor olabilir.

## Not defterleri (`notebooks/`)

| | Konu |
|---|---|
| 01 | Ham veri, olay kodları |
| 02 | İlk ERP: ortalama, taban çizgisi |
| 03 | Doğru yanıtlı denemeler |
| 04 | Filtre ve referans |
| 05 | Kötü kanallar ve artefakt reddi |
| 06 | ICA ile göz kırpması düzeltme |
| 07 | 10 kişi: büyük ortalama, puanlama, t-testi |
| 08 | Decoding (zamana göre, zamansal genelleme, dengesiz sınıflar) |
| 09 | Zaman-frekans (Morlet, dB, faz kilitli olmayan güç) |
| 10 | Tek pipeline: bütün adımlar, ayarlar en üstte |

Her dersin notu ve Luck bölümlerinin Türkçe özetleri `notlar/` klasöründe.

## Çalıştırmak

```
docker compose up --build
```
Sonra tarayıcıda: http://localhost:8888 · Durdurmak: `Ctrl+C`, ardından `docker compose down`.

## Veri

ERP CORE N170: Kappenman, E. S., Farrens, J. L., Zhang, W., Stewart, A. X. ve Luck, S. J. (2021). ERP CORE: An open resource for human event-related potential research. *NeuroImage, 225*, 117465. Veri OSF'te: https://osf.io/thsqg

`data/` klasörü bu depoya **girmez**; veriyi OSF'ten indirip `data/` içine koy.

## Kaynaklar ve lisans

- Luck, S. J. (2026). *Applied Event-Related Potential Data Analysis* (2. baskı). LibreTexts. https://doi.org/10.18115/D56G81
- `notlar/` içindeki Luck özetleri bu kitaptan uyarlanmış Türkçe özetlerdir (CC BY-NC 4.0); ticari olmayan kullanım içindir.
- MNE-Python: https://mne.tools



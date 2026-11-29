# VisionDx — Sunum konuşma metni ve tablo/grafik açıklamaları

Sunum öncesi çalışma notudur. Kaynak: `outputs/sunum/VisionDx_sunum.pptx` (14 slayt). Sayılar slayt ve `docs/DENEY_KAYDI.md` ile aynıdır; burada yeni sayı üretilmemiştir.
Her slaytta üç bölüm var: **Söyleyeceğin** (sesli okunabilir metin), **Tabloyu/grafiği oku** (slaytta ne görüldüğü) ve **Olası soru**.

Genel kural: Her sonucu söylerken hangi kümeden geldiğini de söyle. **Doğrulama ≠ test ≠ IDRiD.**

---

## Slayt 1 — Açılış (açılışı yapan kişi)

**Söyleyeceğin:** "Merhaba, biz 58. proje ekibiyiz: Rümeysa Akbulut, Büşra Yaşar ve ben. Projemiz VisionDx: retina görüntülerinden diyabetik retinopati derecesini sınıflandıran bir akademik prototip. Önce problemi ve veriyi, sonra modeli ve sonuçları anlatacağız. Sonunda canlı demo göstereceğiz ve sınırlılıkları açıkça söyleyeceğiz. Baştan belirteyim: bu bir akademik prototiptir, tıbbi teşhis yerine geçmez."

---

## Slayt 2 — Problem

**Söyleyeceğin:** "Diyabetik retinopati, diyabetin görme kaybına yol açabilen bir komplikasyonu. Göz dibi görüntüsünü uzmanın incelemesi zaman alıyor. Biz görüntüyü beş dereceden birine atayan, açıklanabilir bir derin öğrenme prototipi yaptık. Dereceler: 0 DR yok, 1 hafif, 2 orta, 3 ağır, 4 proliferatif DR. Bu beş derece Uluslararası Klinik DR Ölçeği'ne göre. Klinik kullanım, ensemble ve çoklu mimari taraması kapsam dışı."

**Slayttaki kutular:** 0'dan 4'e doğru hastalık ağırlaşır. Dereceler **sıralıdır**: 3'ü 2 sanmak, 0 sanmaktan hafif bir hatadır. Bu bilgi 8. slayttaki QWK'nın nedeni.

---

## Slayt 3 — Veri (Rümeysa)

**Söyleyeceğin:** "Veri seti APTOS 2019, Aravind Eye Hospital'dan, Kaggle yarışması. 3.662 etiketli görüntü var. Bölmeden önce tekrar eden görüntüleri aradık: 139 tekrar grubu bulundu, 185 görüntü elendi, 3.477 görüntü kaldı. 37 grupta aynı görüntüye çelişkili etiket verilmişti. Sağdaki grafikte sınıf dengesizliği görülüyor: sınıf 0 verinin yaklaşık yarısı, sınıf 3 ise yalnız yüzde 5,3."

**Grafiği oku:** Çubuklar sınıf başına görüntü sayısı: 0 → 1805, 1 → 370, 2 → 999, 3 → 193, 4 → 295. Sınıf 0 çok yüksek, sınıf 3 en kısa. Yani model "çoğunluğa" kayabilir; bu yüzden ileride ağırlıklı kayıp kullanıyoruz.
**Dört büyük sayı:** 3.662 (başlangıç) − 185 (elenen) = 3.477 (kalan).

**Olası soru:** Tekrarlar neden önemli? → Aynı görüntü hem eğitimde hem testte olursa model ezberlediği için başarılı görünür. Buna veri sızıntısı denir.

---

## Slayt 4 — Bölme ve sızıntı önleme (Rümeysa)

**Söyleyeceğin:** "Veriyi yüzde 70, 15, 15 oranında eğitim, doğrulama ve test olarak böldük; her sınıfın oranı üç kümede korunuyor (tabakalı bölme), seed 42. Bölme dosyası bir kez yazıldı, sonra hiç değişmedi. Aynı etiketli tekrarlardan yalnız birini tuttuk, çelişkili grupların hepsini çıkardık. Model seçimini yalnız doğrulama kümesiyle yaptık. Test ve IDRiD'yi dondurulmuş modelle birer kez kullandık."

**Tabloyu oku:** Satırlar kümeler, sütunlar sınıf 0–4 ve toplam. Eğitim 2433, doğrulama 522, test 522 görüntü. Her sınıfın oranı kümeler arasında aynı: örneğin sınıf 3 eğitimde 118, doğrulamada 25, testte 25. Sınıf 3 ve 4'ün doğrulama/testte çok az görüntüsü var (25 ve 40), bu yüzden onlarla ilgili sonuçlar daha belirsiz.

**Not:** pHash eşiği 4 olunca zincirleme yanlış eşleşme oldu (tek grupta 248 görüntü), eşik 0 seçildi (D-18). Hasta kimliği olmadığı için hasta düzeyinde sızıntı tamamen dışlanamaz; bunu 13. slaytta da söylüyoruz.

---

## Slayt 5 — Ön işleme (Rümeysa)

**Söyleyeceğin:** "Ön işleme üç adım. Bir: görüntünün siyah kenarlarını kırpıp oranı bozmadan 512×512'ye getiriyoruz. İki: Ben Graham yöntemi. Görüntünün Gauss bulanıklığıyla bulunan arka planını çıkarıyoruz, böylece küçük ayrıntılar belirginleşiyor. Üç: eğitimde 384×384 boyutuna geçiyoruz, normalize ediyoruz ve veri artırma uyguluyoruz: çevirme, ±30 derece döndürme, parlaklık ve kontrast. **Veri artırma yalnız eğitimde var.** Doğrulama, test ve demo aynı deterministik zinciri kullanıyor. OpenCV kullanmadık, her şey Pillow ve NumPy."

**Slayt:** Üç numaralı kutu soldan sağa işlem sırasıdır.

---

## Slayt 6 — Model ve eğitim (Büşra)

**Söyleyeceğin:** "İki model kullandık. ResNet50 baseline: artık bağlantılı yaygın bir mimari, ImageNet ağırlıklarıyla başlıyor, son katman 5 çıkışlı. EfficientNet-B3 final model: derinliği, genişliği ve çözünürlüğü birlikte ölçekliyor ve daha az parametresi var. Transfer öğrenme kullandık, tüm ağı ince ayarladık, çünkü 2.433 görüntü sıfırdan eğitime az. AdamW, öğrenme oranı 1e-4, batch 16, en çok 15 epoch ve doğrulama QWK'ya göre erken durdurma. Eğitimi Kaggle'daki Tesla T4 GPU'da yaptık; her koşu commit ve ayarlarını kaydediyor."

**Önemli ayrıntı:** Ağırlıklı çapraz entropi: w_c = N / (5·n_c). Az örnekli sınıfa yüksek ağırlık verilir: sınıf 0 → 0,389 · 1 → 2,062 · 2 → 0,754 · 3 → 4,124 · 4 → 2,645. Yani sınıf 3'ü yanlış bilmek, sınıf 0'ı yanlış bilmekten yaklaşık 10 kat "pahalı".

**Olası soru:** Neden transfer learning? → Veri az; ImageNet'te öğrenilmiş kenar ve doku gibi özellikler yeniden kullanılır.

---

## Slayt 7 — Deneyler (Büşra/Meyrem)

**Söyleyeceğin:** "Deneyleri her adımda tek şeyi değiştirerek yaptık. E1 ResNet50 baseline. E2 EfficientNet-B3. E3 ağırlıklı kayıp ekledi. E4 Ben Graham ön işlemesini ekledi. Grafikte QWK ve macro F1 var. Seçim kuralımız şuydu: en yüksek doğrulama QWK; fark 0,01'den küçükse sınıf 3 ve 4 recall ortalaması. E4 seçildi: QWK 0,913 ve sınıf 3-4 recall 0,560; E1'de bu 0,385'ti. Bir de şunu söylemeliyim: aynı ayarla ikinci eğitimde QWK farkı 0,0056 çıktı, yani bu kadar küçük farklar anlamlı değil."

**Grafiği oku:** İki seri var, her biri 4 deney için.
- QWK: E1 0,903 · E2 0,896 · E3 0,898 · E4 0,913.
- Macro F1: E1 0,663 · E2 0,662 · E3 0,687 · E4 0,672.
E4'ün QWK'sı en yüksek. QWK farkları küçük (E1–E3 arası 0,01'in altında); asıl ayırıcı, ağır sınıfları yakalama (recall 3-4).

**Not:** Tüm değerler **doğrulama** kümesi (n=522), tek seed. E5 5-fold: 0,902 ± 0,017. Ek deney E7 (CLAHE): doğrulama QWK 0,896, E4'ten düşük, final model değişmedi (D-19).

---

## Slayt 8 — Neden doğruluk değil QWK? (Meyrem)

**Söyleyeceğin:** "Neden doğruluğa değil QWK'ya baktık? Veri dengesiz. Her görüntüye 0 diyen bir model yüzde 49,3 doğruluk alır; ama bu model hiçbir hastayı yakalamaz. Aynı modelin QWK'sı 0, macro F1'i 0,132. Ayrıca dereceler sıralı. QWK sıralı hatayı cezalandırır: bir basamaklık hata 1/16 ağırlık alır, dört basamaklık hata 1 ağırlık, yani 16 kat. QWK 1 tam uyum, 0 ise şans düzeyi demek. Yanında sınıf bazlı recall ve macro F1'i de izledik."

**Hızlı hatırlatma:**
- **Recall** (yakalama oranı): o sınıftaki gerçek görüntülerin yüzde kaçını doğru bildik.
- **Macro F1:** her sınıfın F1 değerinin ortalaması; küçük sınıfı da eşit sayar.
- **QWK:** hata ne kadar uzaksa ceza (uzaklığın karesi) o kadar büyük. 1 basamak: 1/16, 2 basamak: 4/16, 4 basamak: 16/16.

**Olası soru:** Neden accuracy değil? → Dengesiz veri + sıralı derece; 3 yerine 2 demek, 0 demekten hafif bir hata. Küçük örnek raporda §7.4 (6 görüntü, QWK 13/14 ≈ 0,929).

---

## Slayt 9 — Final model sonuçları (Meyrem)

**Söyleyeceğin:** "Final model E4. APTOS test kümesinde, tek seferlik kullanımda QWK 0,923 çıktı; doğrulamada 0,913'tü. Hedefimiz 0,85'ti, karşılandı. Ama dış testte, yani IDRiD'de QWK 0,703. Sınıf bazında bakınca sınıf 3 ve 4 hâlâ zayıf; bu sınıfların az örnekli olduğunu hatırlayın. Test kümesini neden bir kez kullandık? Çünkü sonuçlara bakıp modeli değiştirseydik test artık bağımsız olmazdı."

**Üç büyük sayı:** APTOS test 0,923 · APTOS doğrulama 0,913 · IDRiD dış test 0,703 (hepsi QWK).

**Tabloyu oku (satır satır):**

| Küme | n | QWK | Macro F1 | Doğruluk | Recall 0 / 1 / 2 / 3 / 4 |
|---|---|---|---|---|---|
| APTOS doğrulama | 522 | 0,913 | 0,672 | 0,818 | 0,974 / 0,686 / 0,681 / 0,520 / 0,600 |
| APTOS test | 522 | 0,923 | 0,702 | 0,835 | 0,985 / 0,863 / 0,659 / 0,560 / 0,575 |
| IDRiD dış test | 516 | 0,703 | 0,433 | 0,467 | 0,518 / 0,680 / 0,524 / 0,172 / 0,532 |

- Recall sütunları sınıf 0'dan 4'e gider. Sınıf 0 (sağlıklı) iyi yakalanıyor (0,97–0,99), ağır sınıflar daha zor.
- APTOS'ta sonuçlar tutarlı (doğrulama ve test yakın); IDRiD'de her sütun düşüyor.
- Sınıf 3'ün IDRiD'deki recall'ı 0,172: ağır hastaların ancak altıda biri yakalanmış.

**Not:** Test QWK doğrulamadan 0,010 yüksek. Aşırı uyum işareti yok ama tek koşu; şans olabilir.

---

## Slayt 10 — Dış test: IDRiD (Meyrem)

**Söyleyeceğin:** "Model farklı bir klinikten gelen görüntülerde zorlanıyor. IDRiD'de QWK 0,923'ten 0,703'e, doğruluk 0,835'ten 0,467'ye düştü. Görseldeki matriste şunu görüyoruz: sınıf 0'ın yüzde 42'si ve sınıf 2'nin yüzde 39'u sınıf 1 sanılmış; sınıf 3 recall'ı 0,172. Olası neden alan kayması: farklı klinik, farklı kamera. Ama düşüşün nedenini ayrıca incelemedik. Önemli nokta: sonucu gördükten sonra modeli, eşiği veya ön işlemeyi değiştirmedik."

**Matrisi (karışıklık matrisi) nasıl okunur:** Satır = gerçek sınıf, sütun = modelin tahmini. Köşegen (sol üstten sağ alta) doğru tahminlerdir; köşegenden uzak kutular hatadır. İdeal matriste köşegen koyu, dışı boştur. Burada 0. ve 2. satırın büyük kısmı 1. sütuna kaymış.

**Not:** IDRiD 516 görüntü, tek klinik (Nanded), CC BY 4.0. Sınıf 1 yalnız 25 görüntü, sınıf bazlı değerler belirsiz. İki veri seti de Hindistan kaynaklı: bu farklı **merkezde** başarıyı gösterir, farklı **popülasyonda** değil.

---

## Slayt 11 — Hata analizi ve Grad-CAM (Meyrem)

**Söyleyeceğin:** "Doğrulama kümesinde en sık hatalar komşu sınıflar arasında: 2'yi 1 sanma 21 kez, 2'yi 3 sanma 19, 1'i 2 sanma 12 kez. Ağır sınıflarda recall düşük: sınıf 3 için 0,52, sınıf 4 için 0,60. Bir de uyarı: yanlış tahminler çoğu kez yüksek güvenle yapıldı, yani modelin olasılığı doğruluğunun garantisi değil. Sağdaki ısı haritalarına Grad-CAM diyoruz. Üstte sınıf 2, altta sınıf 4 örneği; solda doğru, sağda yanlış tahmin. Isı haritası retinanın içinde kalıyor; bu modelin dikkat ettiği bölgeyi gösterir, **lezyon tespiti değildir.**"

**Görseli oku:** Kırmızı/sıcak renk = modelin kararında en çok ağırlık verdiği bölge. Aynı sınıfta doğru ve yanlış örneklerin ısısını karşılaştırabiliriz.
**Hata sayıları komşu sınıflar arası:** Model çoğunlukla "bir basamak" yanılıyor; bu QWK'nın yüksek çıkmasının nedenlerinden biri.

**Olası soru:** Grad-CAM lezyon mu gösteriyor? → Hayır. Modelin karar verirken ağırlık verdiği bölgeleri gösterir. Görüntü kullanımı: APTOS Kaggle kuralları, akademik gösterim; kaynak slaytta yazılı.

---

## Slayt 12 — Canlı demo (Meyrem)

**Söyleyeceğin:** "Şimdi demoyu gösteriyorum. Kullanıcı göz dibi görüntüsünü yüklüyor; uygulama tahmin edilen dereceyi, beş derecenin olasılıklarını ve Grad-CAM ısı haritasını veriyor. GPU'suz dizüstünde görüntü başına ortalama 0,58 saniye. İnternet gerekmez, yüklenen görüntü diske yazılmaz. Geçersiz ya da çok küçük dosyada hata mesajı veriyor."

**Demo adımları (~3 dk):** (`demo_baslat.bat`'a çift tıklayıp önceden aç, modelin yüklenmesini bekle.)
1. "Akademik prototiptir; tıbbi teşhis yerine geçmez" uyarısını göster.
2. `ornek_gorseller/derece_0_saglikli.jpg` yükle → doğru, derece 0.
3. `ornek_gorseller/derece_4_proliferatif.jpg` yükle → doğru ve emin (olasılık ≈ %100).
4. `outputs/demo_samples/d1a24527a15d.jpg` yükle → **gerçek 4, tahmin 1 (≈ %82)**: bilerek seçilmiş yanlış örnek. Modelin sınırı; dürüstlük göstergesi.
5. Geçersiz bir dosya (ör. `.txt`) yükle, hata mesajını göster.
6. Sağ alttaki "Süre: x sn" değerini göster.

Hoca kendi görüntüsünü isterse `ornek_gorseller/` klasöründeki 5 dosyadan (her derece için bir tane) birini yükle.

**Yedek:** Demo açılmazsa ekran kaydını oynat (kayıt henüz alınmadıysa önceden al).

---

## Slayt 13 — Sınırlılıklar ve etik (ekip)

**Söyleyeceğin:** "Sınırlılıklarımızı açıkça söylemek istiyoruz. İki veri seti de Hindistan kaynaklı, popülasyon çeşitliliği sınırlı. Hasta kimliği olmadığı için hasta düzeyinde sızıntıyı tamamen dışlayamıyoruz. Uzmanlar arasında etiket farkı var; çelişkili tekrarlar bunun işareti. E1–E4 tek seed ile yapıldı; sınıf 3 ve 4 testte yalnız 25 ve 40 görüntü, belirsizlik yüksek. Ve en önemlisi: model klinik olarak doğrulanmadı, tanı amacıyla kullanılamaz. Test sonuçlarını gördükten sonra modeli değiştirmedik."

---

## Slayt 14 — Sonuç ve gelecek çalışma (ekip)

**Söyleyeceğin:** "Özetle: APTOS testte 0,923 QWK ile hedefi aştık; IDRiD'de 0,703. Tekrar ve sızıntı kontrolü, tek seferlik test ve açıklanabilir demo ile dürüst bir değerlendirme yapmaya çalıştık. Gelecek çalışma: Messidor-2 ile dış test, sıralı çıkış ve eşik, daha yüksek çözünürlük, birden çok seed ve alan uyumu. Bir kez daha: akademik prototiptir, tıbbi teşhis yerine geçmez. Teşekkürler, sorularınızı alabiliriz."

**Not:** Messidor-2 ve regresyon çıkışı onaylandı ama yapılmadı. CLAHE (E7) yapıldı, E4'ten düşük çıktı. Raporda "gelecek çalışma" olarak açıkça yazılı.

---

## Son dakika kontrol listesi

- [ ] `demo_baslat.bat` açılıyor, tarayıcıda uygulama geliyor.
- [ ] `ornek_gorseller/` ve `outputs/demo_samples/` klasörleri o bilgisayarda var.
- [ ] Yedek ekran kaydı hazır.
- [ ] Her sayıyı söylerken kümeyi (doğrulama / test / IDRiD) söyle.
- [ ] "Tıbbi teşhis yerine geçmez" cümlesi baştan ve sondan söylendi.

## Kısa sözlük

| Terim | Kısaca |
|---|---|
| QWK | Sıralı derecelerde uyum ölçüsü: 1 tam uyum, 0 şans. Uzak hata daha çok cezalanır. |
| Recall | Bir sınıftaki gerçek görüntülerin ne kadarını yakaladık. |
| Macro F1 | Sınıfların F1 ortalaması; küçük sınıflar da eşit sayılır. |
| Doğrulama (val) | Model ve ayar seçerken kullanılan küme. |
| Test | Final modelle yalnız bir kez bakılan küme. |
| IDRiD | Farklı klinikten dış test seti. |
| Transfer öğrenme | Hazır (ImageNet) ağırlıklarla başlayıp bizim veriyle ince ayar. |
| Grad-CAM | Modelin dikkat ettiği bölgeyi gösteren ısı haritası; lezyon tespiti değildir. |
| Veri sızıntısı | Aynı/benzer görüntünün eğitim ve teste girmesi; sonucu şişirir. |

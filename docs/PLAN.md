# VisionDx — Proje Planı (tek doğruluk kaynağı)

> Bu dosya **ne yapılacağını, kimin yapacağını ve sırasını** tutar. Her iş başında okunur.
> Madde bitince `- [ ]` → `- [x]` yapılır. Plandan sapma gerekiyorsa önce buraya not düşülür.
> Her maddenin ayrıntısı (adımlar, test, kabul ölçütü) docs/planlar/H<n>.md'deki kartındadır. /durum, /ilerle ve /bitir kartı okur.
> Teknik ayrıntı: [TEKNIK_TASARIM.md](TEKNIK_TASARIM.md) · Kim ne yapar: [EKIP_REHBERI.md](EKIP_REHBERI.md)

**Sahipler:** `[R]` Rümeysa (veri) · `[B]` Büşra (model/eğitim) · `[M]` Meyrem (değerlendirme + demo) · `[E]` tüm ekip

**Süre:** 7 hafta (19 Ekim – 6 Aralık 2026). **Hedef: teknik iş 5. haftanın sonunda biter**; 6. hafta tampon, 7. hafta sunum.
*(H1 = 19 Ekim haftası varsayıldı. Dersin hafta numaraları farklıysa yalnız etiketleri değiştirin.)*

**Git kullanıcı adı → kişi eşlemesi** (`/durum` bunu kullanır; herkes kendi satırını doldurur):

| Kişi | Kısaltma | `git config user.name` |
|---|---|---|
| Rümeysa Akbulut | R | `RumeysaAkbulut` |
| Büşra Yaşar | B | `Büşra` |
| Meyrem Şenge | M | `Meyrem Şenge` |

---

## Kilometre taşları

| # | Hafta sonu | Kilometre taşı | Durum |
|---|---|---|---|
| K1 | H1 | Ortam kuruldu, APTOS doğrulandı, metrik modülü testli | ✅ |
| K2 | H2 | Veri bölmesi sabit, **ilk ResNet50 baseline doğrulama sonucu kayıtlı** | ✅ |
| K3 | H3 | EfficientNet-B3 karşılaştırması + 2 ek deney, IDRiD hazır | ✅ |
| K4 | H4 | Final model seçildi ve donduruldu, test + dış test **bir kez** yapıldı | ✅ |
| K5 | H5 | Streamlit + Grad-CAM demo çalışıyor, rapor taslağı tam → **proje teknik olarak bitti** | ✅ |
| K6 | H6 | Tampon / "Could" işleri / rapor cilası | ✅ |
| K7 | H7 | Final rapor, sunum, demo provası, `v1.0` etiketi | ⬜ |

---

## Sıradaki işler (1 Kasım 2026 itibarıyla; H1 ve H2 bitti, H3'e geçildi)

Sıra bağımlılığa göre. Önce `git pull` (2.5, 1.11, 2.6 `main`'dedir; 2.6–2.10'u Rümeysa üstlendi).

| Sıra | Madde | Sahibi | Bağlı olduğu |
|---|---|---|---|
| 1 | 3.1 E2 EfficientNet-B3 (yeni config: `configs/efficientnet_b3.yaml`) | Büşra | Yok. Veri hazır. |
| 1 | 3.2 E3 ağırlıklı Cross Entropy (yeni config) | Büşra | Yok. E2 ile paralel. |
| 1 | 3.3 E4 Ben Graham koşusu (kod PR #10'da `main`'de; `visiondx-aptos-512-bg` hazır) | Büşra (kod Rümeysa'dan) | Yok. |
| 2 | 3.7 `src/gradcam.py` prototipi | Meyrem | E1 checkpoint'i (`.pt`, Kaggle çıktısından). |
| 3 | 3.5 karşılaştırma tablosu + grafikler, 3.6 val hata analizi | Meyrem | E2 ve E3 sonuçları (E4 gelirse eklenir). |
| 4 | 3.8 H3 haftalık raporu | Ortak (kaptan Büşra) | Yukarıdakiler. |

E2/E3/E4'ü yürütecek kişi Büşra'dır; Rümeysa'nın Kaggle koşusu yardımı (2.6–2.9'da olduğu gibi) takvim gerektirirse kullanılır. Ertelenen: 2.11.

---

## H1 (19–25 Ekim) — Kurulum ve veriyi tanıma

- [x] 1.1 `[E]` Python 3.12 ortamı + requirements kurulumu R✅ B✅ M✅ → [kart](planlar/H1.md#m1-1)
- [x] 1.2 `[E]` Kaggle hesabı + telefon doğrulaması + APTOS kuralları R✅ B✅ M✅ → [kart](planlar/H1.md#m1-2)
- [x] 1.3 `[M]` GitHub collaborator + PR kuralı (collaborator'lar tamam; `main` için ruleset yok, PR kuralı ekip anlaşmasıyla) → [kart](planlar/H1.md#m1-3)
- [x] 1.4 `[E]` Git kullanıcı adı tablosunu doldur R✅ B✅ M✅ → [kart](planlar/H1.md#m1-4)
- [x] 1.5 `[M]` Disk 25 GB + CUDA'lı PyTorch → [kart](planlar/H1.md#m1-5)
- [x] 1.6 `[R]` Veri raporu (`src/inspect_dataset.py`) → [kart](planlar/H1.md#m1-6)
- [x] 1.7 `[R]` Veri seti bölümü rapor taslağı → [kart](planlar/H1.md#m1-7)
- [x] 1.8 `[B]` `src/utils.py` (`set_seed`, `get_device`) → [kart](planlar/H1.md#m1-8)
- [x] 1.9 `[B]` `src/models.py` (`build_model`) → [kart](planlar/H1.md#m1-9)
- [x] 1.10 `[B]` Transfer learning eğitimini oku/dene (Büşra bildirdi; kendi dalındaki işareti PR ile gelecek) → [kart](planlar/H1.md#m1-10)
- [x] 1.11 `[M]` `src/metrics.py` (`compute_metrics`) → [kart](planlar/H1.md#m1-11)
- [x] 1.12 `[M]` (üstlenen: Rümeysa) Metrik açıklaması (RAPOR §7) → [kart](planlar/H1.md#m1-12)
- [x] 1.13 `[E]` H1 haftalık rapor → [kart](planlar/H1.md#m1-13)

---

## H2 (26 Ekim – 1 Kasım) — Veri hattı ve ilk baseline

- [x] 2.1 `[R]` `src/preprocessing.py` (kırpma, kareye boyutlandırma) → [kart](planlar/H2.md#m2-1)
- [x] 2.2 `[R]` `src/preprocess_images.py` (512 px önbellek) → [kart](planlar/H2.md#m2-2)
- [x] 2.3 `[R]` `src/find_duplicates.py` (tekrar grupları) → [kart](planlar/H2.md#m2-3)
- [x] 2.4 `[R]` `src/make_splits.py` → `splits/aptos_splits.csv` → [kart](planlar/H2.md#m2-4)
- [x] 2.5 `[R]` `src/data.py` (`RetinaDataset`, `get_transforms`) → [kart](planlar/H2.md#m2-5)
- [x] 2.6 `[B]` (üstlenen: Rümeysa) `configs/resnet50_baseline.yaml` + `src/train.py` → [kart](planlar/H2.md#m2-6)
- [x] 2.7 `[B]` (üstlenen: Rümeysa) Duman testi (E0) → [kart](planlar/H2.md#m2-7)
- [x] 2.8 `[B]` (üstlenen: Rümeysa) `src/predict.py` → [kart](planlar/H2.md#m2-8)
- [x] 2.9 `[B]` (üstlenen: Rümeysa) E1: ResNet50 baseline tam eğitim → [kart](planlar/H2.md#m2-9)
- [x] 2.10 `[M]` (üstlenen: Rümeysa) `src/evaluate.py` → [kart](planlar/H2.md#m2-10)
- [x] 2.11 ✖ `[M]` E1'i yerel GPU'da çalıştır, süreyi ölç (YAPILMAYACAK, Meyrem 19 Kasım 2026: okul projesi için yerel GPU'yu yormaya gerek yok; süre Kaggle T4'te ölçüldü, rapora yeter. Önceki not: E1 Kaggle T4'te ölçüldü, 5,5 dk; yerel 512 veri kopyası yok, `visiondx-aptos-512` arşivi indirilemiyor) → [kart](planlar/H2.md#m2-11)
- [x] 2.12 `[E]` H2 haftalık rapor (PR #21) → [kart](planlar/H2.md#m2-12)

---

## H3 (2–8 Kasım) — Karşılaştırma ve deneyler

- [x] 3.1 `[B]` E2: EfficientNet-B3 → [kart](planlar/H3.md#m3-1)
- [x] 3.2 `[B]` E3: ağırlıklı Cross Entropy → [kart](planlar/H3.md#m3-2)
- [x] 3.3 `[R]` (E4 eğitimi: Büşra) `ben_graham` + E4 → [kart](planlar/H3.md#m3-3)
- [x] 3.4 `[R]` IDRiD hazırlığı (`src/prepare_idrid.py`) → [kart](planlar/H3.md#m3-4)
- [x] 3.5 `[M]` Karşılaştırma tablosu + grafikler (E1–E4 val) → [kart](planlar/H3.md#m3-5)
- [x] 3.6 `[M]` Val hata analizi (E4; RAPOR §9 ilk taslak) → [kart](planlar/H3.md#m3-6)
- [x] 3.7 `[M]` `src/gradcam.py` prototipi (E1 ile 3 val görüntüsünde denendi: ısı retina üzerinde, siyah kenarlarda değil) → [kart](planlar/H3.md#m3-7)
- [x] 3.8 `[E]` H3 haftalık rapor → [kart](planlar/H3.md#m3-8)

---

## H4 (9–15 Kasım) — Final model, test ve dış doğrulama

- [x] 4.1 `[E]` Model seçimi + dondurma (E4, D-19; kural D-17, toplantı yerine PR ile ekibe bildirilecek) → [kart](planlar/H4.md#m4-1)
- [x] 4.2 `[B]` APTOS test tahmini (`--final`, tek sefer; 522 satır, `test_predictions.csv` Drive'da, metriğe bakılmadı) → [kart](planlar/H4.md#m4-2)
- [x] 4.3 `[R]` IDRiD tahmini (`--final`, tek sefer) → [kart](planlar/H4.md#m4-3)
- [x] 4.4 `[M]` Test + IDRiD metrikleri ve yorum (test QWK 0,923, IDRiD 0,703; DENEY_KAYDI + RAPOR §8) → [kart](planlar/H4.md#m4-4)
- [x] 4.5 `[M]` `app/streamlit_app.py` v1 (E1 checkpoint'iyle denendi; tarayıcıda dosya yükleme tıklanarak denenmedi, yükleme yolu betikle denendi) → [kart](planlar/H4.md#m4-5)
- [x] 4.6 `[B]` Final checkpoint paylaşımı + README notu (SHA-256 ekipte doğrulandı) → [kart](planlar/H4.md#m4-6)
- [x] 4.7 `[B]` *(Should)* 5-fold çapraz doğrulama (E5; QWK 0,902 ± 0,017) → [kart](planlar/H4.md#m4-7)
- [x] 4.8 `[E]` H4 haftalık rapor (`docs/haftalik/H4.md`; ders raporu 6. hafta hazırlandı) → [kart](planlar/H4.md#m4-8)

---

## H5 (16–22 Kasım) — Demo, açıklanabilirlik, rapor → teknik bitiş

- [x] 5.0 `[R]` Ben Graham'lı APTOS 512 kopyası Drive'da: `Veri seti bilgileri/aptos_512_bg.zip` (3662 görüntü, 512×512, Ben Graham doğrulandı; Meyrem'le paylaşıldı) → [kart](planlar/H5.md#m5-0)
- [x] 5.1 `[M]` Grad-CAM örnek galerisi (E4 + `aptos_512_bg` ile üretildi, 10/10 tahmin CSV ile uyumlu; RAPOR §9) → [kart](planlar/H5.md#m5-1)
- [x] 5.2 `[M]` Streamlit son hâli + CPU yanıt süresi (CPU ort. 0,58 sn, en kötü 0,65 sn; RAPOR §10) → [kart](planlar/H5.md#m5-2)
- [x] 5.3 `[R]` Temiz Mac'te uçtan uca kurulum denemesi (temiz klon, README harfiyen: 115 test geçti, demo açıldı; yükleme yolu 2 val görüntüsü + geçersiz dosyayla betikle denendi, takılan adım yok) → [kart](planlar/H5.md#m5-3)
- [x] 5.4 `[B]` (üstlenen: Rümeysa) Tekrarlanabilirlik (2. eğitim, aynı seed; val QWK 0,9126 → 0,9182, fark 0,0056 ≤ 0,01; DENEY_KAYDI) → [kart](planlar/H5.md#m5-4)
- [x] 5.5 `[E]` Rapor taslağı tüm bölümler (tüm bölümler dolu; Büşra'nın §5.2 ve §6'sı üstlenen: Rümeysa; Meyrem Özet, §3, §8, §9, §11, §12'deki sayıları DENEY_KAYDI ve `metrics_*.json` ile kontrol etti, tutarlı — PR #49, #50) → [kart](planlar/H5.md#m5-5)
- [x] 5.6 `[E]` H5 haftalık rapor + K5 kontrolü (`docs/haftalik/H5.md`; H1–H5 Must maddeleri tamam, 2.11 yapılmayacak olarak kapatıldı → K5 ✅) → [kart](planlar/H5.md#m5-6)

---

## H6 (23–29 Kasım) — Tampon ve isteğe bağlı işler

- [x] 6.1 `[E]` Gecikmiş Must maddeleri (eksik yok: H1–H5 Must maddeleri tamam, 5.6'daki K5 kontrolüyle doğrulandı, 25 Kasım 2026) → [kart](planlar/H6.md#m6-1)
- [x] 6.2 ✖ `[R]` *(Could)* Messidor-2 dış testi (YAPILMADI, Rümeysa 25 Kasım 2026, D-22: lisans başvurusu yapılmadı, sonuç rapor teslimine yetişmezdi; `predict.py` messidor split'i hazır, raporda gelecek çalışma §12) → [kart](planlar/H6.md#m6-2)
- [x] 6.3 ✖ `[M]` *(Could)* Regresyon çıkışı + eşik optimizasyonu (YAPILMAYACAK, Meyrem 25 Kasım 2026, D-20: isteğe bağlı iş; teslime az kaldı, kod ve sözleşme değişikliği ile yeni eğitim gerektiriyor; raporda gelecek çalışma) → [kart](planlar/H6.md#m6-3)
- [x] 6.4 `[R]` *(Could)* CLAHE deneyi (ekip onayı alındı, D-21, 25 Kasım 2026; kod ve CLAHE önbelleği hazır: Kaggle dataset `visiondx-aptos-512-clahe`, 3662 görüntü; E7 tamamlandı: val QWK 0,896, E4'ün 0,913'ünün altında, final model değişmedi, DENEY_KAYDI; testler yeşil, `splits/` değişmedi) → [kart](planlar/H6.md#m6-4)
- [x] 6.5 `[E]` Rapor dil/biçim cilası (3 çapraz okuma tamam, PR #58 yorumları: Meyrem §4–§5 ve kendi payı, Büşra §4–§5, Rümeysa §5.2 ve §6; kaynakça doğrulandı; 6.2 ve 6.4 onaylı ama yapılmadı, durumu raporda açık, 25 Kasım 2026) → [kart](planlar/H6.md#m6-5)

---

## H7 (30 Kasım – 6 Aralık) — Sunum ve teslim

- [x] 7.1 `[E]` (üstlenen: Meyrem) Sunum slaytları (29 Kasım 2026: 14 slaytlık sunum ve 2 sayfalık uygulama tanıtım PDF'i hazır, Meyrem inceledi; dosyalar git dışı; beğenilmezse sonra düzeltilecek) → [kart](planlar/H7.md#m7-1)
- [x] 7.2 `[E]` (üstlenen: Meyrem) Demo senaryosu + 2 prova (29 Kasım 2026: 3 val örneği seçildi; README senaryosu, `demo_baslat.bat` ve `ornek_gorseller/` (her derece için bir görüntü, git dışı) `main`'de; Meyrem 2 provayı yaptı; internetsiz koşul kaldırıldı, provalar internetli yapıldı; yedek ekran kaydı için ayrıca bildirim yok) → [kart](planlar/H7.md#m7-2)
- [ ] 7.3 `[E]` (üstlenen: Meyrem) Final rapor teslimi (29 Kasım 2026: dersin Hafta 9 raporu hazır, masaüstünde, git dışı; Meyrem inceledi; teslim Meyrem'de) → [kart](planlar/H7.md#m7-3)
- [x] 7.4 `[M]` Repo son kontrol + `v1.0` etiketi (29 Kasım 2026: `main`'de testler 126 geçti, gizlilik taraması temiz, öğrenci numaralı rapor PDF'i izlemeden çıkarıldı, README komutları tamam; `v1.0` etiketi bu değişiklik birleştikten sonra `main`'e atıldı ve gönderildi) → [kart](planlar/H7.md#m7-4)

---

## Plan dışı eklenen maddeler

*(Plan dışında yapılan her iş buraya eklenir — sessizce geçilmez.)*

- **Demo görsel tasarımı (Meyrem, 11 Kasım 2026, 5.2 kapsamında):** 5.2 kartı "tema yok" diyordu; Meyrem açıkça yeni görünüm istedi. Yalnız Streamlit + CSS (`app/style.css`, `.streamlit/config.toml`); yeni kütüphane, dış yazı tipi veya yeni özellik yok. Grad-CAM bindirmesi artık Ben Graham'sız kırpılmış görüntünün üstünde, retina dışı boyanmıyor (`explain_image` imzası aynı).

- **Çalışma kuralı (Meyrem, 1 Kasım 2026):** Önemsiz bir ayrıntı (tarih, küçük not, biçim) yüzünden kimse bekletilmez ve iş durdurulmaz; ayrıntı boş bırakılır veya makul varsayılır, iş ilerler. Yalnız ciddi bir durumda (yanlış sonuç, veri sızıntısı, kırılan test, başkasının işini bozma) durup sorulur.

- **Demo görünüm düzeltmeleri (Meyrem, 25 Kasım 2026, 5.2 kapsamında):** kart zemini ve taşan yazılar, Türkçe büyük harf hatası, Türkçe yükleme metinleri, ondalık virgülü, hata mesajı sonuç kartında. Model ve tahmin değişmedi.

- **Tek tıkla demo başlatıcı (Meyrem, 29 Kasım 2026, açık istekle, 7.2 kapsamında):** kökte `demo_baslat.bat`: `.venv` ve checkpoint'i kontrol eder, `VISIONDX_CHECKPOINT` ayarlayıp `streamlit run app\streamlit_app.py` çalıştırır (Windows). Yeni kütüphane ve uygulama kodu değişikliği yok. Sunum öncesi kolaylık içindir.

- **Demo tanıtım bölümleri (Meyrem, 25 Kasım 2026, açık istekle):** temsili retina çizimli kapak, final model test sonuçları, derece rehberi, çalışma adımları (`app/landing.py`); Streamlit araç çubuğu gizlendi; yükleme ve sonuç kartları eşit boyda; sonuç kartlarına ölçek çubuğu, rehberde tahmin edilen derecenin vurgusu. Yeni kütüphane yok, model ve tahmin değişmedi.

- **Demo açılış animasyonu (Meyrem, 23 Aralık 2026, açık istekle, 7.2 kapsamında):** sayfa her açıldığında ~4,5 sn'lik, yalnız CSS ile oynayan açılış ekranı (`app/landing.py` → `intro_html`, `app/style.css` → `.vd-intro`); oturumda bir kez gösterilir, süs amaçlıdır. Yeni kütüphane yok, model ve tahmin değişmedi. Sunum videosu git dışıdır (`outputs/sunum/video/`).

- **Mobil stant demosu (Meyrem, 23 Aralık 2026, açık istekle, 7.2 kapsamında):** afişteki QR ile telefonda açılan statik sayfa (oyun "Sen mi, yapay zekâ mı?", Grad-CAM karşılaştırma, sonuçlar); ayrı depo `Meyremsenge/visiondx-demo` (GitHub Pages); örnekler IDRiD'den (CC BY 4.0), model sayfada çalışmaz, çıktılar dondurulmuş final modelden önceden alındı (D-23, D-24, D-25). Sayfa ve üretici betik git dışıdır (`outputs/mobil/`). Yeni kütüphane yok.

- **Demo çift tema (Meyrem, 23 Aralık 2026, açık istekle, 7.2 kapsamında, yalnız görünüm):** sunumdaki görsel dil (koyu yeşil, açık zemin, lime/zeytin vurgu, mono etiketler, vizör köşeleri); `.streamlit/config.toml` → `[theme.light]` / `[theme.dark]` (Streamlit 1.66 paket kodundan doğrulandı), `app/style.css` renkleri `light-dark()` ile seçer, `app/landing.py`'de yalnız HTML metinleri. Tema ⋮ menüsünden seçilir, tarayıcı hatırlar (`toolbarMode = "viewer"`; seçilmemişse bilgisayarın ayarı izlenir). `streamlit_app.py`, `src/`, model ve tahmin değişmedi; yeni kütüphane ve dış yazı tipi yok.

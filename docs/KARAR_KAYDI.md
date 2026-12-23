# VisionDx — Karar Kaydı

> Her önemli karar bir satır. Karar değişirse eski satır silinmez; yeni satır eklenir ve eskisi "Değişti → D-xx" olur.

| ID | Tarih | Karar | Gerekçe | Durum |
|---|---|---|---|---|
| D-01 | 2026-10-18 | Ana veri seti **APTOS 2019** (3.662 etiketli görüntü) | 1. ve 2. hafta raporlarında seçildi; 0–4 ICDR etiketli, açık erişimli | Kesin |
| D-02 | 2026-10-18 | Baseline **ResNet50**, karşılaştırma **EfficientNet-B3**; ResNet18 yalnız duman testi | Raporlarla tutarlı; proje tanımı "modellerin karşılaştırılmasını" istiyor. Kodda fark tek satır | Kesin |
| D-03 | 2026-10-18 | EfficientNet-B4, ViT/Swin, ensemble **yapılmayacak** | 7 hafta, 3 kişi; iki model karşılaştırması amacı karşılıyor | Kesin |
| D-04 | 2026-10-18 | Yalnız **torchvision** (timm yok), augmentation torchvision v2 ile (Albumentations yok), ön işleme Pillow+NumPy ile (OpenCV yok) | Daha az bağımlılık, daha kolay kurulum ve açıklama | Kesin |
| D-05 | 2026-10-18 | **W&B yerine** yerel deney kaydı: `history.csv` + `env.txt` + `docs/DENEY_KAYDI.md` | Hesap/anahtar yönetimi yok; deney sayısı az (≈5) | Kesin — FG-4 güncellendi |
| D-06 | 2026-10-18 | Birincil değerlendirme: **tekrar-farkında, tabakalı 70/15/15 bölme**; 5-fold CV *Should* (H4) | Önce çalışan bir hat; 5-fold zamana bağlı | Kesin — FG-2 / FOG-1 güncellendi |
| D-07 | 2026-10-18 | Tekrar görüntüler: tutarlı grupta tek temsilci, **çelişkili etiketli grup tamamen çıkarılır** | Sızıntıyı ve gürültülü etiketi önler; sayılar raporlanır | Kesin |
| D-08 | 2026-10-18 | Test kümesi ve IDRiD yalnız dondurulmuş final modelle **bir kez** | Dürüst değerlendirme; seçim yalnız val QWK ile | Kesin |
| D-09 | 2026-10-18 | Dış test **IDRiD (516)**; Messidor-2 *Could* (Google konsensüs etiketleriyle) | IDRiD açık lisanslı ve etiketli; Messidor-2 ek lisans adımı istiyor | Kesin — FG-1 / FG-8 güncellendi |
| D-10 | 2026-10-18 | Ben Graham *Should* (E4), CLAHE *Could* | Her ön işleme ayrı deney; zaman sınırlı | Kesin — FG-3 güncellendi |
| D-11 | 2026-10-18 | Regresyon + eşik optimizasyonu *Could* (H6) | Önce sınıflandırma baseline'ı | Kesin — FG-7 aynı |
| D-12 | 2026-10-18 | Grad-CAM (`grad-cam` kütüphanesi) ve **Streamlit** arayüzü *Must* | Proje tanımı ve FG-9/FG-10 | Kesin |
| D-13 | 2026-10-18 | Python **3.12**, PyTorch 2.14.1; yerel GPU için `cu126` | Sürücü 566.07 ile uyumlu; 3.14 çok yeni | Kesin |
| D-14 | 2026-10-18 | Veri hazırlama Kaggle'da; ekip **512 px önbelleği** (private Kaggle dataset) kullanır | Meyrem'in diskinde 13 GB boş; ham veri ~10 GB | Kesin |
| D-15 | 2026-10-18 | Görüntü boyutu 384 (bellek yetmezse tüm modellerde 320) | 6 GB GPU ile uyum; tüm modellerde aynı koşul | Ölçülünce kesinleşecek |
| D-16 | 2026-10-18 | FOG-3: "QWK farkı ≤ 0,01" eşiği yerine **aynı seed ile 2 eğitimin farkı raporlanır** | GPU'da tam belirlenimcilik garanti değil | Kesin — FOG-3 güncellendi |
| D-17 | 2026-10-18 | Final model seçim kuralı: en yüksek val QWK; fark < 0,01 ise sınıf 3+4 recall ortalaması | Kural sonuçlar görülmeden sabitlendi | Kesin |
| D-18 | 2026-10-28 | Tekrar tespitinde pHash eşiği **0** (varsayılan 4 değil) | Gerçek APTOS'ta eşik 4 tek bir grupta 248 görüntü topladı (zincirleme yanlış eşleşme; 249 grup / 1384 görüntü). Eşik 0: 139 grup / 287 görüntü / 37 çelişkili, literatürdeki beklentiyle (~130/~270/~37) uyumlu. Hesap `candidate_pairs.csv`'den | Kesin |
| D-19 | 2026-11-11 | Final model = E4 (efficientnet_b3, crop_ben_graham, weighted_ce), run `20261103-1104_efficientnet_b3_ben_graham` | D-17: val QWK 0,9126 (ikinci E1: 0,9030; fark 0,0096 < 0,01 → sınıf 3+4 recall ortalaması: E4 0,560 > E1 0,385). Seçimde test/IDRiD kullanılmadı. *(2026-11-12 düzeltme: ilk kayıtta ikinci model E3 ve fark ≥ 0,01 yazılmıştı; seçim değişmedi.)* | Kesin |
| D-20 | 2026-11-25 | Regresyon + eşik optimizasyonu (E6, PLAN 6.3) **yapılmayacak** | *Could* öncelikli; model ve tahmin kodu ile CSV sözleşmesi değişikliği ve yeni GPU eğitimi ister, teslime az kaldı, final model donduruldu. Raporda gelecek çalışma (§12) | Kesin — D-11 kapandı; FG-7 yapılmadı |
| D-21 | 2026-11-25 | CLAHE deneyi (E7, PLAN 6.4) için `scikit-image` eklenmesine **ekip onayı** (Büşra, Meyrem) | Pillow/NumPy'de CLAHE yok, OpenCV yasak (D-04). Onay yalnız bu *Could* deney içindir; sonuç final modeli değiştirmez (D-19), raporda "ek deney" olarak sunulur. Sürüm ve gerekçe `requirements.txt`'e yazılacak | Onaylandı — kod ve CLAHE önbelleği hazır (Kaggle dataset `visiondx-aptos-512-clahe`, 25 Kasım); E7 eğitimi koşulmadı, takvim yetmezse "yapılmadı" olarak kapanır |
| D-22 | 2026-11-25 | Messidor-2 dış testi (PLAN 6.2) için `src/predict.py`'ye `messidor` split'i eklenmesine **ekip onayı** (Büşra, Meyrem) | Dosyanın sahibi Büşra; PR'a inceleyici eklenecek. Yalnız `--final` ile, bir kez; tahmin CSV sütunları TEKNIK_TASARIM §7 ile aynı kalır. Lisanslı görüntü gelmezse madde "yapılmadı: lisans süresi" olur | Onaylandı, ama **yapılmadı** (25 Kasım): lisans başvurusu yapılmadı, sonuç rapor teslimine yetişmezdi. Kod hazır, raporda gelecek çalışma (§12) |
| D-23 | 2026-12-23 | Stant (poster oturumu) için **statik mobil demo sayfası** ve ayrı, herkese açık GitHub Pages deposu (`Meyremsenge/visiondx-demo`): "web frontend" yasağına istisna (Meyrem) | Streamlit telefonda çok yavaş açılıyor; Hugging Face Spaces Streamlit için Docker istiyor (yasak); aynı Wi-Fi şartı stantta güvenilmez. Statik sayfa ücretsiz ve hızlı. Backend yok, model sayfada çalışmaz; sayfa, dondurulmuş final modelin önceden alınmış çıktılarını gösterir. Checkpoint, parquet ve APTOS görüntüsü bu depoya girmez | Kesin — yalnız stant demosu için; ana repoya web kodu girmez (sayfa `outputs/mobil/`, git dışı) |
| D-24 | 2026-12-23 | Final değerlendirme bittikten sonra, dondurulmuş final modelin (D-19) birkaç **IDRiD** görüntüsünde **yalnız gösterim için** çalıştırılması (Meyrem) | IDRiD tek seferlik final değerlendirmesi tamamlandı (DENEY_KAYDI). IDRiD CC BY 4.0; APTOS görüntüleri yeniden dağıtılamaz (ARASTIRMA). Yeni metrik hesaplanmaz, hiçbir model/eşik/hiperparametre kararı etkilenmez | Kesin |
| D-25 | 2026-12-23 | Mobil demo örnek seçimi: her gerçek derece için **modelin doğru bildiği ilk görüntü** (dosya sırasıyla) + bir bonus **"Model burada yanıldı"** kartı (dosyadaki ilk yanlış tahmin) (Meyrem) | Her dereceden ilk görüntü kuralıyla seçilen 5 görüntünün yalnız 1'ini model doğru bildi; bu, IDRiD doğruluğu %46,7 ile uyumlu ama oyunu anlamsızlaştırır. Seçimin iyimser olduğu sayfada açıkça yazar (footer ve bonus kart, %46,7 ile) | Kesin |

## 2. hafta gereksinimlerine etkisi (haftalık rapora yazılacak)

| Gereksinim | Eski | Yeni |
|---|---|---|
| FG-1 | APTOS + IDRiD + Messidor-2 | APTOS + IDRiD; Messidor-2 *Could* |
| FG-2 | pHash + 5-fold grup bölme | pHash + tekrar politikası + 70/15/15 tabakalı bölme; 5-fold *Should* |
| FG-3 | Kırpma, boyut, Ben Graham / CLAHE | Kırpma, boyut zorunlu; Ben Graham *Should*; CLAHE *Could* |
| FG-4 | ResNet50, EfficientNet-B3/B4, W&B | ResNet50 + EfficientNet-B3, config ile; yerel deney kaydı |
| FG-8 | Messidor-2 ve IDRiD dış test | IDRiD dış test (Messidor-2 *Could*) |
| FOG-1 | 5-fold ort. QWK ≥ 0,85 | APTOS iç test QWK ≥ 0,85 hedefi (garanti değil); 5-fold yapılırsa ayrıca |
| FOG-3 | Tekrar eğitimde QWK farkı ≤ 0,01 | Aynı seed ile 2 eğitimin farkı raporlanır |

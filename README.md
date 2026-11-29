# VisionDx — Retina Görüntülerinden Diyabetik Retinopati Derecelendirme

Retina fundus görüntülerini, diyabetik retinopati şiddetinin beş derecesinden birine sınıflandıran **akademik prototip** (58. Proje).

| Sınıf | 0 | 1 | 2 | 3 | 4 |
|---|---|---|---|---|---|
| Anlam | DR yok | Hafif | Orta | Ağır | Proliferatif |

> ⚠️ Bu sistem klinik olarak doğrulanmamıştır ve **tıbbi teşhis yerine geçmez**.

**Ekip:** Rümeysa Akbulut (veri) · Büşra Yaşar (model/eğitim) · Meyrem Şenge (değerlendirme + demo)

## Yaklaşım (özet)

APTOS 2019 (3.662 görüntü) → tekrar görüntü temizliği → tabakalı 70/15/15 bölme → ImageNet ağırlıklı **ResNet50** (baseline) ve **EfficientNet-B3** → QWK, macro F1, sınıf bazlı recall, confusion matrix → final modelin **IDRiD** üzerinde dış testi → Grad-CAM → Streamlit demo.

Ayrıntı: [docs/TEKNIK_TASARIM.md](docs/TEKNIK_TASARIM.md)

## Durum

Plan ve ilerleme: [docs/PLAN.md](docs/PLAN.md). Sonuçlar yalnız deneyler çalıştıktan sonra [docs/DENEY_KAYDI.md](docs/DENEY_KAYDI.md)'ye yazılır.

## Kurulum

Python **3.12** gerekir.

**Windows + NVIDIA GPU**
```powershell
py -3.12 -m venv .venv
.venv\Scripts\activate
python -m pip install --upgrade pip
pip install torch==2.14.1 torchvision==0.29.1 --index-url https://download.pytorch.org/whl/cu126
pip install -r requirements.txt
python -c "import torch; print(torch.cuda.is_available(), torch.cuda.get_device_name(0))"
```
Beklenen: `True NVIDIA GeForce RTX ...`. `False` görürsen CUDA'sız torch kurulmuştur; yukarıdaki `--index-url` satırını tekrar çalıştır.

**macOS (Apple Silicon)**
```bash
python3.12 -m venv .venv
source .venv/bin/activate
python -m pip install --upgrade pip
pip install -r requirements.txt
python -c "import torch; print(torch.backends.mps.is_available())"
```
`python3.12: command not found` görürsen önce `brew install python@3.12`. Mac'te `--index-url ... cu126` satırı **kullanılmaz** (yalnız NVIDIA). Demo Mac'te `mps` yerine CPU'da çalışır (Grad-CAM için); bu beklenen durumdur.

**Kontrol:** `python -c "import torch, torchvision, sklearn, imagehash, streamlit; print(torch.__version__)"` → `2.14.1...`. Testler: `python -m pytest -q`

## Veri

Veri ve model ağırlıkları bu repoda **yoktur** (lisans ve boyut). Nasıl edinileceği: [data/README.md](data/README.md).

## Eğitim, tahmin ve değerlendirme

Komutlar proje kökünden çalışır. Final model E4'tür (`configs/e4_ben_graham.yaml`); diğer ayarlar `configs/` altındadır.

| İş | Komut |
|---|---|
| Veri raporu | `python -m src.inspect_dataset --data-root <yol>` |
| Eğitim | `python -m src.train --config configs/e4_ben_graham.yaml --data-root <yol>` (hızlı deneme: `--limit 64 --epochs 1`) |
| Tahmin (val) | `python -m src.predict --run outputs/runs/<run_id> --split val` |
| Tahmin (test, IDRiD) | `python -m src.predict --run outputs/runs/<run_id> --split test --final` (dondurulmuş model, **bir kez**) |
| Değerlendirme | `python -m src.evaluate --predictions outputs/runs/<run_id>/val_predictions.csv` |

## Model ağırlıkları ve demo

Final model: E4 (efficientnet_b3) · run `20261103-1104_efficientnet_b3_ben_graham` · SHA-256 `476f3883760d…` (tam değer: docs/DENEY_KAYDI.md)

1. Ekip Drive'ından `VisionDx-final/20261103-1104_efficientnet_b3_ben_graham/` klasörünü indir → `outputs/final/20261103-1104_efficientnet_b3_ben_graham/` altına koy (git'e girmez). Bağlantı ekip kanalındadır.
2. Windows: `$env:VISIONDX_CHECKPOINT = "outputs/final/20261103-1104_efficientnet_b3_ben_graham/best.pt"` · macOS: `export VISIONDX_CHECKPOINT=outputs/final/20261103-1104_efficientnet_b3_ben_graham/best.pt`
3. `streamlit run app/streamlit_app.py` (proje kökünden; tema ayarı `.streamlit/config.toml`'dan okunur)
   - Ortam değişkeni yerine: `streamlit run app/streamlit_app.py -- --checkpoint outputs/final/20261103-1104_efficientnet_b3_ben_graham/best.pt`

Demo internet bağlantısı olmadan çalışır; yüklenen görüntü diske yazılmaz. GPU yoksa CPU'da çalışır (ölçüm: görüntü başına ortalama 0,58 sn, RAPOR_TASLAGI §10).

**Tek tıkla başlatma (Windows):** kurulum ve model yerleştirme bir kez yapıldıktan sonra `demo_baslat.bat` dosyasına çift tıklamak yeterlidir. `.venv` yoksa ilk açılışta kendisi kurar (internet gerekir), checkpoint yoksa ne yapılacağını yazar, sonra demoyu açar.

**Deneme görselleri:** `ornek_gorseller/` klasöründe her derece (0–4) için bir APTOS val görüntüsü vardır (git'e girmez). Hoca isterse bu dosyalardan biri demoya yüklenip denenebilir.

### Demo senaryosu (sunum, yaklaşık 3 dk)

Örnek görüntüler `outputs/demo_samples/` altındadır (git'e girmez). Üçü de APTOS **doğrulama** kümesindendir; demodaki tahmin dereceleri `val_predictions.csv` ile aynıdır (olasılıklar yükleme JPEG olduğu için birkaç puan farklı çıkabilir).

| Sıra | Dosya | Gerçek → tahmin | Ne gösterilir |
|---|---|---|---|
| 1 | `1b8701231c8f.jpg` | 0 → 0 | Sağlam retina; doğru tahmin |
| 2 | `79d44db3da2d.jpg` | 4 → 4 (olasılık ≈ %100) | Proliferatif DR; doğru ve emin tahmin |
| 3 | `d1a24527a15d.jpg` | 4 → 1 (olasılık ≈ %82) | **Yanlış** tahmin: modelin sınırı (RAPOR §9) |

Akış: (1) Uygulama önceden açık, model önbellekte. (2) "Akademik prototiptir; tıbbi teşhis yerine geçmez" uyarısını göster. (3) Sırayla 3 görüntüyü yükle; Grad-CAM'in lezyon değil modelin dikkat ettiği bölgeyi gösterdiğini söyle. (4) Geçersiz bir dosya (ör. `.txt`) yükle, hata mesajını göster. (5) Sağ alttaki `Süre: x sn` değerini göster. Yanlış örnek bilerek seçilmiştir; sınırlılığı açıkça göstermek akademik dürüstlüğün parçasıdır.

## Belgeler

| Belge | İçerik |
|---|---|
| [docs/PLAN.md](docs/PLAN.md) | 7 haftalık plan, kim ne yapacak |
| [docs/EKIP_REHBERI.md](docs/EKIP_REHBERI.md) | Görev dağılımı, Git düzeni, öğrenme kaynakları |
| [docs/TEKNIK_TASARIM.md](docs/TEKNIK_TASARIM.md) | Veri, model, eğitim, metrikler, dosya sözleşmeleri |
| [docs/ARASTIRMA.md](docs/ARASTIRMA.md) | Literatür, veri setleri, kaynaklar |
| [docs/KARAR_KAYDI.md](docs/KARAR_KAYDI.md) | Kararlar ve gerekçeleri |
| [docs/DENEY_KAYDI.md](docs/DENEY_KAYDI.md) | Deney sonuçları |
| [docs/RAPOR_TASLAGI.md](docs/RAPOR_TASLAGI.md) | Final rapor taslağı |
| [docs/HAFTALIK_RAPOR_SABLONU.md](docs/HAFTALIK_RAPOR_SABLONU.md) | Haftalık rapor şablonu |

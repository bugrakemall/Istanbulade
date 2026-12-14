# Istanbul Explorer

SwiftUI ile hazırlanmış, Figma'daki sekiz ekranı içeren iOS ders projesi:

Kodun dosya dosya açıklaması, temel SwiftUI kavramları, ekran akışı, test planı ve sunum soruları için [Proje öğrenme raporunu](PROJE_RAPORU.md) okuyun. Önemli işlemlerde Türkçe kod yorumları bulunur.

1. Hareketli manzaralı karşılama ve sağa kaydırarak giriş.
2. Ana ekran, yer arama ve popüler yerler.
3. Kategoriler.
4. Kategoriye göre yer listesi.
5. Yer detayı ve favorilere ekleme.
6. Galeri ve büyük görsel önizlemesi.
7. Kalıcı favoriler; detaya geçiş ve kaydırarak silme.
8. Hakkında ve üç kişilik ekip bilgisi.

## Çalıştırma

Mac'te bu klasördeki `IstanbulExplorer.xcodeproj` dosyasını Xcode ile aç. IstanbulExplorer scheme'ini ve bir iPhone simülatörünü seçip Run'a bas. Minimum iOS 17. Fiziksel iPhone için Signing & Capabilities bölümünden kendi Team hesabını seç; gerekirse Bundle Identifier'ı benzersiz yap.

Harici paket kurulumu gerekmez. Girişte SwiftUI Slider kullanılır. Eski projedeki SlideButton hatası devam ederse bu sürümü ayrı klasöre indirip onun xcodeproj dosyasını aç; eski pencereyi kapat.

## Xcode önizlemeleri

İlgili Swift dosyasını aç ve **Canvas → Resume** ile dosyanın sonundaki `#Preview` bloğunu çalıştır. Home ve sekmeleri gezmek için `App/ExplorerMainView.swift` içindeki **Home ve sekmeler** önizlemesini kullan. Bu önizlemede Categories sekmesine geçip bir karttan yer listesine gidebilirsin. Ana ekrandaki haber ve hava durumu kartlarının veri göstermesi için internet bağlantısı gerekir.

`Views/CategoriesView.swift` kartların tasarımını tek başına gösterir. `Views/CategoryPlacesView.swift` Historical Places listesini, `Views/PlaceDetailView.swift` Ayasofya detayını açar.

## Sunumdan önce kontrol

1. Mac’te güncel `IstanbulExplorer.xcodeproj` dosyasını aç ve iPhone simülatörü seç. **Run (⌘R)** ile uygulamayı başlat.
2. Home’da aramaya `Galata` yaz. **Categories → Historical Places** üzerinden Ayasofya detayını ve galeriyi aç. Bir yer ekleyip **Favorites** listesini, ardından **About** ekranını kontrol et.
3. Sunum sürümü yazıyı uygulama kökünde iOS’un standart `.large` boyutuyla sınırlar. Daha küçük sistem boyutları kullanılabilir. Büyük yazı yerleşimini ayrı görmek için Canvas’ta **Home ve sekmeler · büyük yazı** önizlemesini aç.
4. **Product → Test (⌘U)** ile birim, entegrasyon, API ve performans testlerini ve galeri UI testini çalıştır. Test Navigator’daki sonuçları kaydet.

Hava durumu ve haber kartları internet bağlantısı kullanır. Kodda yer alan bir hata mesajını göstermeniz gerekirse karttaki **Try again** düğmesini deneyin.

## Testleri çalıştırma

Mac’te `IstanbulExplorer.xcodeproj` dosyasını aç, `IstanbulExplorer` scheme’ini ve bir iPhone simülatörünü seç. **Product → Test (⌘U)** iki test hedefindeki beş testi çalıştırır. **Test Navigator** üzerinden tek bir testi de çalıştırabilirsin.

| Dosya | Kontrol edilen davranış |
|---|---|
| `Tests/CategoryFilterUnitTests.swift` | Birim · `ExplorerPlace.places(in:)` her kategoride yalnızca o kategorinin yerlerini döndürür (Historical 5, Nature 2, Museums 1) |
| `Tests/FavoritesStorageIntegrationTests.swift` | Entegrasyon · Favori fonksiyonu, UserDefaults kaydı ve yer verisi birlikte çalışır; uygulama yeniden açılmış gibi okunan favoriler doğrudur |
| `Tests/WeatherAPITests.swift` | API (ağ) · Sahte (mock) Open-Meteo cevabıyla `IstanbulWeather.fetch()` isteği doğru adrese gönderir ve sıcaklıkları doğru çözer; internet gerekmez |
| `Tests/NewsParserPerformanceTests.swift` | Performans · 200 haberlik sahte RSS akışını okuma süresini ve CPU kullanımını ölçer, doğru İstanbul haberini bulduğunu kontrol eder |
| `Tests/GalleryUITests.swift` | UI · Görsel önizlemesi açılır ve Done galeriye döndürür |

Her dosyada bir test vardır ve her biri farklı türdedir. Yalnızca `GalleryUITests` uygulamayı `XCUIApplication` ile kullanıcı gibi kullanır. Diğer dört test hiçbir SwiftUI görünümü oluşturmaz; model, depolama, ağ ve RSS okuma kodunu doğrudan çağırır. ⌘U sırasında simülatörde uygulamanın açılması, birim test hedefinin uygulamayı test host olarak kullanmasından kaynaklanır; bu, testleri UI testi yapmaz. Performans testinde ilk ölçümü aynı simülatörde referans (baseline) olarak kaydet.

## Kod düzeni

Swift dosyaları fiziksel klasörlere ve aynı isimli Xcode gruplarına ayrılmıştır:

```text
IstanbulExplorer/
├── App/          # Uygulama başlangıcı ve ana sekmeler (2 dosya)
├── Models/       # Yer, kategori, hava durumu ve haber verileri (3 dosya)
├── Views/        # Tam ekran sayfalar (8 dosya)
├── Components/   # Ekranlarda kullanılan görsel ve kontrol parçaları (7 dosya)
└── Assets.xcassets/
```

Her ekran ayrı Swift dosyasındadır. ExplorerMainView, dört sekmeyi native TabView ve NavigationStack ile yönetir. ExplorerPlace yer verilerini, ExplorerArtwork görsel koleksiyonlarını içerir. FavoritesView ve PlaceDetailView aynı AppStorage anahtarını kullanır; favoriler cihazda saklanır. Uzun olmayan kodlarda gerekli Türkçe yorumlar bulunur.

## Mevcut sınırlar

Home ekranında Popular Places altında İstanbul hava durumu kartı var. `IstanbulWeather.swift`, İstanbul merkezinin sabit koordinatlarıyla [Open-Meteo](https://open-meteo.com/en/docs) API’sinden sıcaklığı ve hissedilen sıcaklığı alır. **View weather** bu değerleri ve kaynak bilgisini uygulama içindeki detay ekranında açar. Kart internet bağlantısı ister. Ücretsiz erişim [ticari olmayan kullanım](https://open-meteo.com/en/terms) içindir.

Yanındaki Istanbul News kartı [TRT Haber Türkiye RSS akışını](https://www.trthaber.com/turkiye_articles.rss) okur. Başlığında İstanbul geçen ilk haberi ve kaynak adını gösterir. Başlığa dokununca özgün haber sayfası uygulama içindeki Safari penceresinde açılır. Hesap veya API anahtarı gerekmez.

Açılış bir fotoğraf üzerindeki hafif kamera animasyonudur, video dosyası değildir. Önceki talebe göre Play Audio Guide görünür ama pasiftir; ses dosyası yoktur. Galeride on farklı yapay zekâ görseli bulunur; gerçek fotoğraf olarak sunulmaz. Ekip üyelerinin isimleri henüz girilmedi. Reklam, rota ve harici harita eklenmedi.

Dersin 15 görsel, bir gerçek video ve bir ses dosyası şartları bu sürümde tamamen karşılanmaz. Bu medya dosyaları teslimden önce ayrıca tamamlanmalıdır.

Proje dosyasındaki kaynak bağlantıları ve görsel dosyaları Windows'ta kontrol edildi. Bu ortamda Xcode/iOS simülatörü olmadığından derleme ve cihaz testi yapılmadı.

Rehber metinleri için kaynaklar: [UNESCO](https://whc.unesco.org/en/list/356), [Go Türkiye — Sultanahmet Camii](https://goturkiye.com/istanbul/blue-mosque), [Kız Kulesi](https://goturkiye.com/istanbul/maidens-tower), [Ortaköy](https://goturkiye.com/istanbul/ortakoy).

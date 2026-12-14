import XCTest
@testable import IstanbulExplorer

// ENTEGRASYON TESTİ (Integration test)
// Üç parçanın birlikte çalışmasını sınar:
//   1. togglingFavorite fonksiyonu (model),
//   2. UserDefaults kaydı (kalıcı depolama),
//   3. kaydedilen isimlerden ExplorerPlace.all içinde yerleri bulma.
// Uygulamadaki gerçek favorileri bozmamak için ayrı bir UserDefaults alanı (suite) kullanıyoruz.
final class FavoritesStorageIntegrationTests: XCTestCase {
    private let suiteName = "FavoritesStorageIntegrationTests"
    // PlaceDetailView ve FavoritesView'daki @AppStorage anahtarıyla aynı.
    private let key = "favoritePlaceIDs"

    override func setUp() {
        super.setUp()
        // Önceki çalıştırmadan kalan kayıt varsa temizle.
        UserDefaults.standard.removePersistentDomain(forName: suiteName)
    }

    override func tearDown() {
        UserDefaults.standard.removePersistentDomain(forName: suiteName)
        super.tearDown()
    }

    func testSavedFavoritesAreFoundAgainAfterRestart() throws {
        let hagia = try XCTUnwrap(ExplorerPlace.all.first { $0.name == "Hagia Sophia" })
        let galata = try XCTUnwrap(ExplorerPlace.all.first { $0.name == "Galata Tower" })

        // 1) Kaydetme: iki yerin kalbine basılmış gibi favorilere ekleyip depoya yazıyoruz.
        let defaults = try XCTUnwrap(UserDefaults(suiteName: suiteName))
        var saved = defaults.string(forKey: key) ?? ""
        saved = hagia.togglingFavorite(in: saved)
        saved = galata.togglingFavorite(in: saved)
        defaults.set(saved, forKey: key)

        // 2) Okuma: yeni bir UserDefaults nesnesi, uygulamanın kapatılıp açılmasını temsil eder.
        let reopened = try XCTUnwrap(UserDefaults(suiteName: suiteName))
        let storedText = try XCTUnwrap(reopened.string(forKey: key))
        XCTAssertEqual(storedText, "Hagia Sophia|Galata Tower")

        // 3) Eşleştirme: kayıttaki isimlerden yer bilgilerini ana veri dizisinde buluyoruz.
        let ids = storedText.split(separator: "|").map(String.init)
        let favorites = ExplorerPlace.all.filter { ids.contains($0.id) }

        XCTAssertEqual(favorites.map(\.name), ["Hagia Sophia", "Galata Tower"])
        XCTAssertEqual(favorites.first?.location, "Sultanahmet, Istanbul")
    }
}

extension FavoritesStorageIntegrationTests {
    // Yardımcı: "A|B" biçimindeki kaydı isim dizisine çevirir.
    private func savedIDs(from text: String) -> [String] {
        text.split(separator: "|").map(String.init)
    }
}

import XCTest
@testable import IstanbulExplorer

// BİRİM TESTİ (Unit test)
// Sadece veri modelindeki tek bir fonksiyonu, ExplorerPlace.places(in:) filtresini sınar.
// Ekran açılmaz, SwiftUI görünümü oluşturulmaz; fonksiyon doğrudan çağrılır.
final class CategoryFilterUnitTests: XCTestCase {
    func testEachCategoryReturnsOnlyItsOwnPlaces() {
        let historical = ExplorerPlace.places(in: .historical)
        let nature = ExplorerPlace.places(in: .nature)
        let museums = ExplorerPlace.places(in: .museums)

        // Beklenen sayılar: Historical 5, Nature 2, Museums 1.
        XCTAssertEqual(historical.count, 5)
        XCTAssertEqual(nature.count, 2)
        XCTAssertEqual(museums.map(\.name), ["Topkapı Palace"])

        // Filtre yanlış yer eklememeli: dönen her yer gerçekten o kategoriye ait olmalı.
        XCTAssertTrue(historical.allSatisfy { $0.categories.contains(.historical) })
        XCTAssertTrue(nature.allSatisfy { $0.categories.contains(.nature) })

        // Bir yer iki kategoride olabilir: Topkapı hem tarihi yer hem müze.
        XCTAssertTrue(historical.contains { $0.name == "Topkapı Palace" })
        // Boğaz Köprüsü sadece doğa kategorisindedir, tarihi listede çıkmamalı.
        XCTAssertFalse(historical.contains { $0.name == "Bosphorus Bridge" })
    }
}

extension CategoryFilterUnitTests {
    // Yardımcı: bir kategorideki yerlerin isimlerini döndürür.
    private func placeNames(in category: ExplorerCategory) -> [String] {
        ExplorerPlace.places(in: category).map(\.name)
    }
}

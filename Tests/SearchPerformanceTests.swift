import XCTest
@testable import IstanbulExplorer

final class SearchPerformanceTests: XCTestCase {
    func testPlaceSearchPerformance() {
        let queries = ["Galata", "Hagia", "Topkapı", "Galatazzzz"]
        var resultCount = 0

        measure(metrics: [XCTClockMetric()]) {
            resultCount = 0

            for _ in 0..<250 {
                for query in queries {
                    resultCount += ExplorerPlace.search(query).count
                }
            }
        }

        // Her turda ilk üç arama birer sonuç, son arama sıfır sonuç verir.
        XCTAssertEqual(resultCount, 750)
    }
}

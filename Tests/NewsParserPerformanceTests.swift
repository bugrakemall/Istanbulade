import XCTest
@testable import IstanbulExplorer

// PERFORMANS TESTİ (Performance test)
// Haber kartının arkasındaki RSS okuyucusunun (IstanbulHeadline.parseRSS / XMLParser) hızını ölçer.
// İnternet kullanılmaz: test için 200 haberlik sahte bir RSS metni oluşturuyoruz.
final class NewsParserPerformanceTests: XCTestCase {
    func testParsingLargeRSSFeedPerformance() {
        let feed = makeFeed(itemCount: 200)
        var headline: IstanbulHeadline?

        // Her ölçüm turunda aynı akışı 10 kez okuyoruz. Xcode süreyi ve CPU kullanımını kaydeder.
        measure(metrics: [XCTClockMetric(), XCTCPUMetric()]) {
            for _ in 0..<10 {
                headline = try? IstanbulHeadline.parseRSS(feed)
            }
        }

        // Hızlı olması yetmez, sonuç da doğru olmalı: İstanbul geçen tek haber en sonda.
        XCTAssertEqual(headline?.title, "İstanbul'da yeni metro hattı açıldı")
        XCTAssertEqual(headline?.url.absoluteString, "https://www.trthaber.com/haber/istanbul-metro.html")
    }

    // 199 normal haber + en sonda başlığında İstanbul geçen bir haber.
    private func makeFeed(itemCount: Int) -> Data {
        var items = ""
        for number in 1..<itemCount {
            items += "<item><title>Ankara haberi \(number)</title>"
            items += "<link>https://www.trthaber.com/haber/\(number).html</link></item>\n"
        }
        items += "<item><title>İstanbul'da yeni metro hattı açıldı</title>"
        items += "<link>https://www.trthaber.com/haber/istanbul-metro.html</link></item>\n"

        let rss = """
        <?xml version="1.0" encoding="UTF-8"?>
        <rss version="2.0"><channel>
        \(items)</channel></rss>
        """
        return Data(rss.utf8)
    }
}

extension NewsParserPerformanceTests {
    // Yardımcı: tek bir RSS <item> satırı üretir.
    private func makeItem(title: String, link: String) -> String {
        "<item><title>\(title)</title><link>\(link)</link></item>\n"
    }
}

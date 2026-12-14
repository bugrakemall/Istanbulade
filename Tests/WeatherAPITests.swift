import XCTest
@testable import IstanbulExplorer

// API (AĞ) TESTİ — sahte sunucu (mock) ile, asenkron
// IstanbulWeather.fetch() gerçek Open-Meteo'ya gitmek yerine aşağıdaki sahte sunucudan cevap alır.
// Böylece test internet olmadan çalışır ve sonuç her seferinde aynıdır.
// Kontrol edilenler: istek doğru adrese gidiyor mu, gelen JSON doğru çözülüyor mu?
final class WeatherAPITests: XCTestCase {
    override func setUp() {
        super.setUp()
        // URLSession.shared'in yaptığı istekleri önce MockWeatherServer görsün.
        URLProtocol.registerClass(MockWeatherServer.self)
    }

    override func tearDown() {
        URLProtocol.unregisterClass(MockWeatherServer.self)
        MockWeatherServer.lastRequestURL = nil
        super.tearDown()
    }

    func testFetchDecodesTemperaturesFromAPIResponse() async throws {
        // Open-Meteo cevabının kısaltılmış bir örneği.
        MockWeatherServer.json = """
        {
          "latitude": 41.0,
          "longitude": 29.0,
          "current": { "time": "2026-12-08T12:00", "temperature_2m": 12.5, "apparent_temperature": 10.2 }
        }
        """

        let weather = try await IstanbulWeather.fetch()

        // JSON'daki temperature_2m ve apparent_temperature alanları Swift değişkenlerine geçti mi?
        XCTAssertEqual(weather.temperature, 12.5, accuracy: 0.001)
        XCTAssertEqual(weather.feelsLike, 10.2, accuracy: 0.001)

        // İstek doğru sunucuya ve İstanbul koordinatlarıyla gönderildi mi?
        let url = try XCTUnwrap(MockWeatherServer.lastRequestURL)
        XCTAssertEqual(url.host, "api.open-meteo.com")
        XCTAssertTrue(url.absoluteString.contains("latitude=41.0082"))
        XCTAssertTrue(url.absoluteString.contains("longitude=28.9784"))
    }
}

// Sahte sunucu: sadece api.open-meteo.com isteklerini yakalar,
// internete çıkmadan hazır JSON'u 200 (OK) durum koduyla geri döndürür.
private final class MockWeatherServer: URLProtocol {
    static var json = ""
    static var lastRequestURL: URL?

    override class func canInit(with request: URLRequest) -> Bool {
        request.url?.host == "api.open-meteo.com"
    }

    override class func canonicalRequest(for request: URLRequest) -> URLRequest {
        request
    }

    override func startLoading() {
        guard let url = request.url,
              let response = HTTPURLResponse(url: url, statusCode: 200,
                                             httpVersion: nil, headerFields: nil) else {
            client?.urlProtocol(self, didFailWithError: URLError(.badURL))
            return
        }

        Self.lastRequestURL = url
        client?.urlProtocol(self, didReceive: response, cacheStoragePolicy: .notAllowed)
        client?.urlProtocol(self, didLoad: Data(Self.json.utf8))
        client?.urlProtocolDidFinishLoading(self)
    }

    override func stopLoading() {}
}

extension WeatherAPITests {
    // Yardımcı: verilen sıcaklıklarla sahte Open-Meteo JSON cevabı üretir.
    private func sampleJSON(temperature: Double, feelsLike: Double) -> String {
        "{\"current\": {\"temperature_2m\": \(temperature), \"apparent_temperature\": \(feelsLike)}}"
    }
}

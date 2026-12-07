import SwiftUI
import XCTest
@testable import IstanbulExplorer

final class GalleryMemoryTests: XCTestCase {
    @MainActor
    func testGalleryArtworkMemoryUse() {
        let photoIDs = 0...9
        let options = XCTMeasureOptions()
        options.invocationOptions = [.manuallyStop]

        measure(metrics: [XCTMemoryMetric()], options: options) {
            let images = photoIDs.compactMap { id in
                let artwork = ExplorerArtwork(photo: id)
                    .frame(width: 240, height: 160)
                let renderer = ImageRenderer(content: artwork)
                renderer.scale = 2
                return renderer.uiImage
            }

            // Ölçüm bittiğinde on görsel de bellekte kalır.
            withExtendedLifetime(images) { stopMeasuring() }
            XCTAssertEqual(images.count, photoIDs.count)
        }
    }
}

import Foundation
import SwiftUI

// @main, iOS uygulamasının başlayacağı yapıyı belirtir.
@main
struct IstanbulExplorerApp: App {
    // Geçici ekran durumu: uygulama yeniden başlatılınca giriş tekrar görünür.
    @State private var isExploring = false
    private let storage: UserDefaults

    init() {
        #if DEBUG
        // Favori testi yalnızca kendi deposunda boş bir listeyle başlar.
        if ProcessInfo.processInfo.arguments.contains("--isolated-ui-test-favorites"),
           let testStorage = UserDefaults(suiteName: "IstanbulExplorerUITests") {
            testStorage.removeObject(forKey: "favoritePlaceIDs")
            storage = testStorage
            return
        }
        #endif
        storage = .standard
    }

    var body: some Scene {
        // WindowGroup, uygulamanın ana ekran içeriğini oluşturur.
        WindowGroup {
            Group {
                if isExploring {
                    ExplorerMainView()
                        .defaultAppStorage(storage)
                } else {
                    // Alt ekrana bir işlem (closure) veriyoruz; kaydırma tamamlanınca çalışır.
                    WelcomeView { isExploring = true }
                }
            }
            // Sunum sürümünde metin, iOS'un standart boyutunun üzerine çıkmaz.
            .dynamicTypeSize(...DynamicTypeSize.large)
        }
    }
}

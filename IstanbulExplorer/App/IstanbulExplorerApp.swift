import SwiftUI

// @main, iOS uygulamasının başlayacağı yapıyı belirtir.
@main
struct IstanbulExplorerApp: App {
    // Geçici ekran durumu: uygulama yeniden başlatılınca giriş tekrar görünür.
    @State private var isExploring = false

    var body: some Scene {
        // WindowGroup, uygulamanın ana ekran içeriğini oluşturur.
        WindowGroup {
            Group {
                if isExploring {
                    ExplorerMainView()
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

extension IstanbulExplorerApp {
    // Giriş durumuna göre hangi ana ekranın gösterileceğinin adını verir.
    static func rootScreenName(isExploring: Bool) -> String {
        isExploring ? "ExplorerMainView" : "WelcomeView"
    }
}

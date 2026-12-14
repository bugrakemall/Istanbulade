import SwiftUI

// Statik tanıtım ekranı; kayıt, ağ isteği veya kullanıcı hesabı içermez.
struct AboutView: View {
    @Environment(\.dynamicTypeSize) private var textSize
    private let cream = Color(red: 0.98, green: 0.96, blue: 0.91)

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 20) {
                ExplorerArtwork(photo: 0)
                    .frame(height: 210)
                    .clipShape(RoundedRectangle(cornerRadius: 14))

                VStack(alignment: .leading, spacing: 12) {
                    Text("Discover Istanbul’s history, culture and beauty.")
                    Text("Explore landmarks, browse the gallery and save your favorite places.")
                }
                .font(.system(.body, design: .serif))
                .fixedSize(horizontal: false, vertical: true)

                // Ortak feature fonksiyonu ile aynı görünümde üç bilgi kutusu çizilir.
                LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: textSize.isAccessibilitySize ? 1 : 3)) {
                    feature("Photo gallery", icon: "camera.fill")
                    feature("Saved places", icon: "heart.fill")
                    feature("Easy to use", icon: "iphone")
                }

                Divider()
                Text("Our Team").font(.system(.title2, design: .serif).bold())
                Label("Created by a team of three students", systemImage: "person.3.fill")
                Text("An iOS course project, built with SwiftUI.")
                    .font(.subheadline).foregroundStyle(.secondary)

                Divider()
                Text("About the content").font(.headline)
                Text("The scenery images are AI-generated illustrations. They are for inspiration and may differ from the real places. The audio guide button is reserved for a future update.")
                    .font(.footnote).foregroundStyle(.secondary)
                Text("Istanbul Explorer · 1.0").font(.caption).foregroundStyle(.secondary)
            }
            .padding(16)
            .frame(maxWidth: 560)
            .frame(maxWidth: .infinity)
        }
        .background(cream.ignoresSafeArea())
        .navigationTitle("About Istanbul Explorer")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarBackground(cream, for: .navigationBar)
        .toolbarBackground(.visible, for: .navigationBar)
        .toolbarBackground(.hidden, for: .tabBar)
    }

    // Ekranı tekrar eden koddan kurtaran küçük yardımcı View üreticisi.
    private func feature(_ title: String, icon: String) -> some View {
        VStack(spacing: 8) {
            Image(systemName: icon).font(.title2)
            Text(title).font(.caption).multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 8)
    }
}

#Preview("Hakkında") {
    NavigationStack {
        AboutView()
    }
}

extension AboutView {
    // Uygulama adı ve sürüm bilgisini döndürür.
    static func versionText() -> String {
        "Istanbul Explorer · 1.0"
    }
}

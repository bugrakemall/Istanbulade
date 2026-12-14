import SafariServices
import SwiftUI

struct NewsCard: View {
    @Environment(\.dynamicTypeSize) private var textSize
    @State private var headline: IstanbulHeadline?
    @State private var loaded = false
    @State private var failed = false
    @State private var requestID = 0
    @State private var showArticle = false

    var body: some View {
        VStack(alignment: .leading, spacing: 6) {
            Label("Istanbul News", systemImage: "newspaper")
                .font(.subheadline.bold())

            if let headline {
                Button {
                    showArticle = true
                } label: {
                    Text(headline.title)
                        .font(.caption.bold())
                        .lineLimit(textSize.isAccessibilitySize ? nil : 3)
                        .fixedSize(horizontal: false, vertical: true)
                }
                Text("Source: TRT Haber").font(.caption2)
            } else if failed {
                Text("News unavailable.").font(.caption)
                Button("Try again") { requestID += 1 }.font(.caption)
            } else if loaded {
                Text("No Istanbul headlines right now.").font(.caption)
            } else {
                ProgressView("Loading news…").font(.caption)
            }
        }
        .padding(12)
        .frame(maxWidth: .infinity, minHeight: 112, alignment: .topLeading)
        .background(Color(red: 0.96, green: 0.90, blue: 0.80), in: RoundedRectangle(cornerRadius: 10))
        .sheet(isPresented: $showArticle) {
            if let headline {
                ArticleBrowser(url: headline.url)
            }
        }
        .task(id: requestID) {
            failed = false
            loaded = false
            headline = nil
            do {
                let result = try await IstanbulHeadline.fetch()
                guard !Task.isCancelled else { return }
                headline = result
                loaded = true
            } catch {
                if !Task.isCancelled { failed = true }
            }
        }
    }
}

// SafariServices, haber sayfasını uygulamanın içinde açan iOS bileşenidir.
private struct ArticleBrowser: UIViewControllerRepresentable {
    let url: URL

    func makeUIViewController(context: Context) -> SFSafariViewController {
        SFSafariViewController(url: url)
    }

    func updateUIViewController(_ controller: SFSafariViewController, context: Context) {}
}

extension NewsCard {
    // Haber kartının yükleme durumuna göre gösterilecek kısa mesaj.
    static func statusMessage(failed: Bool, loaded: Bool) -> String {
        if failed { return "News unavailable." }
        return loaded ? "No Istanbul headlines right now." : "Loading news…"
    }
}

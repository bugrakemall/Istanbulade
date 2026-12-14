import SwiftUI

struct ExplorerCategoryCards: View {
    @Environment(\.dynamicTypeSize) private var textSize

    var body: some View {
        let count = textSize.isAccessibilitySize ? 1 : 3
        LazyVGrid(columns: Array(repeating: GridItem(.flexible()), count: count), spacing: 8) {
            // Enum'daki tüm kategorileri dolaşır; yeni bir kategori elle kart kopyalamayı gerektirmez.
            ForEach(ExplorerCategory.allCases) { category in
                NavigationLink(value: category) {
                    VStack(spacing: 6) {
                        Image(systemName: category.icon).font(.title2)
                        Text(category.rawValue)
                            .font(.system(.caption, design: .serif).weight(.semibold))
                            .multilineTextAlignment(.center)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    .padding(6)
                    .frame(maxWidth: .infinity, minHeight: 82)
                    .background(category.color, in: RoundedRectangle(cornerRadius: 12))
                }
                .buttonStyle(.plain)
            }
        }
    }
}

extension ExplorerCategoryCards {
    // Büyük yazı açıksa 1, değilse 3 sütun kullanılır.
    static func columnCount(isAccessibilitySize: Bool) -> Int {
        isAccessibilitySize ? 1 : 3
    }
}

import SwiftUI

/// Reusable card container with Bree's Tree styling
struct BTCard<Content: View>: View {
    let content: () -> Content
    
    init(@ViewBuilder content: @escaping () -> Content) {
        self.content = content
    }
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            content()
        }
        .padding(BTConstants.defaultPadding)
        .background(BTColors.cardBackground)
        .cornerRadius(BTConstants.cardCornerRadius)
        .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 2)
    }
}

#Preview {
    BTCard {
        Text("Sample Card")
            .font(BTFonts.title3())
        Text("This is a reusable card component.")
            .font(BTFonts.body())
            .foregroundColor(BTColors.textSecondary)
    }
    .padding()
    .background(BTColors.background)
}

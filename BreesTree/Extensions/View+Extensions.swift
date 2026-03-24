import SwiftUI

extension View {
    func btCard() -> some View {
        self
            .padding(BTConstants.defaultPadding)
            .background(BTColors.cardBackground)
            .cornerRadius(BTConstants.cardCornerRadius)
            .shadow(color: .black.opacity(0.05), radius: 8, x: 0, y: 2)
    }
    
    @ViewBuilder
    func `if`<Content: View>(_ condition: Bool, transform: (Self) -> Content) -> some View {
        if condition {
            transform(self)
        } else {
            self
        }
    }
}

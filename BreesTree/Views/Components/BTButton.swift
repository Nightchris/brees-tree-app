import SwiftUI

/// Reusable button with Bree's Tree styling
struct BTButton: View {
    let title: String
    var icon: String? = nil
    var style: BTButtonStyle = .primary
    var isLoading: Bool = false
    let action: () -> Void
    
    enum BTButtonStyle {
        case primary
        case secondary
        case outline
    }
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                if isLoading {
                    ProgressView()
                        .tint(foregroundColor)
                } else {
                    if let icon = icon {
                        Image(systemName: icon)
                    }
                    Text(title)
                        .font(BTFonts.bodyBold())
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 14)
            .padding(.horizontal, 20)
            .background(backgroundColor)
            .foregroundColor(foregroundColor)
            .cornerRadius(BTConstants.buttonCornerRadius)
            .overlay(
                RoundedRectangle(cornerRadius: BTConstants.buttonCornerRadius)
                    .stroke(borderColor, lineWidth: style == .outline ? 1.5 : 0)
            )
        }
        .disabled(isLoading)
    }
    
    private var backgroundColor: Color {
        switch style {
        case .primary: return BTColors.primaryGreen
        case .secondary: return BTColors.lightGreen.opacity(0.3)
        case .outline: return .clear
        }
    }
    
    private var foregroundColor: Color {
        switch style {
        case .primary: return .white
        case .secondary: return BTColors.darkGreen
        case .outline: return BTColors.primaryGreen
        }
    }
    
    private var borderColor: Color {
        switch style {
        case .outline: return BTColors.primaryGreen
        default: return .clear
        }
    }
}

#Preview {
    VStack(spacing: 16) {
        BTButton(title: "Get Started", icon: "arrow.right") {}
        BTButton(title: "Learn More", style: .secondary) {}
        BTButton(title: "Skip", style: .outline) {}
        BTButton(title: "Loading...", isLoading: true) {}
    }
    .padding()
    .background(BTColors.background)
}

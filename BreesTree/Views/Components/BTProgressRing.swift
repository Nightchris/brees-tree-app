import SwiftUI

/// Circular progress ring for step/tree progress display
struct BTProgressRing: View {
    let progress: Double            // 0.0 to 1.0
    var lineWidth: CGFloat = 12
    var size: CGFloat = 120
    var trackColor: Color = BTColors.divider
    var progressColor: Color = BTColors.primaryGreen
    
    var body: some View {
        ZStack {
            Circle()
                .stroke(trackColor, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .frame(width: size, height: size)
            
            Circle()
                .trim(from: 0, to: min(progress, 1.0))
                .stroke(progressColor, style: StrokeStyle(lineWidth: lineWidth, lineCap: .round))
                .frame(width: size, height: size)
                .rotationEffect(.degrees(-90))
                .animation(.spring(response: BTConstants.springResponse, dampingFraction: BTConstants.springDamping), value: progress)
        }
    }
}

#Preview {
    VStack(spacing: 24) {
        BTProgressRing(progress: 0.67)
        BTProgressRing(progress: 0.33, size: 80, progressColor: BTColors.warmAccent)
        BTProgressRing(progress: 1.0, size: 60)
    }
    .padding()
    .background(BTColors.background)
}

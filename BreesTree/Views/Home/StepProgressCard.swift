import SwiftUI

/// Large card showing today's step count with a circular progress ring
struct StepProgressCard: View {
    let steps: Int
    let goal: Int
    let progress: Double
    
    var body: some View {
        BTCard {
            VStack(spacing: 16) {
                Text("Today's Steps")
                    .font(BTFonts.captionBold())
                    .foregroundColor(BTColors.textSecondary)
                
                ZStack {
                    BTProgressRing(
                        progress: progress,
                        lineWidth: 14,
                        size: 160,
                        progressColor: progress >= 1.0 ? BTColors.warmAccent : BTColors.primaryGreen
                    )
                    
                    VStack(spacing: 2) {
                        Text(steps.formatted())
                            .font(BTFonts.statLarge())
                            .foregroundColor(BTColors.textPrimary)
                        
                        Text("of \(goal.formatted())")
                            .font(BTFonts.caption())
                            .foregroundColor(BTColors.textSecondary)
                    }
                }
                
                if progress >= 1.0 {
                    HStack(spacing: 6) {
                        Image(systemName: "checkmark.circle.fill")
                            .foregroundColor(BTColors.warmAccent)
                        Text("Goal reached!")
                            .font(BTFonts.bodyBold())
                            .foregroundColor(BTColors.warmAccent)
                    }
                } else {
                    let remaining = max(goal - steps, 0)
                    Text("\(remaining.formatted()) steps to go")
                        .font(BTFonts.body())
                        .foregroundColor(BTColors.textSecondary)
                }
            }
            .frame(maxWidth: .infinity)
        }
    }
}

#Preview {
    VStack(spacing: 16) {
        StepProgressCard(steps: 6742, goal: 8000, progress: 0.84)
        StepProgressCard(steps: 10200, goal: 8000, progress: 1.0)
    }
    .padding()
    .background(BTColors.background)
}

import SwiftUI

/// Card displaying a sponsor with their details
struct SponsorCard: View {
    let sponsor: Sponsor
    var onTap: () -> Void = {}
    
    var body: some View {
        Button(action: onTap) {
            BTCard {
                HStack(spacing: 14) {
                    ZStack {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(BTColors.lightGreen.opacity(0.3))
                            .frame(width: 50, height: 50)
                        Image(systemName: "building.2.fill")
                            .foregroundColor(BTColors.primaryGreen)
                    }
                    
                    VStack(alignment: .leading, spacing: 4) {
                        HStack {
                            Text(sponsor.name)
                                .font(BTFonts.bodyBold())
                                .foregroundColor(BTColors.textPrimary)
                            if sponsor.isLocal {
                                Text("Local")
                                    .font(BTFonts.footnote())
                                    .foregroundColor(BTColors.primaryGreen)
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 2)
                                    .background(BTColors.lightGreen.opacity(0.3))
                                    .cornerRadius(6)
                            }
                        }
                        Text(sponsor.description)
                            .font(BTFonts.caption())
                            .foregroundColor(BTColors.textSecondary)
                            .lineLimit(2)
                            .multilineTextAlignment(.leading)
                        Text("\(sponsor.totalTreesFunded.formatted()) trees funded")
                            .font(BTFonts.captionBold())
                            .foregroundColor(BTColors.darkGreen)
                    }
                    
                    Spacer()
                    
                    Image(systemName: "chevron.right")
                        .font(.caption)
                        .foregroundColor(BTColors.textSecondary)
                }
            }
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    VStack(spacing: 16) {
        SponsorCard(sponsor: Sponsor.mockSponsors[0])
        SponsorCard(sponsor: Sponsor.mockSponsors[1])
    }
    .padding()
    .background(BTColors.background)
}

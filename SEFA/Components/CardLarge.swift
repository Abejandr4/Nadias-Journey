import SwiftUI

struct CardLarge: View {
    var title: String
    var text: String
    var onClose: () -> Void = {}
    
    
    let brightBeige = Color(red: 0.98, green: 0.97, blue: 0.92)

    let accentRed = Color(red: 1.0, green: 0.4, blue: 0.5)

    var body: some View {
        ZStack(alignment: .topTrailing) {
            RoundedRectangle(cornerRadius: 30)
                .fill(brightBeige)
                .overlay(
                    RoundedRectangle(cornerRadius: 30)
                        .stroke(accentRed, lineWidth: 5) // Stronger border
                )
            
            // The Close (X) Button
            Button(action: onClose) {
                Image(systemName: "xmark.circle.fill")
                    .font(.system(size: 28))
                    .foregroundStyle(accentRed)
                    .padding(20)
            }
            
            // Content
            VStack(spacing: 15) {
                Text(title.uppercased()) // Uppercased for a "flashcard" header feel
                    .font(.system(size: 45, weight: .black, design: .rounded))
                    .foregroundStyle(accentRed)
                    .multilineTextAlignment(.center)
                
                Rectangle()
                    .frame(height: 2)
                    .foregroundStyle(accentRed.opacity(0.2))
                    .padding(.horizontal, 60)
                
                Text(text)
                    .font(.system(size: 40, weight: .medium, design: .rounded))
                    .foregroundStyle(.gray.opacity(0.9))
                    .multilineTextAlignment(.center)
                    .padding(20)
            }
            .padding(.top, 20)
        }
        // Swapped width and height for Landscape
        .frame(width: 650, height: 450)
        .shadow(color: .black.opacity(0.08), radius: 15, x: 0, y: 8)
    }
}

#Preview {
    ZStack {
        Color.gray.opacity(0.1).ignoresSafeArea()
        CardLarge(title: "Puberty", text: "Just like fruits ripen, humans mature through a process called puberty to reach adulthood. It is because of the changes in puberty that adults can have babies.")
    }
}

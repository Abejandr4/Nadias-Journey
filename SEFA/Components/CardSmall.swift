
import SwiftUI

struct CardSmall: View {
    var title: String
    var text: String
    var onClose: () -> Void = {}
    
    // Updated to a brighter, lighter "Off-White/Beige"
    let brightBeige = Color(red: 0.98, green: 0.97, blue: 0.92)
    // Your red/pink accent color
    let accentRed = Color(red: 1.0, green: 0.4, blue: 0.5)

    var body: some View {
        ZStack(alignment: .topTrailing) {
            // The Card Base
            RoundedRectangle(cornerRadius: 30) // Slightly rounder for the landscape look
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
                    .padding(.horizontal, 30)
            }
            .padding(.top, 20)
        }
        // Swapped width and height for Landscape
        .frame(width: 500, height: 320)
        .shadow(color: .black.opacity(0.08), radius: 15, x: 0, y: 8)
    }
}
    
    
#Preview {
    ZStack {
        Color.gray.opacity(0.2).ignoresSafeArea() // Background to see the card
        CardSmall(title: "organo", text: "info info infonjs.")
    }
}

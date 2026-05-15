import SwiftUI

struct MyButton: View {
    var text: String?
    var color: Color = .green // Default to green, but changeable
    var action: () -> Void    // This makes it work for anything

    var body: some View {
        Button(action: action) {
            ZStack {
                RoundedRectangle(cornerRadius: 15)
                    .fill(color)
                    // Removed fixed width/height so it's flexible
                    .frame(minHeight: 100)
                
                Group {
                    if let text = text {
                        Text(text)
                            .font(.system(size: 32, weight: .bold))
                            .minimumScaleFactor(0.4) // Crucial for fitting any text
                            .multilineTextAlignment(.center)
                            .lineLimit(2)
                    } else {
                        Image(systemName: "house.fill")
                            .resizable()
                            .aspectRatio(contentMode: .fit)
                            .frame(maxHeight: 50)
                    }
                }
                .foregroundStyle(.white)
                .padding()
            }
        }
        // Controls how the button sits in a layout
        .frame(maxWidth: 350)
        .fixedSize(horizontal: false, vertical: true)
    }
}


#Preview {
    NavigationStack {
        ScrollView {
            VStack(spacing: 30) {
                
                Text("Button Variations")
                    .font(.headline)
                    .foregroundStyle(.secondary)
                
                // 1. Navigation Style (Long Text)
                NavigationLink(destination: Text("Next Page")) {
                    MyButton(text: "Peek inside her body") { }
                        .disabled(true)
                }
                
                // 2. State Toggle Style (Short Text)
                MyButton(text: "Iniciar", color: .blue) {
                    print("Button Tapped!")
                }
                
                // 3. Icon Only Style
                MyButton(text: nil, color: .orange) {
                    print("Arrow Tapped!")
                }
                
            }
            .padding()
        }
        .navigationTitle("Sefa UI Kit")
    }
}

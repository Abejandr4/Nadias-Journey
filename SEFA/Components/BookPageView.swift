import SwiftUI

struct BookPageView: View {
    var pageData: StoryText
    var side: String
    var isLastPage: Bool = false //THIS ONE
    var angle: Double = 0 // Track the current flip angle

    let pageHeight = UIScreen.main.bounds.height - 10
    let pageWidth = (UIScreen.main.bounds.width / 2) - 10
    
    let accentPurple = Color(red: 0.5, green:0.3, blue: 0.4)
    let bookBeige = Color(red: 0.98, green: 0.97, blue: 0.92)
    
    // For the right page, face-up is between 0 and -90
    // For the left page, face-up is between 0 and 90
    private var isFaceUp: Bool {
        abs(angle) <= 90
    }

    var body: some View {
         
        HStack {
            if side == "right" { Spacer() }
            
            ZStack {
                // THE "PAPER": Always visible
                Rectangle()
                    .fill(bookBeige)
                    .frame(width: pageWidth, height: pageHeight)
                    // Optional: Add a subtle overlay to the "back" of the paper
                    .overlay(
                        Color.black.opacity(!isFaceUp ? 0.05 : 0)
                    )
                
                // THE CONTENT: Only visible when face-up
                VStack(spacing: 15) {
                    if let m = pageData.mainText{
                        Text(m)
                            .foregroundStyle(Color(accentPurple))
                            .font(.system(size: 55, weight: .bold, design: .rounded))
                            .minimumScaleFactor(0.1)
                            .multilineTextAlignment(.center)
                    }
                    
                    if let ill = pageData.illustration {
                        Image(ill)
                            .resizable()
                            .scaledToFill()
                            .frame(height: 300)
                            .foregroundStyle(.secondary)
                    }
                    
                    if pageData.showFlashcard == true {
                          if side == "left" {
                              Flashcard1()
                          } else {
                              Flashcard2()
                          }
                      }
                    
                    if let sub = pageData.subText {
                        Text(sub)
                            .foregroundStyle(Color(accentPurple))
                            .font(.system(size: 40, weight: .medium, design: .rounded))
                            .multilineTextAlignment(.center)
                            .padding()
                        
                    }
                    
                    if isLastPage {
                        NavigationLink(destination: System()) {
                            MyButton(text: "Let's go!", color: Color(red: 0.8, green:0.3, blue: 0.3)) {
                                
                            }
                            .disabled(true)
                        }
                    }
                    
                }
                .padding(20)
                .frame(width: pageWidth, height: pageHeight)
                .opacity(isFaceUp ? 1 : 0) // <--- Only the contents lose opacity
            }
            .clipped()
            
            if side == "left" { Spacer() }
        }
    }
}

#Preview {
    // We wrap them in an HStack and a ZStack to mimic the StoryView layout
    ZStack {
        Color.red.ignoresSafeArea() // Background color for the "cover"
        
        HStack(spacing: 0) {
            // LEFT PAGE PREVIEW
            BookPageView(
                pageData: StoryText(
                    mainText: "The Brave Little Apple",
                    subText: "Chapter One",
                    illustration: "apple.logo",
                    showFlashcard: true
                ),
                side: "left"
            )
            
            // RIGHT PAGE PREVIEW (Showing the last page button)
            BookPageView(
                pageData: StoryText(
                    mainText: "And they lived happily ever after!",
                    subText: "The End.",
                    illustration: "sun.max.fill",
                    showFlashcard: false
                ),
                side: "right",
                isLastPage: true
            )
        }
    }
}

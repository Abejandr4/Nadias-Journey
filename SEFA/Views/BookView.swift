import SwiftUI

struct StoryText: Decodable {
    var mainText: String?
    var subText: String?
    var illustration: String?
    var showFlashcard: Bool?
}

let story: [StoryText] = [
    StoryText( mainText: "Sex education is good and important for children like you.", subText: "It will help you understand how to take care of yourself, be respectful to others, and understand more complicated conversations when you are older."),
    StoryText(illustration: "ChildHappy"),
    StoryText(mainText: "This app was made to help YOU understand the female reproductive system better."),
    StoryText(illustration: "NadiaSurprise"),
    StoryText( mainText: "We recommend to ask trusted adults such as your parents if you have questions about any of the things in this app." ),
    StoryText(illustration: "ChildParent"),
    StoryText( mainText: "Humans have some body parts which put together form something called the reproductive system."),
    StoryText(illustration: "HumanBody"),
    StoryText( mainText: "They are grouped together because they share a function- they help make new humans!" ),
    StoryText(illustration: "HumanBaby"),
    StoryText(showFlashcard: true),
    StoryText(mainText: "Your private parts are part of your reproductive system.", subText: "As you probably know, not all people have the same set of private parts"),
    StoryText( mainText: "Nadia is curious about how her body will change as she gets older."),
    StoryText(illustration: "NadiaQuestion"),
    StoryText( mainText: "That's a great question Nadia! Why don't we take a look at it together?"),
    StoryText(showFlashcard: true),
    StoryText( mainText: "Click the button to explore the female reproductive system.")
   ]
    
struct BookView: View {
    @State private var currentIndex: Int = 0
    // State to track the rotation for the animation
    @State private var flipAngle: Double = 0
    @State private var isFlippingForward: Bool = false
    @State private var isFlippingBackward: Bool = false

    let bookPink = Color(red: 1.0, green: 0.9, blue: 0.95)

    var body: some View {
        GeometryReader { geometry in
            ZStack {
                // LAYER 1: The "Paper" Background
                RoundedRectangle(cornerRadius: 25)
                    .fill(bookPink)
                    .shadow(color: Color.black.opacity(0.1), radius: 10, x: 0, y: 5)
                    .ignoresSafeArea()

                // LAYER 2: THE "UNDERNEATH" PAGES (The destination)
                HStack(spacing: 0) {
                    
                    let nextIndex = isFlippingForward ? currentIndex + 2 : (isFlippingBackward ? currentIndex - 2 : currentIndex)
                    
                    // LEFT PAGE (Underneath)
                    if nextIndex >= 0 && nextIndex < story.count {
                        BookPageView(
                            pageData: story[nextIndex],
                            side: "left",
                            isLastPage: nextIndex == story.count - 1 // Check if this is the last index
                        )
                    }

                    // RIGHT PAGE (Underneath)
                    if nextIndex + 1 >= 0 && nextIndex + 1 < story.count {
                        BookPageView(
                            pageData: story[nextIndex + 1],
                            side: "right",
                            isLastPage: nextIndex + 1 == story.count - 1 // Check if this is the last index
                        )
                    }
                }

                // ... inside your BookView ZStack ...

                // LAYER 3: THE FLIPPING PAGES
                HStack(spacing: 0) {
                    // LEFT PAGE
                    if currentIndex < story.count {
                        BookPageView(
                            pageData: story[currentIndex],
                            side: "left",
                            isLastPage: currentIndex == story.count - 1,
                            angle: isFlippingBackward ? flipAngle : 0
                        )
                        .rotation3DEffect(
                            .degrees(isFlippingBackward ? flipAngle : 0),
                            axis: (x: 0, y: 1, z: 0),
                            anchor: .trailing,
                            perspective: 0.5
                        )
                        .zIndex(isFlippingBackward ? 1 : 0)
                        // ADDED: Tap here to go back
                        .onTapGesture { goBack() }
                    }

                    // RIGHT PAGE
                    if currentIndex + 1 < story.count {
                        BookPageView(
                            pageData: story[currentIndex + 1],
                            side: "right",
                            isLastPage: currentIndex + 1 == story.count - 1,
                            angle: isFlippingForward ? flipAngle : 0
                        )
                        .rotation3DEffect(
                            .degrees(isFlippingForward ? flipAngle : 0),
                            axis: (x: 0, y: 1, z: 0),
                            anchor: .leading,
                            perspective: 0.5
                        )
                        .zIndex(isFlippingForward ? 1 : 0)
                        // ADDED: Tap here to go forward
                        .onTapGesture { goForward() }
                    } else {
                        Spacer().frame(maxWidth: .infinity)
                            .contentShape(Rectangle())
                            .onTapGesture { goBack() } // Allow tapping the empty right side to go back
                    }
                }
                
                //end of layer 3

            }
            .gesture(
                DragGesture(minimumDistance: 30)
                    .onEnded { value in
                        if value.translation.width < -50 { goForward() }
                        else if value.translation.width > 50 { goBack() }
                    }
            )
        }
        .ignoresSafeArea()
    }

    private func goForward() {
        guard currentIndex + 2 < story.count, !isFlippingForward, !isFlippingBackward else { return }
        
        isFlippingForward = true
        withAnimation(.easeInOut(duration: 0.6)) {
            flipAngle = -180
        }
        
        // After animation completes, update index and reset angle
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
            currentIndex += 2
            flipAngle = 0
            isFlippingForward = false
        }
    }

    private func goBack() {
        guard currentIndex >= 2, !isFlippingForward, !isFlippingBackward else { return }
        
        isFlippingBackward = true
        withAnimation(.easeInOut(duration: 0.6)) {
            flipAngle = 180
        }
        
        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
            currentIndex -= 2
            flipAngle = 0
            isFlippingBackward = false
        }
    }
}

#Preview {
    BookView()
}

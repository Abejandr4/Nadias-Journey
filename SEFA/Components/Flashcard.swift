import SwiftUI

struct Flashcard1: View {
    @State private var isFlipped = false
    
    var body: some View {
        ZStack {
            if isFlipped {
                Card(image: "Female", background: Color(hue:0.5, saturation:0.3, brightness:0.9, opacity: 1))
                    .rotation3DEffect(.degrees(180), axis: (x: 0, y: 1, z: 0)) // Un-mirrors the content
            } else {
                Card(
                    image: "Male",
                    background: Color(hue:0.05, saturation:0.6, brightness:0.9, opacity: 1)
                )
            }
        }
        .rotation3DEffect(
            .degrees(isFlipped ? 180 : 0),
            axis: (x: 0, y: 1, z: 0)
        )
        .animation(.easeInOut(duration: 0.2), value: isFlipped)
        .onTapGesture {
            isFlipped.toggle()
        }
    }
}

struct Flashcard2: View {
    @State private var isFlipped = false
    
    var body: some View {
        ZStack {
            if isFlipped {
                Card(image: "QuestionMark", background: Color(hue:0.5, saturation:0.3, brightness:0.9, opacity: 1))
                    .rotation3DEffect(.degrees(180), axis: (x: 0, y: 1, z: 0)) // Un-mirrors the content
            } else {
                Card(
                    image: "Girl",
                    background: Color(hue:0.05, saturation:0.6, brightness:0.9, opacity: 1)
                )
            }
        }
        .rotation3DEffect(
            .degrees(isFlipped ? 180 : 0),
            axis: (x: 0, y: 1, z: 0)
        )
        .animation(.easeInOut(duration: 0.2), value: isFlipped)
        .onTapGesture {
            isFlipped.toggle()
        }
    }
}


struct Card: View {
    var image: String
    var background: Color
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 30)
                .foregroundStyle(background)
                .frame(width: 450, height: 700)
            
            VStack {
                
                Image(image)
                    .resizable()
                    .scaledToFit()
                    .frame(width: 500, height: 900)
                    
            }
        }
    }
}


#Preview {
    Flashcard2()
}


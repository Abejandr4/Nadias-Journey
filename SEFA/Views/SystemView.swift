import SwiftUI

struct StageData {
    let area: CGRect
    let info: String
}

struct BodyPart {
    let name: String
    let stages: [StageData]
}


let bodyParts: [BodyPart] = [
    BodyPart(name: "Breasts", stages: [
    StageData(area: CGRect(x: 0.13, y: 0.48, width: 0.10, height: 0.08), info: "Everyone has nipples."),
        StageData(area: CGRect(x: 0.13, y: 0.31, width: 0.10, height: 0.12), info: "Breasts start to grow! It is often the first sign of puberty. Nipples might get darker and bigger too."),
    StageData(area: CGRect(x: 0.13, y: 0.33, width: 0.10, height: 0.12), info:"Even for adults, they still change size slightly and constantly")
    ]),
    BodyPart(name: "Vulva", stages: [
        StageData(area: CGRect(x: 0.145, y: 0.64, width: 0.07, height: 0.08), info: "The genitals. They are not detailed in this drawing."),
        StageData(area: CGRect(x: 0.145, y: 0.53, width: 0.07, height: 0.08), info: "They grow bigger and might change shape and color during puberty. Pubic hair starts to grow around the area."),
        StageData(area: CGRect(x: 0.142, y: 0.52, width: 0.07, height: 0.08), info: "It is important to remember that like other body parts, genitals do not look the same for everyone.")
    ]),
    BodyPart(name: "Body hair", stages: [
        StageData(area: CGRect(x: 0.11, y: 0.74, width: 0.14, height: 0.17), info: "Even children have body hair, but it is usually less than an adult's."),
        StageData(area: CGRect(x: 0.11, y: 0.62, width: 0.14, height: 0.17), info: "Body hair gets thicker and darker. It starts to grow around the armpits and genitals."),
        StageData(area: CGRect(x: 0.11, y: 0.63, width: 0.14, height: 0.17), info: "Body hair might also grow on the belly and chest. Some people are less hairy, some people are more!")
    ])
]

let InnerBodyParts: [BodyPart] = [
    BodyPart(name: "Ovaries", stages: [
        StageData(area: CGRect(x: 0.0, y: 0.35, width: 0.10, height: 0.12), info: "All the eggs, called ovules, are stored here, but they are not used yet."),
        StageData(area: CGRect(x: 0.0, y: 0.38, width: 0.10, height: 0.12), info: "During puberty, they start to release substances called hormones, which cause changes in your body. They also release an egg or more to the utherus around once every month."),
        StageData(area: CGRect(x: 0.0, y: 0.36, width: 0.10, height: 0.14), info:"Around once every month, an egg or more are released into the uterus.")
    ]),
    BodyPart(name: "Ovaries2", stages: [
        StageData(area: CGRect(x: 0.35, y: 0.35, width: 0.10, height: 0.12), info: "STage 1"),
        StageData(area: CGRect(x: 0.37, y: 0.38, width: 0.10, height: 0.12), info: "Stage 2"),
        StageData(area: CGRect(x: 0.40, y: 0.36, width: 0.10, height: 0.14), info:"Stage 3 Head info")
    ]),
    BodyPart(name: "Falopian tubes", stages: [
        StageData(area: CGRect(x: 0.04, y: 0.25, width: 0.16, height: 0.14), info: ""),
        StageData(area: CGRect(x: 0.04, y: 0.25, width: 0.16, height: 0.12), info: "Stage 2"),
        StageData(area: CGRect(x: 0.04, y: 0.21, width: 0.18, height: 0.12), info:"Stage 3 Head info")
    ]),
    BodyPart(name: "Falopian tubes2", stages: [
        StageData(area: CGRect(x: 0.27, y: 0.25, width: 0.16, height: 0.14), info: ""),
        StageData(area: CGRect(x: 0.29, y: 0.25, width: 0.16, height: 0.12), info: "Stage 2"),
        StageData(area: CGRect(x: 0.31, y: 0.21, width: 0.18, height: 0.12), info:"Stage 3 Head info")
    ]),
    BodyPart(name: "Vagina", stages: [
        StageData(area: CGRect(x: 0.20, y: 0.66, width: 0.09, height: 0.2), info: "Entrance from the vulva into the uterus."),
        StageData(area: CGRect(x: 0.20, y: 0.68, width: 0.09, height: 0.2), info: "Menstrual blood and a slimy substance called vaginal discharge leave the body through here."),
        StageData(area: CGRect(x: 0.20, y: 0.71, width: 0.09, height: 0.2), info: "During childbirth, children exit through here.")
    ]),
    BodyPart(name: "Uterus", stages: [
        StageData(area: CGRect(x: 0.185, y: 0.30, width: 0.1, height: 0.22), info: "This is where babies might grow someday."),
        StageData(area: CGRect(x: 0.185, y: 0.30, width: 0.11, height: 0.26), info: "It is different from the stomach but it is near the tummy! It has a lining that is shed each period."),
        StageData(area: CGRect(x: 0.185, y: 0.30, width: 0.11, height: 0.23), info:"This is where babies might grow someday if an egg and a seed called a sperm get together in here.")
    ]),
    BodyPart(name: "Cervix", stages: [
        StageData(area: CGRect(x: 0.22, y: 0.51, width: 0.065, height: 0.13), info: "Lower part of the uterus that connects it with the vagina."),
        StageData(area: CGRect(x: 0.21, y: 0.57, width: 0.065, height: 0.12), info: "Lower part of the uterus that connects it with the vagina."),
        StageData(area: CGRect(x: 0.21, y: 0.58, width: 0.065, height: 0.12), info:"Lower part of the uterus that connects it with the vagina.")
    ]),

]



struct System: View {
    @State private var sliderValue: Double = 0.0
    @State private var showCard = false
    @State private var debugMode = false
    @State private var InnerSystemView = false
    @State private var showLargeCard = false
    
    // Data for the active card
    @State private var selectedCardTitle: String = ""
    @State private var selectedCardInfo: String = ""

    var body: some View {
        // 1. Root ZStack for the Background
        ZStack {
            Color(red: 1.0, green: 0.9, blue: 0.95)
                .ignoresSafeArea()

            VStack(alignment: .leading, spacing: 10) {
                
                // 2. Left-aligned Title
                HStack {
                    Text("Explore by tapping")
                        .font(.system(size: 55, weight: .black, design: .rounded))
                        .foregroundColor(.black)
                    Spacer()
                    
                    if !InnerSystemView{
                        
                        MyButton(text: "Look at her internal reproductive system!", color: Color(red: 0.5, green:0.3, blue: 0.4)) {
                        }
                        .disabled(true)
                        .onTapGesture {
                            InnerSystemView.toggle()
                        }
                    } else {
                        MyButton(text: "Look at her whole body", color: Color(red: 0.5, green:0.3, blue: 0.4)) {
                        }
                        .disabled(true)
                        .onTapGesture {
                            InnerSystemView.toggle()
                        }
                    }
                    
                    Spacer()
                    
                    NavigationLink(destination: ContentView()){
                        MyButton(text: nil, color: Color(red: 0.3, green:0.5, blue: 0.5)) {}
                            .disabled(true)
                    }
                        
                }
                .padding(.horizontal)

                GeometryReader { geometry in
                    ZStack {
                        // The interactive image
                        currentImage
                            .resizable()
                            .scaledToFit()
                            .contentShape(Rectangle())
                            .onTapGesture { location in
                                handleTap(at: location, in: geometry.size)
                            }
                            // 3. Debug Overlay (Attached to image so it doesn't move it)
                            .overlay(
                                Group {
                                    if debugMode {
                                        debugOverlay(for: geometry.size)
                                    }
                                }
                            )
                        
                        // Information Card
                        if showCard {
                            CardSmall(title: selectedCardTitle, text: selectedCardInfo) {
                                withAnimation { showCard = false }
                            }
                            .transition(.opacity.combined(with: .scale))
                            .zIndex(3)
                        }
                    }
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                }

                // Slider Section
                sliderSection
                    .padding(.bottom, 20)
            }
            .padding()

            if showLargeCard {
                Color.black.opacity(0.4) // Dim the background
                    .ignoresSafeArea()
                    .onTapGesture { showLargeCard = false } // Close on tap outside
                
                if !InnerSystemView {
                    CardLarge(title: "Puberty", text: "Just like fruits ripen, humans mature through a process called puberty to reach adulthood. It is because of the changes in puberty that adults can have babies.") {
                        withAnimation(.spring()) {
                            showLargeCard = false
                        }
                    }
                    .transition(.scale.combined(with: .opacity))
                    .zIndex(10)
                } else {
                    CardLarge(title: "Menstrual cycle", text: "During puberty, these parts of the body grow and start having lots of activities. This leads to menstruation, when the lining of the uterus is let out of the body around once every month.") {
                        withAnimation(.spring()) {
                            showLargeCard = false
                        }
                    }
                    
                }
            }
        }
        .animation(.easeInOut, value: currentStageIndex)
        .onChange(of: currentStageIndex) { oldStage, newStage in
            if newStage == 1 {
                withAnimation(.spring()) {
                    showLargeCard = true
                }
            }
        }
    }
    

    // MARK: - Logic Helpers
    
    private var currentStageIndex: Int {
        if sliderValue < 0.33 { return 0 }
        if sliderValue < 0.66 { return 1 }
        return 2
    }

    private var currentImage: Image {
        let OuterNames = ["Girl", "Girl2", "Girl3"]
        let InnerNames = ["FemRep", "FemRep2", "FemRep3"]
        
        if !InnerSystemView {
            return Image(OuterNames[currentStageIndex])
        } else {
            return Image(InnerNames[currentStageIndex])
        }
    }

    private func handleTap(at location: CGPoint, in size: CGSize) {
        let xP = location.x / size.width
        let yP = location.y / size.height
        
        print("Tap: x \(String(format: "%.2f", xP)), y \(String(format: "%.2f", yP))")
        
        if !InnerSystemView{
            for part in bodyParts {
                let stageData = part.stages[currentStageIndex]
                if stageData.area.contains(CGPoint(x: xP, y: yP)) {
                    // Activate the card with the specific stage info
                    selectedCardTitle = part.name
                    selectedCardInfo = stageData.info
                    withAnimation {
                        showCard = true
                    }
                    return
                }
            }
        } else{
            for part in InnerBodyParts {
                let stageData = part.stages[currentStageIndex]
                if stageData.area.contains(CGPoint(x: xP, y: yP)) {
                    // Activate the card with the specific stage info
                    selectedCardTitle = part.name
                    selectedCardInfo = stageData.info
                    withAnimation {
                        showCard = true
                    }
                    return
                }
            }
            
        }
        
    }
    

    private var sliderSection: some View {
        VStack {
            Text("Stage \(currentStageIndex + 1)")
                .font(.headline)
                .foregroundColor(.black)
            Slider(value: $sliderValue, in: 0...1)
                .accentColor(Color(red: 0.5, green:0.3, blue: 0.4))
        }
        .padding()
        .background(Color.black.opacity(0.2)) // Semi-transparent dark bg for slider
        .cornerRadius(12)
    }

    @ViewBuilder
    private func debugOverlay(for size: CGSize) -> some View {
        ZStack {
            
            if !InnerSystemView{
                ForEach(bodyParts, id: \.name) { part in
                    let area = part.stages[currentStageIndex].area
                    Rectangle()
                        .stroke(Color.yellow, lineWidth: 2) // Changed to yellow for visibility on red
                        .background(Color.yellow.opacity(0.1))
                        .frame(
                            width: area.width * size.width,
                            height: area.height * size.height
                        )
                        .position(
                            x: (area.origin.x + area.width/2) * size.width,
                            y: (area.origin.y + area.height/2) * size.height
                        )
                }
            } else {
                ForEach(InnerBodyParts, id: \.name) { part in
                    let area = part.stages[currentStageIndex].area
                    Rectangle()
                        .stroke(Color.yellow, lineWidth: 2) // Changed to yellow for visibility on red
                        .background(Color.yellow.opacity(0.1))
                        .frame(
                            width: area.width * size.width,
                            height: area.height * size.height
                        )
                        .position(
                            x: (area.origin.x + area.width/2) * size.width,
                            y: (area.origin.y + area.height/2) * size.height
                        )
                }

            }
            
        }
        .ignoresSafeArea()
        .allowsHitTesting(false) // Ensures red boxes don't block the tap gesture
    }
}
#Preview {
    System()
}

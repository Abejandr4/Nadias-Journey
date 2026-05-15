import SwiftUI

struct OrientationView<Content: View>: View {
    let content: Content
    @State private var userDismissedWarning = false

    init(@ViewBuilder content: () -> Content) {
        self.content = content()
    }

    var body: some View {
        GeometryReader { geo in
            let isPortrait = geo.size.height > geo.size.width
            
            let showBlock = isPortrait && !userDismissedWarning

            if #available(iOS 17.0, *) {
                ZStack {
                    content
                        .blur(radius: showBlock ? 8 : 0)
                        .animation(.easeInOut, value: showBlock)
                    
                    if showBlock {
                        Color.black.opacity(0.4)
                            .ignoresSafeArea()
                            .transition(.opacity)
                        
                        VStack(spacing: 24) {
                            Text("This app works best in landscape mode.")
                                .multilineTextAlignment(.center)
                                .font(.system(size: 80, weight: .bold, design: .rounded))
                            
                            Button(action: {
                                withAnimation {
                                    userDismissedWarning = true
                                }
                            }) {
                                Text("OK, I understand")
                                    .font(.system(size: 60, design: .rounded))
                                    .foregroundColor(.white)
                                    .padding()
                                    .frame(maxWidth: .infinity)
                                    .background(Color.blue)
                                    .cornerRadius(12)
                            }
                        }
                        .padding(40)
                        .background(.ultraThinMaterial)
                        .cornerRadius(24)
                        .shadow(radius: 24)
                        .padding(40)
                        .transition(.scale.combined(with: .opacity))
                    }
                }
                //Turns warning off if user rotates to landscape
                .onChange(of: isPortrait) { oldValue, newValue in
                    if oldValue != newValue, newValue == false {
                        userDismissedWarning = false
                    }
                }
                .navigationBarBackButtonHidden(true)
                .toolbar(.hidden, for: .navigationBar)
            } else {
                // Fallback on earlier versions
            }
        }
    }
}

struct ContentView: View {
    @AppStorage("hasStartedOnce") private var hasStartedOnce = false
    
    @State private var animateStart = false

    
    var body: some View {
        OrientationView {
            NavigationStack {
                ZStack {
                    Color(red: 0.98, green: 0.97, blue: 0.92)
                        .ignoresSafeArea()
                    
                    VStack {
                        Text("Learn about the female reproductive system!")
                            .font(.system(size: 60, weight: .bold, design: .rounded))
                            .foregroundStyle(Color(red: 0.5, green:0.3, blue: 0.4))
                            .multilineTextAlignment(.center)

                        HStack {
                            Image("NadiaIntro")
                                .resizable()
                                .frame(height: 700)
                                .scaledToFit()
                                .padding(.horizontal, 40)
                            
                            VStack(spacing: 40) {
                                NavigationLink(destination: BookView()) {
                                    MyButton(text: "START", color: Color(red: 0.8, green: 0.3, blue: 0.3)) { }
                                        .disabled(true)
                                }
                                .simultaneousGesture(TapGesture().onEnded {
                                    hasStartedOnce = true
                                })
                                .scaleEffect(animateStart ? 1.05 : 1.0)
                                .offset(y: animateStart ? -5 : 0)
                                .onAppear {
                                    withAnimation(.easeInOut(duration: 0.8).repeatForever(autoreverses: true)) {
                                        animateStart = true
                                    }
                                }
                                
                                NavigationLink(destination: GlossaryView()) {
                                    MyButton(text: "Word bank", color: Color(red: 0.3, green: 0.5, blue: 0.6)) { }
                                        .disabled(true)
                                }
                                
                                //Button shows up after user has clicked the Start button
                                if hasStartedOnce {
                                    NavigationLink(destination: System()) {
                                        MyButton(text: "Explore the reproductive system", color: Color(red: 0.6, green: 0.4, blue: 0.6)) { }
                                            .disabled(true)
                                    }
                                    .transition(.move(edge: .bottom).combined(with: .opacity))
                                }
                            }
                            .padding(30)
                        }
                        .padding(EdgeInsets(top: 40, leading: 0, bottom: 40, trailing: 0))
                        
                        NavigationLink(destination: ResourcesView()) {
                            Text("More resources!")
                                .font(.system(size: 40, weight: .bold, design: .rounded))
                                .underline()
                                .foregroundStyle(Color(red:0.6, green: 0.8, blue: 0.7))
                        }
                    }
                    .padding(.bottom, 30)
                }
                
            }
        }
    }
}

#Preview {
    ContentView()
}

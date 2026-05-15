import SwiftUI

struct DictionaryWord: Decodable, Identifiable {
    var id: String { word }
    let word: String
    let definition: String
}


let GlossaryWords: [DictionaryWord] = [
    DictionaryWord(word: "Puberty", definition: "Process through which humans sexually mature."),
    DictionaryWord(word: "Menstruation", definition: "The monthly shedding of the lining of the uterus."),
    DictionaryWord(word: "Hormones", definition: "Chemical substances that send signals to the body about what to do."),
    DictionaryWord(word: "Uterus", definition: "The organ where a fetus develops during pregnancy. It sheds its lining every month if there is no fetus."),
    DictionaryWord(word: "Ovaries", definition: "The organs where the ovules are stored. They also produce hormones."),
    DictionaryWord(word: "Cervix", definition: "The passage between the uterus and the vagina."),
    DictionaryWord(word: "Vagina", definition: "The passage between the outside of the body and the interal reproductive system."),
    DictionaryWord(word: "Ovule", definition: "The egg needed to form a fetus, which will turn into a baby."),
    DictionaryWord(word: "Sperm", definition: "The seed needed to form a fetus, which will turn into a baby.")
]

struct WordView: View {
    let name: String
    let definition: String
    
    let accentRed = Color(red: 1.0, green: 0.4, blue: 0.5)
    
    var body: some View {
        VStack(alignment: .leading) {
            HStack {
                Text(name)
                    .font(.system(size: 60, weight: .bold, design: .rounded))
                    .foregroundStyle(accentRed)
                Spacer()
            }
            .padding(.horizontal)
            
            HStack {
                Text(definition)
                    .font(.system(size: 35, weight: .medium, design: .rounded))
                    .foregroundStyle(accentRed)
                Spacer()
            }
            .padding(.horizontal)
            
            Rectangle()
                .frame(height: 2)
                .foregroundStyle(accentRed.opacity(0.2))
                .padding(.horizontal, 40)
                .padding(.vertical, 20)
        }
    }
}

struct GlossaryView: View {
    let brightBeige = Color(red: 0.98, green: 0.97, blue: 0.92)
    let accentPurple = Color(red: 0.5, green:0.3, blue: 0.4)

    var sortedWords: [DictionaryWord] {
        // Replace 'GlossaryWords' with your actual data source name
        GlossaryWords.sorted { $0.word.lowercased() < $1.word.lowercased() }
    }

    var body: some View {
        ZStack {
            brightBeige
                .ignoresSafeArea()
            
            VStack{
                Text("Scroll to see all the words in the bank!")
                    .font(.system(size: 60, weight: .bold, design: .rounded))
                    .foregroundStyle(accentPurple)
                    .padding(.top, 40)
                
                ScrollView {
                    LazyVStack(spacing: 20) {
                        // 2. Use the sorted array here instead of the raw one
                        ForEach(sortedWords) { item in
                            WordView(name: item.word, definition: item.definition)
                        }
                    }
                    .padding(.top, 20)
                }
            }
        }
        .ignoresSafeArea()
    }
}

#Preview {
    GlossaryView()
}

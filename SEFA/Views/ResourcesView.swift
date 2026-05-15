import SwiftUI

struct Resource: Identifiable {
    let id = UUID() // Makes it easier to use in a ForEach
    let title: String
    let source: String
}

let sources: [Resource] = [
    Resource(title: "Keynotes in hysteroscopy", source: "Deshmukh, S., & Manchanda, R. (2019). Keynotes in hysteroscopy. CBS Publishers & Distributors Pvt Limited, India."),
    Resource(title: "Normal Breast Development and Changes", source: "Johns Hopkins Medicine. (n.d.). Normal Breast Development and Changes. https://www.hopkinsmedicine.org/health/conditions-and-diseases/normal-breast-development-and-changes"),
    Resource(title: "Normal and abnormal puberty", source: "Krishna, K. B., & Witchel, S. F. (2024, April 9). Normal and abnormal puberty. Endotext - NCBI Bookshelf. https://www.ncbi.nlm.nih.gov/books/NBK279024/"),
    Resource(title: "Physical changes in puberty", source: "Raising Children Network. (2024, May 22). Physical changes in puberty. https://raisingchildren.net.au/pre-teens/development/puberty-sexual-development/physical-changes-in-puberty"),
    Resource(title: "Puberty in children", source: "The Sydney Children’s Hospitals Network. (2025, November 26). Puberty in children (5-12 years). https://www.schn.health.nsw.gov.au/kids-health-hub/growth-and-development/children/puberty")
]

struct ResourcesView: View {
    let brightBeige = Color(red: 0.98, green: 0.97, blue: 0.92)
    let accentPurple = Color(red: 0.5, green: 0.3, blue: 0.4)
    let accentRed = Color(red: 1.0, green: 0.4, blue: 0.5)
    
    var body: some View {
        ZStack {
            brightBeige
                .ignoresSafeArea()
            
            VStack(alignment: .leading, spacing: 20) {
                Text("All the information presented on this app comes from these books and websites.")
                    .font(.system(size: 60, weight: .bold, design: .rounded))
                    .foregroundStyle(accentPurple)
                    .padding(.horizontal)
                
                ScrollView {
                    VStack(spacing: 15) {
                        ForEach(sources) { item in

                            DisclosureGroup {
                                Text(item.source)
                                    .font(.system(size: 40, weight: .medium, design: .serif))
                                    .foregroundStyle(accentPurple)
                                    .frame(maxWidth: .infinity, alignment: .leading)
                                    .padding(20)
                            } label: {
                                Text(item.title)
                                    .font(.system(size: 55, weight: .bold, design: .rounded))
                                    .foregroundStyle(accentRed)
                            }
                            .accentColor(accentRed) // Colors the arrow
                            .padding()
                            .background(Color.white.opacity(0.5)) // Light card effect
                            .cornerRadius(12)
                        }
                    }
                    .padding(30)
                }
            }
            .padding(30)
        }
    }
}

#Preview {
    ResourcesView()
}

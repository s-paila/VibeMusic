import SwiftUI

struct ContentView: View {
    @State private var mood: String = ""
    @State private var recommendation: String = ""

    var body: some View {
        VStack(spacing: 20) {
            Text("Mood-to-Music Recommender")
                .font(.largeTitle)
                .bold()

            TextField("How are you feeling?", text: $mood)
                .textFieldStyle(RoundedBorderTextFieldStyle())
                .padding()

            Button("Get Recommendation") {
                recommendation = getMusicRecommendation(for: mood)
            }
            .padding()
            .buttonStyle(.borderedProminent)

            Text(recommendation)
                .font(.title3)
                .padding()
                .multilineTextAlignment(.center)

            Spacer()
        }
        .padding()
    }

    func getMusicRecommendation(for mood: String) -> String {
        let moodLower = mood.lowercased()

        if moodLower.contains("happy") || moodLower.contains("excited") {
            return "Try upbeat pop! Suggested artists: Dua Lipa, Calvin Harris, Doja Cat."
        }
        if moodLower.contains("sad") || moodLower.contains("down") {
            return "Try mellow indie or soft piano. Artists: Novo Amor, Billie Eilish, Joji."
        }
        if moodLower.contains("angry") || moodLower.contains("mad") {
            return "Rock or high-energy hip-hop could help release tension. Artists: Linkin Park, Kendrick Lamar."
        }
        if moodLower.contains("tired") || moodLower.contains("calm") || moodLower.contains("relaxed") {
            return "Lo-fi or chill beats might be perfect. Artists: Jinsang, Idealism, Nujabes."
        }
        if moodLower.contains("focused") || moodLower.contains("studying") {
            return "Try deep focus electronic. Artists: Tycho, ODESZA (instrumentals)."
        }

        return "Try exploring new genres! Maybe jazz, R&B, or alternative?"
    }
}

struct ContentView_Previews: PreviewProvider {
    static var previews: some View {
        ContentView()
    }
}


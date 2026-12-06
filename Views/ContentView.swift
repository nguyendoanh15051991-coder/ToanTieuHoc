import SwiftUI

struct ContentView: View {
    let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    // Header chào mừng
                    HStack {
                        VStack(alignment: .leading, spacing: 6) {
                            Text("Bé Vui Học Toán 🎒")
                                .font(.largeTitle)
                                .fontWeight(.heavy)
                                .foregroundColor(.primary)
                            Text("Chọn một chủ đề bên dưới để bắt đầu nhé!")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }
                        Spacer()
                    }
                    .padding(.horizontal)
                    
                    // Lưới các chủ đề
                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(MathTopicType.allCases) { topic in
                            NavigationLink(destination: GameView(topic: topic)) {
                                TopicCard(topic: topic)
                            }
                        }
                    }
                    .padding(.horizontal)
                }
                .padding(.vertical)
            }
            .background(Color(.systemGroupedBackground))
        }
    }
}

struct TopicCard: View {
    let topic: MathTopicType
    
    var body: some View {
        VStack(spacing: 12) {
            Text(topic.icon)
                .font(.system(size: 48))
                .padding(12)
                .background(topic.color.opacity(0.15))
                .clipShape(Circle())
            
            Text(topic.rawValue)
                .font(.headline)
                .fontWeight(.bold)
                .foregroundColor(.primary)
                .multilineTextAlignment(.center)
            
            Text(topic.subtitle)
                .font(.caption)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .lineLimit(2)
        }
        .frame(maxWidth: .infinity, minHeight: 170)
        .padding()
        .background(Color(.systemBackground))
        .cornerRadius(20)
        .shadow(color: Color.black.opacity(0.06), radius: 8, x: 0, y: 4)
    }
}

#Preview {
    ContentView()
}

import SwiftUI

struct GameView: View {
    @StateObject private var viewModel: GameViewModel
    @Environment(\.dismiss) var dismiss
    
    init(topic: MathTopicType) {
        _viewModel = StateObject(wrappedValue: GameViewModel(topic: topic))
    }
    
    var body: some View {
        VStack(spacing: 24) {
            // Thanh điểm số
            HStack {
                Text("Câu \(viewModel.questionCount)")
                    .font(.headline)
                    .padding(.horizontal, 14)
                    .padding(.vertical, 8)
                    .background(Color.blue.opacity(0.15))
                    .foregroundColor(.blue)
                    .cornerRadius(12)
                
                Spacer()
                
                HStack(spacing: 6) {
                    Text("⭐️")
                    Text("\(viewModel.score)")
                        .font(.title3)
                        .fontWeight(.bold)
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(Color.orange.opacity(0.15))
                .foregroundColor(.orange)
                .cornerRadius(12)
            }
            .padding(.horizontal)
            
            // Câu hỏi
            Text(viewModel.currentQuestion.prompt)
                .font(.title2)
                .fontWeight(.bold)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            // Khu vực hiển thị trực quan
            VStack(spacing: 16) {
                if let split = viewModel.currentQuestion.splitData {
                    // Sơ đồ tách gộp hình cây
                    SplitMergeDiagram(total: split.total, part1: split.part1, part2: split.part2, color: viewModel.topic.color)
                } else {
                    Text(viewModel.currentQuestion.visualItems)
                        .font(.system(size: 36, weight: .bold, design: .rounded))
                        .multilineTextAlignment(.center)
                        .lineSpacing(12)
                        .padding()
                }
            }
            .frame(maxWidth: .infinity, minHeight: 200)
            .background(Color(.systemBackground))
            .cornerRadius(24)
            .shadow(color: .black.opacity(0.05), radius: 10)
            .padding(.horizontal)
            
            // Các nút đáp án
            let gridCols = viewModel.currentQuestion.options.count == 3
                ? [GridItem(.flexible()), GridItem(.flexible()), GridItem(.flexible())]
                : [GridItem(.flexible()), GridItem(.flexible())]
            
            LazyVGrid(columns: gridCols, spacing: 16) {
                ForEach(viewModel.currentQuestion.options, id: \.self) { option in
                    Button(action: {
                        withAnimation(.spring()) {
                            viewModel.checkAnswer(option)
                        }
                    }) {
                        Text(option)
                            .font(.system(size: 32, weight: .heavy, design: .rounded))
                            .frame(maxWidth: .infinity, minHeight: 75)
                            .background(buttonColor(for: option))
                            .foregroundColor(.white)
                            .cornerRadius(18)
                            .shadow(radius: 3)
                    }
                    .disabled(viewModel.selectedAnswer != nil)
                }
            }
            .padding(.horizontal)
            
            // Thông báo kết quả & Nút tiếp theo
            if let isCorrect = viewModel.isCorrect {
                VStack(spacing: 12) {
                    Text(isCorrect ? "🎉 Hoan hô! Bé giỏi quá!" : "😅 Chưa đúng rồi, đáp án là \(viewModel.currentQuestion.correctAnswer)")
                        .font(.headline)
                        .foregroundColor(isCorrect ? .green : .red)
                    
                    Button(action: {
                        withAnimation {
                            viewModel.generateQuestion()
                        }
                    }) {
                        Text("Câu tiếp theo ➡️")
                            .font(.headline)
                            .foregroundColor(.white)
                            .padding(.horizontal, 32)
                            .padding(.vertical, 14)
                            .background(Color.blue)
                            .cornerRadius(16)
                    }
                }
                .transition(.scale)
            }
            
            Spacer()
        }
        .padding(.top)
        .background(Color(.systemGroupedBackground))
        .navigationTitle(viewModel.topic.rawValue)
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private func buttonColor(for option: String) -> Color {
        guard let selected = viewModel.selectedAnswer else {
            return viewModel.topic.color
        }
        if option == viewModel.currentQuestion.correctAnswer {
            return .green
        }
        if option == selected {
            return .red
        }
        return .gray.opacity(0.4)
    }
}

// Giao diện sơ đồ tách gộp chuẩn chương trình tiền tiểu học
struct SplitMergeDiagram: View {
    let total: String
    let part1: String
    let part2: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 12) {
            // Ô Tổng ở trên
            NumberBubble(text: total, color: color, isQuestion: total == "?")
            
            // Hai nhánh nối
            HStack(spacing: 60) {
                Rectangle()
                    .fill(color.opacity(0.5))
                    .frame(width: 4, height: 35)
                    .rotationEffect(.degrees(25))
                Rectangle()
                    .fill(color.opacity(0.5))
                    .frame(width: 4, height: 35)
                    .rotationEffect(.degrees(-25))
            }
            
            // Hai ô Thành phần ở dưới
            HStack(spacing: 50) {
                NumberBubble(text: part1, color: color, isQuestion: part1 == "?")
                NumberBubble(text: part2, color: color, isQuestion: part2 == "?")
            }
        }
        .padding()
    }
}

struct NumberBubble: View {
    let text: String
    let color: Color
    let isQuestion: Bool
    
    var body: some View {
        Text(text)
            .font(.system(size: 32, weight: .bold, design: .rounded))
            .frame(width: 70, height: 70)
            .background(isQuestion ? Color.yellow.opacity(0.3) : color.opacity(0.15))
            .foregroundColor(isQuestion ? .orange : color)
            .overlay(
                Circle()
                    .stroke(isQuestion ? Color.orange : color, lineWidth: 3)
            )
            .clipShape(Circle())
    }
}

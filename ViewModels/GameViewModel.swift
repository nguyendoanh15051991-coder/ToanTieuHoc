import Foundation
import AVFoundation

class GameViewModel: ObservableObject {
    @Published var currentQuestion: MathQuestion!
    @Published var score: Int = 0
    @Published var questionCount: Int = 0
    @Published var selectedAnswer: String? = nil
    @Published var isCorrect: Bool? = nil
    
    let topic: MathTopicType
    private let emojis = ["🍎", "🍌", "🍓", "🚗", "🐶", "🐱", "⭐️", "🎈", "⚽️", "🍩"]
    
    init(topic: MathTopicType) {
        self.topic = topic
        generateQuestion()
    }
    
    func generateQuestion() {
        selectedAnswer = nil
        isCorrect = nil
        questionCount += 1
        
        switch topic {
        case .counting:
            currentQuestion = makeCountingQuestion()
        case .splitMerge:
            currentQuestion = makeSplitMergeQuestion()
        case .comparison:
            currentQuestion = makeComparisonQuestion()
        case .beforeAfter:
            currentQuestion = makeBeforeAfterQuestion()
        case .sequence:
            currentQuestion = makeSequenceQuestion()
        case .addition:
            currentQuestion = makeAdditionQuestion()
        case .subtraction:
            currentQuestion = makeSubtractionQuestion()
        }
    }
    
    func checkAnswer(_ answer: String) {
        guard selectedAnswer == nil else { return }
        selectedAnswer = answer
        if answer == currentQuestion.correctAnswer {
            isCorrect = true
            score += 10
            AudioServicesPlaySystemSound(1057) // Âm thanh ting nhẹ
        } else {
            isCorrect = false
            AudioServicesPlaySystemSound(1053) // Âm thanh báo sai
        }
    }
    
    // 1. Đếm số lượng
    private func makeCountingQuestion() -> MathQuestion {
        let count = Int.random(in: 1...10)
        let emoji = emojis.randomElement()!
        let items = String(repeating: emoji + " ", count: count)
        let options = generateNumberOptions(correct: count)
        
        return MathQuestion(
            prompt: "Bé hãy đếm xem có bao nhiêu hình?",
            visualItems: items,
            splitData: nil,
            options: options,
            correctAnswer: "\(count)"
        )
    }
    
    // 2. Tách - Gộp số
    private func makeSplitMergeQuestion() -> MathQuestion {
        let total = Int.random(in: 3...10)
        let part1 = Int.random(in: 1..<total)
        let part2 = total - part1
        let mode = Int.random(in: 0...2) // 0: tìm tổng (gộp), 1: tìm phần 1 (tách), 2: tìm phần 2 (tách)
        
        if mode == 0 {
            return MathQuestion(
                prompt: "Gộp \(part1) và \(part2) được mấy?",
                visualItems: "Gộp hai nhóm lại với nhau",
                splitData: ("?", "\(part1)", "\(part2)"),
                options: generateNumberOptions(correct: total),
                correctAnswer: "\(total)"
            )
        } else if mode == 1 {
            return MathQuestion(
                prompt: "\(total) gồm mấy và \(part2)?",
                visualItems: "Tách \(total) thành hai phần",
                splitData: ("\(total)", "?", "\(part2)"),
                options: generateNumberOptions(correct: part1),
                correctAnswer: "\(part1)"
            )
        } else {
            return MathQuestion(
                prompt: "\(total) gồm \(part1) và mấy?",
                visualItems: "Tách \(total) thành hai phần",
                splitData: ("\(total)", "\(part1)", "?"),
                options: generateNumberOptions(correct: part2),
                correctAnswer: "\(part2)"
            )
        }
    }
    
    // 3. So sánh Lớn - Bé - Bằng
    private func makeComparisonQuestion() -> MathQuestion {
        let a = Int.random(in: 1...10)
        let b = Int.random(in: 1...10)
        let correct = a > b ? ">" : (a < b ? "<" : "=")
        
        return MathQuestion(
            prompt: "Chọn dấu thích hợp vào ô trống",
            visualItems: "\(a)   [ ? ]   \(b)",
            splitData: nil,
            options: [">", "<", "="],
            correctAnswer: correct
        )
    }
    
    // 4. Số liền trước - liền sau
    private func makeBeforeAfterQuestion() -> MathQuestion {
        let base = Int.random(in: 2...9)
        let isBefore = Bool.random()
        let correct = isBefore ? base - 1 : base + 1
        let prompt = isBefore ? "Số liền TRƯỚC của \(base) là số nào?" : "Số liền SAU của \(base) là số nào?"
        let visual = isBefore ? "[ ? ]  ⬅️  \(base)" : "\(base)  ➡️  [ ? ]"
        
        return MathQuestion(
            prompt: prompt,
            visualItems: visual,
            splitData: nil,
            options: generateNumberOptions(correct: correct),
            correctAnswer: "\(correct)"
        )
    }
    
    // 5. Thứ tự dãy số
    private func makeSequenceQuestion() -> MathQuestion {
        let start = Int.random(in: 1...7)
        let ascending = Bool.random()
        var seq = ascending ? [start, start + 1, start + 2, start + 3] : [start + 3, start + 2, start + 1, start]
        let missingIndex = Int.random(in: 0...3)
        let correct = seq[missingIndex]
        
        let displaySeq = seq.enumerated().map { $0.offset == missingIndex ? "?" : "\($0.element)" }.joined(separator: "  -  ")
        
        return MathQuestion(
            prompt: ascending ? "Điền số còn thiếu (Tăng dần)" : "Điền số còn thiếu (Giảm dần)",
            visualItems: displaySeq,
            splitData: nil,
            options: generateNumberOptions(correct: correct),
            correctAnswer: "\(correct)"
        )
    }
    
    // 6. Phép cộng
    private func makeAdditionQuestion() -> MathQuestion {
        let a = Int.random(in: 1...5)
        let b = Int.random(in: 1...5)
        let emoji = emojis.randomElement()!
        let visual = "\(String(repeating: emoji, count: a))  +  \(String(repeating: emoji, count: b))\n\(a) + \(b) = ?"
        
        return MathQuestion(
            prompt: "Bé hãy tính tổng nhé!",
            visualItems: visual,
            splitData: nil,
            options: generateNumberOptions(correct: a + b),
            correctAnswer: "\(a + b)"
        )
    }
    
    // 7. Phép trừ
    private func makeSubtractionQuestion() -> MathQuestion {
        let a = Int.random(in: 3...10)
        let b = Int.random(in: 1..<a)
        let emoji = emojis.randomElement()!
        let visual = "Có \(a) \(emoji), bớt đi \(b) \(emoji)\n\(a) - \(b) = ?"
        
        return MathQuestion(
            prompt: "Còn lại bao nhiêu nhỉ?",
            visualItems: visual,
            splitData: nil,
            options: generateNumberOptions(correct: a - b),
            correctAnswer: "\(a - b)"
        )
    }
    
    // Helper tạo 4 đáp án ngẫu nhiên không trùng nhau
    private func generateNumberOptions(correct: Int) -> [String] {
        var set: Set<Int> = [correct]
        while set.count < 4 {
            let randomNum = Int.random(in: 0...10)
            set.insert(randomNum)
        }
        return Array(set).shuffled().map { "\($0)" }
    }
}

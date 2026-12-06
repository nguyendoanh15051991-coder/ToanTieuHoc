import SwiftUI

enum MathTopicType: String, CaseIterable, Identifiable {
    case counting = "Đếm Số Lượng"
    case splitMerge = "Tách - Gộp Số"
    case comparison = "So Sánh Lớn Bé"
    case beforeAfter = "Số Liền Trước - Sau"
    case sequence = "Thứ Tự Dãy Số"
    case addition = "Phép Cộng Vui"
    case subtraction = "Phép Trừ Vui"
    
    var id: String { self.rawValue }
    
    var icon: String {
        switch self {
        case .counting: return "🍎"
        case .splitMerge: return "🔀"
        case .comparison: return "⚖️"
        case .beforeAfter: return "🚂"
        case .sequence: return "🔢"
        case .addition: return "➕"
        case .subtraction: return "➖"
        }
    }
    
    var color: Color {
        switch self {
        case .counting: return .orange
        case .splitMerge: return .purple
        case .comparison: return .blue
        case .beforeAfter: return .green
        case .sequence: return .teal
        case .addition: return .pink
        case .subtraction: return .indigo
        }
    }
    
    var subtitle: String {
        switch self {
        case .counting: return "Đếm đồ vật từ 1 đến 10"
        case .splitMerge: return "Tách và gộp trong phạm vi 10"
        case .comparison: return "Điền dấu >, <, ="
        case .beforeAfter: return "Tìm số đứng trước hoặc sau"
        case .sequence: return "Điền số còn thiếu vào dãy"
        case .addition: return "Gộp hai nhóm đồ vật"
        case .subtraction: return "Bớt đi một số đồ vật"
        }
    }
}

struct MathQuestion {
    let prompt: String          // Câu hỏi hướng dẫn
    let visualItems: String     // Hình ảnh minh họa (Emoji)
    let splitData: (total: String, part1: String, part2: String)? // Dùng riêng cho sơ đồ tách gộp
    let options: [String]       // 4 đáp án lựa chọn
    let correctAnswer: String   // Đáp án đúng
}

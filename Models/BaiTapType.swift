import SwiftUI

enum BaiTapType: String, CaseIterable, Identifiable {
    case tachGop = "Tách - Gộp Số"
    case soLon = "Tìm Số Lớn Nhất"
    case soBe = "Tìm Số Bé Nhất"
    case truocSau = "Số Trước - Sau"
    
    var id: String { self.rawValue }
    
    var icon: String {
        switch self {
        case .tachGop: return "arrow.triangle.branch"
        case .soLon: return "arrow.up.circle.fill"
        case .soBe: return "arrow.down.circle.fill"
        case .truocSau: return "arrow.left.arrow.right.circle.fill"
        }
    }
    
    var mauSac: Color {
        switch self {
        case .tachGop: return .orange
        case .soLon: return .green
        case .soBe: return .blue
        case .truocSau: return .purple
        }
    }
    
    /// Dạng bài có tuỳ chọn đọc to câu hỏi
    var hoTroDocCauHoi: Bool {
        self == .truocSau
    }
    
    var moTa: String {
        switch self {
        case .tachGop: return "Điền số còn thiếu vào ô trống"
        case .soLon: return "Chọn ra con số lớn nhất"
        case .soBe: return "Chọn ra con số bé nhất"
        case .truocSau: return "Tìm số liền trước hoặc liền sau"
        }
    }
}

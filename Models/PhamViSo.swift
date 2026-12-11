import Foundation

enum PhamViSo: Int, CaseIterable, Identifiable {
    case muoi = 10
    case haiMuoi = 20
    case baMuoi = 30
    
    var id: Int { self.rawValue }
    
    var tenHienThi: String {
        return "Phạm vi \(self.rawValue)"
    }
}

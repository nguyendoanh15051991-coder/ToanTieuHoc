import AVFoundation

/// Đọc lời giải thích bằng giọng tiếng Việt khi bé chọn sai
final class DocGiaiThich {
    private let mayDoc = AVSpeechSynthesizer()

    init() {
        // Vẫn có tiếng khi iPhone đang gạt im lặng
        try? AVAudioSession.sharedInstance().setCategory(.playback)
    }

    func doc(_ noiDung: String) {
        dung() // tránh đọc chồng lên nhau

        let cau = AVSpeechUtterance(string: chuyenThanhLoiNoi(noiDung))
        cau.voice = AVSpeechSynthesisVoice(language: "vi-VN")
        cau.rate = 0.42            // chậm một chút cho bé dễ nghe
        cau.pitchMultiplier = 1.1  // giọng tươi hơn
        mayDoc.speak(cau)
    }

    /// Đọc to câu hỏi (vd: "Điền số liền TRƯỚC của 5 vào ô trống")
    func docCauHoi(_ tieuDe: String) {
        // Chữ in hoa dễ bị máy đọc từng chữ cái, nên đổi sang chữ thường
        let loiNoi = tieuDe
            .lowercased()
            .replacingOccurrences(of: ":", with: "")
            .replacingOccurrences(of: "(", with: ", ")
            .replacingOccurrences(of: ")", with: "")
        doc(loiNoi)
    }

    func dung() {
        mayDoc.stopSpeaking(at: .immediate)
    }

    /// Đổi ký hiệu toán thành chữ để máy đọc đúng
    private func chuyenThanhLoiNoi(_ noiDung: String) -> String {
        noiDung
            .replacingOccurrences(of: " < ", with: ", ")
            .replacingOccurrences(of: " + ", with: " cộng ")
            .replacingOccurrences(of: " = ", with: " bằng ")
    }
}

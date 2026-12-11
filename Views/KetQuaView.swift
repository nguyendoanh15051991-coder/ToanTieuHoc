import SwiftUI

struct KetQuaView: View {
    let soCauDung: Int
    let tongSoCau: Int
    let mauChuDao: Color
    let onLamLai: () -> Void
    let onVeTrangChu: () -> Void
    
    var body: some View {
        VStack(spacing: 24) {
            Spacer()
            
            Text("🎉")
                .font(.system(size: 80))
            
            Text("Bé Giỏi Quá!")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text("Bé làm đúng \(soCauDung) / \(tongSoCau) câu")
                .font(.title2)
                .foregroundColor(.secondary)
            
            VStack(spacing: 14) {
                Button(action: onLamLai) {
                    Text("Chơi lại lượt mới")
                        .font(.title3.bold())
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(mauChuDao)
                        .cornerRadius(16)
                }
                
                Button(action: onVeTrangChu) {
                    Text("Chọn bài khác")
                        .font(.title3.bold())
                        .foregroundColor(mauChuDao)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(mauChuDao.opacity(0.12))
                        .cornerRadius(16)
                }
            }
            .padding(.horizontal, 32)
            .padding(.top, 16)
            
            Spacer()
        }
    }
}

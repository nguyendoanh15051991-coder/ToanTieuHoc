import SwiftUI

struct TrangChuView: View {
    @State private var phamViDaChon: PhamViSo = .muoi
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 16) {
                VStack(alignment: .leading, spacing: 8) {
                    Text("Chọn phạm vi số:")
                        .font(.headline)
                        .foregroundColor(.secondary)
                    
                    Picker("Phạm vi số", selection: $phamViDaChon) {
                        ForEach(PhamViSo.allCases) { phamVi in
                            Text(phamVi.tenHienThi).tag(phamVi)
                        }
                    }
                    .pickerStyle(.segmented)
                }
                .padding(.bottom, 4)
                
                ForEach(BaiTapType.allCases) { loai in
                    NavigationLink(destination: LuyenTapView(loaiBaiTap: loai, phamVi: phamViDaChon)) {
                        HStack(spacing: 16) {
                            Image(systemName: loai.icon)
                                .font(.system(size: 32))
                                .foregroundColor(.white)
                                .frame(width: 68, height: 68)
                                .background(loai.mauSac)
                                .cornerRadius(18)
                            
                            VStack(alignment: .leading, spacing: 6) {
                                Text(loai.rawValue)
                                    .font(.title2)
                                    .fontWeight(.bold)
                                    .foregroundColor(.primary)
                                
                                Text(loai.moTa)
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                            }
                            Spacer()
                            Image(systemName: "chevron.right")
                                .font(.headline)
                                .foregroundColor(.gray)
                        }
                        .padding()
                        .background(Color(.secondarySystemGroupedBackground))
                        .cornerRadius(20)
                        .shadow(color: .black.opacity(0.05), radius: 5, y: 2)
                    }
                }
                Spacer()
            }
            .padding()
            .navigationTitle("Toán Tiểu Học 🎈")
            .background(Color(.systemGroupedBackground))
        }
    }
}

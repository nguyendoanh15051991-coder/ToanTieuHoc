import SwiftUI

struct LuyenTapView: View {
    @StateObject private var viewModel: LuyenTapViewModel
    @Environment(\.dismiss) private var dismiss
    /// Tuỳ chọn tự động đọc câu hỏi (nhớ lại cho lần mở sau)
    @AppStorage("tuDongDocCauHoi") private var tuDongDocCauHoi = false
    
    init(loaiBaiTap: BaiTapType, phamVi: PhamViSo) {
        _viewModel = StateObject(wrappedValue: LuyenTapViewModel(loaiBaiTap: loaiBaiTap, phamVi: phamVi))
    }
    
    var body: some View {
        VStack(spacing: 18) {
            if viewModel.daHoanThanh {
                KetQuaView(
                    soCauDung: viewModel.soCauDung,
                    tongSoCau: viewModel.danhSachCauHoi.count,
                    mauChuDao: viewModel.loaiBaiTap.mauSac,
                    onLamLai: { viewModel.batDauLai() },
                    onVeTrangChu: { dismiss() }
                )
            } else if let cauHoi = viewModel.cauHoiHienTai {
                HStack {
                    Text("Câu \(viewModel.viTriHienTai + 1) / \(viewModel.danhSachCauHoi.count)")
                        .font(.headline)
                    Spacer()
                    Text("Đúng: \(viewModel.soCauDung) ⭐")
                        .font(.headline)
                        .foregroundColor(.orange)
                }
                .padding(.horizontal)
                
                HStack(spacing: 8) {
                    Text(cauHoi.tieuDe)
                        .font(.title3)
                        .fontWeight(.bold)
                        .multilineTextAlignment(.center)
                    
                    if viewModel.loaiBaiTap.hoTroDocCauHoi {
                        Button {
                            viewModel.docCauHoiHienTai()
                        } label: {
                            Image(systemName: "speaker.wave.2.circle.fill")
                                .font(.system(size: 34))
                                .foregroundColor(viewModel.loaiBaiTap.mauSac)
                        }
                        .accessibilityLabel("Đọc câu hỏi")
                    }
                }
                .padding(.horizontal)
                
                if viewModel.loaiBaiTap.hoTroDocCauHoi {
                    Toggle("Tự động đọc câu hỏi", isOn: $tuDongDocCauHoi)
                        .font(.subheadline)
                        .tint(viewModel.loaiBaiTap.mauSac)
                        .padding(.horizontal, 24)
                }
                
                khungTrucQuan(cauHoi: cauHoi)
                    .frame(height: 210)
                    .frame(maxWidth: .infinity)
                    .background(Color(.secondarySystemGroupedBackground))
                    .cornerRadius(20)
                    .padding(.horizontal)
                
                if let daChon = viewModel.dapAnDaChon {
                    if daChon == cauHoi.dapAnDung {
                        HStack(spacing: 8) {
                            Image(systemName: "checkmark.circle.fill")
                                .font(.title2)
                            Text("Chính xác! Giỏi quá!")
                                .font(.headline)
                        }
                        .foregroundColor(.green)
                        .padding(.vertical, 8)
                    } else {
                        VStack(spacing: 6) {
                            HStack(spacing: 6) {
                                Image(systemName: "lightbulb.fill")
                                Text("Chưa đúng rồi! Cùng xem nhé:")
                                    .fontWeight(.bold)
                                
                                Button {
                                    viewModel.ngheLai()
                                } label: {
                                    Image(systemName: "speaker.wave.2.fill")
                                        .font(.title2)
                                        .padding(6)
                                }
                                .accessibilityLabel("Nghe lại")
                            }
                            .foregroundColor(.orange)
                            
                            Text(cauHoi.giaiThich)
                                .font(.subheadline)
                                .multilineTextAlignment(.center)
                                .foregroundColor(.primary)
                        }
                        .padding(12)
                        .frame(maxWidth: .infinity)
                        .background(Color.orange.opacity(0.12))
                        .cornerRadius(14)
                        .padding(.horizontal)
                    }
                }
                
                VStack(spacing: 8) {
                    Text("Chọn đáp án bên dưới:")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    
                    HStack(spacing: 14) {
                        ForEach(cauHoi.dapAnChon, id: \.self) { so in
                            Button {
                                viewModel.chonDapAn(so)
                            } label: {
                                Text("\(so)")
                                    .font(.system(size: 30, weight: .bold, design: .rounded))
                                    .frame(maxWidth: .infinity)
                                    .frame(height: 68)
                                    .background(mauNenNut(so: so, dapAnDung: cauHoi.dapAnDung))
                                    .foregroundColor(mauChuNut(so: so, dapAnDung: cauHoi.dapAnDung))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 12)
                                            .stroke(Color.gray.opacity(0.3), lineWidth: 1.5)
                                    )
                                    .cornerRadius(12)
                            }
                            .disabled(viewModel.dapAnDaChon != nil)
                        }
                    }
                }
                .padding(.horizontal)
                
                if viewModel.dapAnDaChon != nil {
                    Button {
                        viewModel.cauTiepTheo()
                    } label: {
                        Text("Câu tiếp theo ➔")
                            .font(.title3.bold())
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(viewModel.loaiBaiTap.mauSac)
                            .cornerRadius(14)
                    }
                    .padding(.horizontal)
                }
                
                Spacer()
            }
        }
        .padding(.top)
        .navigationTitle("\(viewModel.loaiBaiTap.rawValue) (\(viewModel.phamVi.tenHienThi))")
        .navigationBarTitleDisplayMode(.inline)
        .background(Color(.systemGroupedBackground))
        .onAppear { tuDongDocNeuBat() }
        .onChange(of: viewModel.viTriHienTai) { _ in tuDongDocNeuBat() }
        .onChange(of: tuDongDocCauHoi) { bat in
            if bat { tuDongDocNeuBat() } else { viewModel.dungDoc() }
        }
        .onDisappear { viewModel.dungDoc() }
    }
    
    private func tuDongDocNeuBat() {
        guard tuDongDocCauHoi,
              viewModel.loaiBaiTap.hoTroDocCauHoi,
              !viewModel.daHoanThanh else { return }
        viewModel.docCauHoiHienTai()
    }
    
    @ViewBuilder
    private func khungTrucQuan(cauHoi: CauHoi) -> some View {
        switch cauHoi.noiDung {
        case .soDoTachGop(let tong, let trai, let phai):
            VStack(spacing: 0) {
                oVuong(giaTri: tong, laOTrong: tong == nil, dapAnDung: cauHoi.dapAnDung)
                
                HStack(spacing: 56) {
                    Rectangle()
                        .fill(Color.primary.opacity(0.6))
                        .frame(width: 2.5, height: 34)
                        .rotationEffect(.degrees(28))
                    
                    Rectangle()
                        .fill(Color.primary.opacity(0.6))
                        .frame(width: 2.5, height: 34)
                        .rotationEffect(.degrees(-28))
                }
                
                HStack(spacing: 44) {
                    oVuong(giaTri: trai, laOTrong: trai == nil, dapAnDung: cauHoi.dapAnDung)
                    oVuong(giaTri: phai, laOTrong: phai == nil, dapAnDung: cauHoi.dapAnDung)
                }
            }
            
        case .nhomSo(let danhSachSo):
            HStack(spacing: 12) {
                ForEach(danhSachSo, id: \.self) { so in
                    oVuong(giaTri: so, laOTrong: false, dapAnDung: cauHoi.dapAnDung)
                }
            }
            
        case .dayTruocSau(let truoc, let giua, let sau):
            HStack(spacing: 10) {
                oVuong(giaTri: truoc, laOTrong: truoc == nil, dapAnDung: cauHoi.dapAnDung)
                Rectangle().fill(Color.gray).frame(width: 14, height: 2.5)
                oVuong(giaTri: giua, laOTrong: false, dapAnDung: cauHoi.dapAnDung)
                Rectangle().fill(Color.gray).frame(width: 14, height: 2.5)
                oVuong(giaTri: sau, laOTrong: sau == nil, dapAnDung: cauHoi.dapAnDung)
            }
        }
    }
    
    private func oVuong(giaTri: Int?, laOTrong: Bool, dapAnDung: Int) -> some View {
        let soHienThi: String = {
            if let giaTri = giaTri {
                return "\(giaTri)"
            }
            if let daChon = viewModel.dapAnDaChon {
                return "\(daChon)"
            }
            return ""
        }()
        
        let mauVien: Color = {
            guard laOTrong else { return .primary }
            guard let daChon = viewModel.dapAnDaChon else { return viewModel.loaiBaiTap.mauSac }
            return daChon == dapAnDung ? .green : .red
        }()
        
        let mauNen: Color = {
            guard laOTrong else { return Color(.systemBackground) }
            guard let daChon = viewModel.dapAnDaChon else { return viewModel.loaiBaiTap.mauSac.opacity(0.08) }
            return daChon == dapAnDung ? Color.green.opacity(0.15) : Color.red.opacity(0.15)
        }()
        
        return Text(soHienThi)
            .font(.system(size: 32, weight: .bold, design: .rounded))
            .foregroundColor(laOTrong && viewModel.dapAnDaChon != nil ? mauVien : .primary)
            .frame(width: 66, height: 66)
            .background(mauNen)
            .overlay(
                RoundedRectangle(cornerRadius: 10)
                    .stroke(
                        mauVien,
                        style: StrokeStyle(
                            lineWidth: laOTrong ? 3 : 2,
                            dash: (laOTrong && viewModel.dapAnDaChon == nil) ? [6] : []
                        )
                    )
            )
            .cornerRadius(10)
    }
    
    private func mauNenNut(so: Int, dapAnDung: Int) -> Color {
        guard let daChon = viewModel.dapAnDaChon else {
            return Color(.secondarySystemGroupedBackground)
        }
        if so == dapAnDung { return .green }
        if so == daChon { return .red }
        return Color(.secondarySystemGroupedBackground).opacity(0.5)
    }
    
    private func mauChuNut(so: Int, dapAnDung: Int) -> Color {
        guard viewModel.dapAnDaChon != nil else { return .primary }
        if so == dapAnDung || so == viewModel.dapAnDaChon { return .white }
        return .secondary
    }
}

import Foundation
import SwiftUI

@MainActor
class LuyenTapViewModel: ObservableObject {
    @Published var danhSachCauHoi: [CauHoi] = []
    @Published var viTriHienTai: Int = 0
    @Published var soCauDung: Int = 0
    @Published var dapAnDaChon: Int? = nil
    @Published var daHoanThanh: Bool = false
    
    let loaiBaiTap: BaiTapType
    let phamVi: PhamViSo
    
    init(loaiBaiTap: BaiTapType, phamVi: PhamViSo) {
        self.loaiBaiTap = loaiBaiTap
        self.phamVi = phamVi
        batDauLai()
    }
    
    var cauHoiHienTai: CauHoi? {
        guard viTriHienTai < danhSachCauHoi.count else { return nil }
        return danhSachCauHoi[viTriHienTai]
    }
    
    func batDauLai() {
        danhSachCauHoi = BoSinhCauHoi.taoDanhSachCauHoi(
            loai: loaiBaiTap,
            phamVi: phamVi,
            soLuong: 10
        )
        viTriHienTai = 0
        soCauDung = 0
        dapAnDaChon = nil
        daHoanThanh = false
    }
    
    func chonDapAn(_ so: Int) {
        guard dapAnDaChon == nil, let cauHoi = cauHoiHienTai else { return }
        dapAnDaChon = so
        if so == cauHoi.dapAnDung {
            soCauDung += 1
        }
    }
    
    func cauTiepTheo() {
        if viTriHienTai + 1 < danhSachCauHoi.count {
            viTriHienTai += 1
            dapAnDaChon = nil
        } else {
            daHoanThanh = true
        }
    }
}

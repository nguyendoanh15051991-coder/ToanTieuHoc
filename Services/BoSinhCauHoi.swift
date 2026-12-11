import Foundation

struct BoSinhCauHoi {
    static func taoDanhSachCauHoi(loai: BaiTapType, phamVi: PhamViSo, soLuong: Int = 10) -> [CauHoi] {
        return (0..<soLuong).map { _ in
            switch loai {
            case .tachGop: return taoCauTachGop(maxSo: phamVi.rawValue)
            case .soLon: return taoCauSoLon(maxSo: phamVi.rawValue)
            case .soBe: return taoCauSoBe(maxSo: phamVi.rawValue)
            case .truocSau: return taoCauTruocSau(maxSo: phamVi.rawValue)
            }
        }
    }
    
    private static func taoCauTachGop(maxSo: Int) -> CauHoi {
        let tong = Int.random(in: 2...maxSo)
        let trai = Int.random(in: 1..<tong)
        let phai = tong - trai
        let kieuAn = Int.random(in: 0...2)
        
        switch kieuAn {
        case 0:
            return CauHoi(
                tieuDe: "Điền số thích hợp vào ô trống (Gộp số):",
                noiDung: .soDoTachGop(tong: nil, trai: trai, phai: phai),
                dapAnChon: taoDapAnNhieu(dung: tong, min: 2, max: maxSo),
                dapAnDung: tong,
                giaiThich: "Gộp \(trai) và \(phai) lại ta được \(tong) nhé! (\(trai) + \(phai) = \(tong))"
            )
        case 1:
            return CauHoi(
                tieuDe: "Điền số thích hợp vào ô trống (Tách số):",
                noiDung: .soDoTachGop(tong: tong, trai: nil, phai: phai),
                dapAnChon: taoDapAnNhieu(dung: trai, min: 1, max: maxSo - 1),
                dapAnDung: trai,
                giaiThich: "\(tong) tách ra gồm \(trai) và \(phai) nhé! (vì \(trai) + \(phai) = \(tong))"
            )
        default:
            return CauHoi(
                tieuDe: "Điền số thích hợp vào ô trống (Tách số):",
                noiDung: .soDoTachGop(tong: tong, trai: trai, phai: nil),
                dapAnChon: taoDapAnNhieu(dung: phai, min: 1, max: maxSo - 1),
                dapAnDung: phai,
                giaiThich: "\(tong) tách ra gồm \(trai) và \(phai) nhé! (vì \(trai) + \(phai) = \(tong))"
            )
        }
    }
    
    private static func taoCauSoLon(maxSo: Int) -> CauHoi {
        let boSo = Array((1...maxSo).shuffled().prefix(4))
        let ketQua = boSo.max()!
        let dayTangDan = boSo.sorted().map { "\($0)" }.joined(separator: " < ")
        return CauHoi(
            tieuDe: "Chọn số LỚN NHẤT trong các ô dưới đây:",
            noiDung: .nhomSo(boSo),
            dapAnChon: boSo.shuffled(),
            dapAnDung: ketQua,
            giaiThich: "Khi đếm từ bé đến lớn: \(dayTangDan). Vậy \(ketQua) là số lớn nhất!"
        )
    }
    
    private static func taoCauSoBe(maxSo: Int) -> CauHoi {
        let boSo = Array((1...maxSo).shuffled().prefix(4))
        let ketQua = boSo.min()!
        let dayTangDan = boSo.sorted().map { "\($0)" }.joined(separator: " < ")
        return CauHoi(
            tieuDe: "Chọn số BÉ NHẤT trong các ô dưới đây:",
            noiDung: .nhomSo(boSo),
            dapAnChon: boSo.shuffled(),
            dapAnDung: ketQua,
            giaiThich: "Khi đếm từ bé đến lớn: \(dayTangDan). Vậy \(ketQua) là số bé nhất!"
        )
    }
    
    private static func taoCauTruocSau(maxSo: Int) -> CauHoi {
        let giua = Int.random(in: 2...(maxSo - 1))
        let hoiLienTruoc = Bool.random()
        
        if hoiLienTruoc {
            let dapAn = giua - 1
            return CauHoi(
                tieuDe: "Điền số liền TRƯỚC của \(giua) vào ô trống:",
                noiDung: .dayTruocSau(truoc: nil, giua: giua, sau: giua + 1),
                dapAnChon: taoDapAnNhieu(dung: dapAn, min: 1, max: maxSo),
                dapAnDung: dapAn,
                giaiThich: "Đếm xuôi ta có: \(dapAn), \(giua), \(giua + 1). Số đứng ngay trước \(giua) là \(dapAn)!"
            )
        } else {
            let dapAn = giua + 1
            return CauHoi(
                tieuDe: "Điền số liền SAU của \(giua) vào ô trống:",
                noiDung: .dayTruocSau(truoc: giua - 1, giua: giua, sau: nil),
                dapAnChon: taoDapAnNhieu(dung: dapAn, min: 1, max: maxSo),
                dapAnDung: dapAn,
                giaiThich: "Đếm xuôi ta có: \(giua - 1), \(giua), \(dapAn). Số đứng ngay sau \(giua) là \(dapAn)!"
            )
        }
    }
    
    private static func taoDapAnNhieu(dung: Int, min: Int, max: Int) -> [Int] {
        var tapHop: Set<Int> = [dung]
        while tapHop.count < 4 {
            let soNgauNhien = Int.random(in: min...max)
            tapHop.insert(soNgauNhien)
        }
        return Array(tapHop).shuffled()
    }
}

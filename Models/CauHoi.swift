import Foundation

enum NoiDungHienThi {
    case soDoTachGop(tong: Int?, trai: Int?, phai: Int?)
    case nhomSo([Int])
    case dayTruocSau(truoc: Int?, giua: Int, sau: Int?)
}

struct CauHoi: Identifiable {
    let id = UUID()
    let tieuDe: String
    let noiDung: NoiDungHienThi
    let dapAnChon: [Int]
    let dapAnDung: Int
    let giaiThich: String
}

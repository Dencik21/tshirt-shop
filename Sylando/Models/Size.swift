//
//  Size.swift
//  Sylando
//
//  Created by Denys Ilchenko on 29.04.25.
//


enum Size: String, Identifiable, CaseIterable {
    case xs, s, m, l, xl
    
    var id: String { rawValue }
    
    var title: String {
        switch self {
        case .xs: "XS"
        case .s: "S"
        case .m: "M"
        case .l: "L"
        case .xl: "XL"
        }
    }
}

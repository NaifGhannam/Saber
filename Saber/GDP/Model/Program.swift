//
//  Program.swift
//  Saber
//
//  Created by naif on 13/02/2026.
//

import Foundation
import SwiftUI



struct Program: Identifiable {
    let id = UUID()
    let company: String
    let programName: String
    let status: ProgramStatus
    let logoSystemName: String // استخدم SF Symbols كمثال (بدّلها بصورك لاحقًا)
}

enum ProgramStatus {
    case open
    case closed
    
    var title: String { self == .open ? "مفتوح" : "مغلق" }
    var badgeColor: Color { self == .open ? Color.green.opacity(0.15) : Color.gray.opacity(0.15) }
    var textColor: Color { self == .open ? .green : .gray }
}

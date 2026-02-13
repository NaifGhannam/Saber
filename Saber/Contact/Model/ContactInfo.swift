//
//  ContactInfo.swift
//  Saber
//
//  Created by naif on 13/02/2026.
//

import Foundation

struct ContactInfo {
    let email: String
    let phone: String
    let hours: String
}

enum InquiryType: String, CaseIterable, Identifiable {
    case general = "استفسار عام"
    case support = "دعم فني"
    case partnership = "شراكات"
    case employer = "جهة عمل"
    case other = "أخرى"
    var id: String { rawValue }
}

struct FAQItem: Identifiable {
    let id = UUID()
    let question: String
    let answer: String
}

//
//  ContactViewModel.swift
//  Saber
//
//  Created by naif on 13/02/2026.
//

import Foundation
import Combine

@MainActor
final class ContactViewModel: ObservableObject {

    // Static content
    let info = ContactInfo(
        email: "saber@we.sa",
        phone: "+966 59 411 4373",
        hours: "ساعات العمل\n24 ساعة / 7 أيام"
    )

    let faqs: [FAQItem] = [
        .init(question: "كيف يمكنني إنشاء حساب في منصة صابر؟",
              answer: "من صفحة التسجيل اختر نوع الحساب ثم أدخل البيانات المطلوبة واضغط إنشاء الحساب."),
        .init(question: "هل المنصة مجانية للاستخدام؟",
              answer: "نعم، المنصة مجانية للمستخدمين في الوقت الحالي، وقد توجد خدمات اختيارية مستقبلًا."),
        .init(question: "هل يمكنني التقديم على وظائف من خلال المنصة؟",
              answer: "نعم، يمكنك إنشاء ملفك الشخصي ومتابعة الفرص والتقديم حسب المتاح."),
        .init(question: "كيف يمكنني تحديث معلومات ملفي الشخصي؟",
              answer: "من صفحة الملف الشخصي اختر تعديل ثم حدّث بياناتك واحفظ التغييرات.")
    ]

    // Form state
    @Published var fullName: String = ""
    @Published var email: String = ""
    @Published var inquiryType: InquiryType = .general
    @Published var subject: String = ""
    @Published var message: String = ""

    // UI state
    @Published var expandedFAQ: UUID? = nil

    func toggleFAQ(_ id: UUID) {
        expandedFAQ = (expandedFAQ == id) ? nil : id
    }

    func send() {
        print("Send:", fullName, email, inquiryType.rawValue, subject, message)
    }

    func contactDirectly() {
        print("Contact directly")
    }
}

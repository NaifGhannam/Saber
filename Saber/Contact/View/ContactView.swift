//
//  ContactView.swift
//  Saber
//
//  Created by naif on 13/02/2026.
//


import SwiftUI

struct ContactView: View {

    @StateObject private var vm = ContactViewModel()

    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(spacing: 18) {

                    ContactSectionHeader(title: "نحن هنا للإجابة على استفساراتك ومساعدتك في كل ما تحتاجه. يمكنك التواصل معنا من خلال النموذج أدناه أو عبر وسائل الاتصال المتاحة.")

                    InfoCardsRow(
                        email: vm.info.email,
                        phone: vm.info.phone,
                        hours: vm.info.hours
                    )

                    VStack(spacing: 16) {
                        ExtraChannelsCard()
                        ContactFormCard(vm: vm)
                    }

                    FAQSection(items: vm.faqs, expandedFAQ: $vm.expandedFAQ) { id in
                        withAnimation(.easeInOut(duration: 0.2)) { vm.toggleFAQ(id) }
                    }

                    Button {
                        vm.contactDirectly()
                    } label: {
                        Text("تواصل معنا مباشرة")
                            .font(.subheadline.weight(.semibold))
                            .padding(.horizontal, 18)
                            .padding(.vertical, 12)
                            .background(Color.green)
                            .foregroundStyle(.white)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                    .padding(.bottom, 6)

                }
                .padding(.horizontal, 16)
                .padding(.vertical, 14)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("تواصل معنا")
            .navigationBarTitleDisplayMode(.inline)
        }
        .environment(\.layoutDirection, .rightToLeft)
        .tint(.green)
    }
}

// MARK: - Header
private struct ContactSectionHeader: View {
    let title: String
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            
            
        }
    }
}

// MARK: - Info cards

private struct InfoCardsRow: View {
    let email: String
    let phone: String
    let hours: String

    var body: some View {
        VStack(spacing: 12) {
            HStack(spacing: 12) {
                InfoCard(icon: "envelope.fill", title: "البريد الإلكتروني", value: email)
                InfoCard(icon: "phone.fill", title: "رقم الهاتف", value: phone)
            }
            InfoCard(icon: "clock.fill", title: "ساعات العمل", value: hours)
        }
    }
}

private struct InfoCard: View {
    let icon: String
    let title: String
    let value: String

    var body: some View {
        VStack(spacing: 10) {
            ZStack {
                Circle()
                    .fill(Color.green.opacity(0.12))
                    .frame(width: 44, height: 44)
                Image(systemName: icon)
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(.green)
            }

            Text(title)
                .font(.subheadline.weight(.semibold))

            Text(value)
                .font(.caption)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .lineSpacing(2)
        }
        .padding(14)
        .frame(maxWidth: .infinity)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.systemBackground))
                .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.gray.opacity(0.12), lineWidth: 1))
        )
    }
}

// MARK: - Left card blocks

private struct ExtraChannelsCard: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionHeader(title: "قنوات التواصل الإضافية",
                          subtitle: "بالإضافة إلى نموذج التواصل، يمكنك الوصول إلى فريقنا عبر هذه القنوات.")

            HowWeHelpBox()
            SocialFollowBox()
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.05), radius: 10, x: 0, y: 6)
        )
    }
}

private struct HowWeHelpBox: View {
    private let items = [
        "رد سريع على الاستفسارات خلال وقت قياسي.",
        "دعم لمساعدة الجهات والأفراد على استخدام المنصة.",
        "إرشادات حول بناء الملف والتقديم على الفرص."
    ]

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("كيف نساعدك؟")
                .font(.subheadline.weight(.semibold))

            ForEach(items, id: \.self) { item in
                HStack(alignment: .top, spacing: 8) {
                    Image(systemName: "checkmark.circle.fill")
                        .foregroundStyle(.green)
                        .padding(.top, 2)
                    Text(item)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
        }
        .padding(12)
        .background(Color.green.opacity(0.06))
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.green.opacity(0.18), lineWidth: 1))
    }
}

private struct SocialFollowBox: View {
    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text("تابعنا على وسائل التواصل الاجتماعي")
                .font(.subheadline.weight(.semibold))

            Text("كن جزءًا من مجتمع صابر واطّلع على الأخبار والفعاليات والتحديثات أولًا بأول.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .lineSpacing(2)

            HStack(spacing: 14) {
                SocialIcon(system: "tiktok")
                SocialIcon(system: "xmark") // placeholder
                SocialIcon(system: "camera")
                SocialIcon(system: "play.rectangle")
            }
            .padding(.top, 4)
        }
        .padding(12)
        .background(Color(.systemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 14))
        .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.gray.opacity(0.12), lineWidth: 1))
    }
}

private struct SocialIcon: View {
    let system: String
    var body: some View {
        Button { print("Open \(system)") } label: {
            ZStack {
                Circle()
                    .fill(Color(.systemBackground))
                    .frame(width: 38, height: 38)
                Image(systemName: system)
                    .font(.system(size: 16, weight: .bold))
                    .foregroundStyle(.secondary)
            }
            .overlay(Circle().stroke(Color.gray.opacity(0.12), lineWidth: 1))
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Form card

private struct ContactFormCard: View {
    @ObservedObject var vm: ContactViewModel

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            SectionHeader(title: "أرسل لنا رسالة",
                          subtitle: "نقدّر تواصلك وسنسعى للرد في أقرب وقت ممكن.")

            VStack(spacing: 12) {

                HStack(spacing: 12) {
                    LabeledField(title: "الاسم الكامل") {
                        AppField(placeholder: "أدخل اسمك الكامل", text: $vm.fullName)
                    }
                    LabeledField(title: "البريد الإلكتروني") {
                        AppField(placeholder: "example@domain.com", text: $vm.email, keyboard: .emailAddress)
                    }
                }

                LabeledField(title: "نوع الاستفسار") {
                    Menu {
                        ForEach(InquiryType.allCases) { t in
                            Button(t.rawValue) { vm.inquiryType = t }
                        }
                    } label: {
                        HStack {
                            Text(vm.inquiryType.rawValue)
                                .foregroundStyle(.secondary)
                            Spacer()
                            Image(systemName: "chevron.down")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                        .padding(.horizontal, 14)
                        .padding(.vertical, 14)
                        .background(RoundedRectangle(cornerRadius: 14).fill(Color(.systemBackground)))
                        .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.gray.opacity(0.18), lineWidth: 1))
                    }
                }

                LabeledField(title: "الموضوع") {
                    AppField(placeholder: "أدخل موضوع الرسالة", text: $vm.subject)
                }

                LabeledField(title: "رسالة") {
                    TextEditor(text: $vm.message)
                        .frame(minHeight: 120)
                        .padding(12)
                        .background(RoundedRectangle(cornerRadius: 14).fill(Color(.systemBackground)))
                        .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.gray.opacity(0.18), lineWidth: 1))
                }

                Button {
                    vm.send()
                } label: {
                    Text("إرسال الرسالة")
                        .font(.subheadline.weight(.semibold))
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(Color.green)
                        .foregroundStyle(.white)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
                .padding(.top, 2)
            }
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.05), radius: 10, x: 0, y: 6)
        )
    }
}
 
private struct LabeledField<Content: View>: View {
    let title: String
    @ViewBuilder var content: Content
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title).font(.subheadline.weight(.semibold))
            content
        }
    }
}

private struct AppField: View {
    let placeholder: String
    @Binding var text: String
    var keyboard: UIKeyboardType = .default

    var body: some View {
        TextField(placeholder, text: $text)
            .keyboardType(keyboard)
            .textInputAutocapitalization(.never)
            .disableAutocorrection(true)
            .padding(.horizontal, 14)
            .padding(.vertical, 14)
            .background(Color(.systemBackground))
            .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.gray.opacity(0.18), lineWidth: 1))
    }
}

// MARK: - FAQ

private struct FAQSection: View {
    let items: [FAQItem]
    @Binding var expandedFAQ: UUID?
    let onToggle: (UUID) -> Void

    var body: some View {
        VStack(spacing: 12) {
            VStack(spacing: 8) {
                Text("الأسئلة الشائعة")
                    .font(.title2.bold())
                Text("إليك بعض الإجابات على الأسئلة الأكثر شيوعًا! إذا لم تجد إجابة لسؤالك، يرجى التواصل معنا مباشرة.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
                    .multilineTextAlignment(.center)

                Rectangle()
                    .fill(Color.green)
                    .frame(width: 70, height: 3)
                    .cornerRadius(999)
            }
            .padding(.top, 8)

            VStack(spacing: 12) {
                ForEach(items) { item in
                    FAQCard(
                        question: item.question,
                        answer: item.answer,
                        isExpanded: expandedFAQ == item.id
                    ) {
                        onToggle(item.id)
                    }
                }
            }
        }
        .padding(.top, 6)
    }
}

private struct FAQCard: View {
    let question: String
    let answer: String
    let isExpanded: Bool
    let toggle: () -> Void

    var body: some View {
        Button(action: toggle) {
            VStack(alignment: .leading, spacing: 10) {
                HStack {
                    Text(question)
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.primary)
                    Spacer()
                    Image(systemName: isExpanded ? "chevron.up" : "chevron.down")
                        .font(.caption.weight(.semibold))
                        .foregroundStyle(.secondary)
                }

                if isExpanded {
                    Text(answer)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .lineSpacing(2)
                }
            }
            .padding(14)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color(.systemBackground))
                    .overlay(RoundedRectangle(cornerRadius: 16).stroke(Color.gray.opacity(0.12), lineWidth: 1))
            )
        }
        .buttonStyle(.plain)
    }
}
#Preview("Contact - Light RTL") {
    ContactView()
        .environment(\.layoutDirection, .rightToLeft)
        .preferredColorScheme(.light)
}

#Preview("Contact - Dark RTL") {
    ContactView()
        .environment(\.layoutDirection, .rightToLeft)
        .preferredColorScheme(.dark)
}

//
//  SignupView.swift
//  Saber
//
//  Created by naif on 13/02/2026.
//

import SwiftUI

struct SignupView: View {

    enum AccountType: String, CaseIterable, Identifiable {
        case jobSeeker = "باحث عن عمل"
        case employer  = "صاحب عمل"
        var id: String { rawValue }

        var subtitle: String {
            switch self {
            case .jobSeeker: return "اكتشف توصيات وفرص\nمصممة لك"
            case .employer:  return "انشر الفرص وابحث عن\nالكفاءات المميزة"
            }
        }

        var icon: String {
            switch self {
            case .jobSeeker: return "person.fill"
            case .employer:  return "doc.text.magnifyingglass"
            }
        }
    }

    // MARK: - State

    @State private var accountType: AccountType = .jobSeeker

    // Job seeker fields
    @State private var fullName: String = ""

    // Employer fields
    @State private var repName: String = ""
    @State private var phone: String = ""

    // Common
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var showPassword: Bool = false

    private let emailDomains = ["gmail.com@", "icloud.com@", "hotmail.com@", "outlook.com@"]

    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(
                    colors: [Color.green.opacity(0.10), Color(.systemGroupedBackground)],
                    startPoint: .top,
                    endPoint: .bottom
                )
                .ignoresSafeArea()

                ScrollView(showsIndicators: false) {
                    VStack(spacing: 18) {

                        Card {
                            Header()

                            // نوع الحساب
                            VStack(alignment: .leading, spacing: 12) {
                                SectionTitle("نوع الحساب")
                                HStack(spacing: 12) {
                                    AccountTypeCard(
                                        title: AccountType.employer.rawValue,
                                        subtitle: AccountType.employer.subtitle,
                                        icon: AccountType.employer.icon,
                                        isSelected: accountType == .employer
                                    ) { accountType = .employer }

                                    AccountTypeCard(
                                        title: AccountType.jobSeeker.rawValue,
                                        subtitle: AccountType.jobSeeker.subtitle,
                                        icon: AccountType.jobSeeker.icon,
                                        isSelected: accountType == .jobSeeker
                                    ) { accountType = .jobSeeker }
                                }
                            }
                            .padding(.top, 8)

                            // محتوى متغير حسب نوع الحساب
                            Group {
                                if accountType == .employer {
                                    EmployerPrivacyCard()
                                        .padding(.top, 2)

                                    VStack(alignment: .leading, spacing: 10) {
                                        SectionTitle("اسم ممثل الجهة")
                                        AppTextField(
                                            placeholder: "أدخل اسم ممثل الجهة",
                                            text: $repName
                                        )
                                    }

                                    VStack(alignment: .leading, spacing: 10) {
                                        SectionTitle("رقم الجوال")
                                        AppTextField(
                                            placeholder: "05xxxxxxxx",
                                            text: $phone,
                                            keyboard: .phonePad
                                        )
                                    }
                                } else {
                                    VStack(alignment: .leading, spacing: 10) {
                                        SectionTitle("الاسم الثلاثي")
                                        AppTextField(
                                            placeholder: "أدخل أسماءك الثلاثي بالعربية",
                                            text: $fullName
                                        )
                                    }
                                }
                            }

                            // البريد الإلكتروني (مشترك)
                            VStack(alignment: .leading, spacing: 10) {
                                SectionTitle("البريد الإلكتروني")

                                AppTextField(
                                    placeholder: "name@example.com",
                                    text: $email,
                                    keyboard: .emailAddress
                                )

                                FlowChips(spacing: 10) {
                                    ForEach(emailDomains, id: \.self) { domain in
                                        Chip(domain) { applyDomain(domain) }
                                    }
                                }
                                .padding(.top, 2)
                            }

                            // كلمة المرور (مشترك)
                            VStack(alignment: .leading, spacing: 10) {
                                SectionTitle("كلمة المرور")

                                SignupPasswordField(
                                    placeholder: "••••••••",
                                    password: $password,
                                    isVisible: $showPassword
                                )
                            }

                            // شروط + زر
                            VStack(spacing: 14) {
                                TermsLine()

                                Button {
                                    submit()
                                } label: {
                                    Text("إنشاء الحساب")
                                        .font(.headline)
                                        .frame(maxWidth: .infinity)
                                        .padding(.vertical, 14)
                                        .background(Color.green)
                                        .foregroundStyle(.white)
                                        .clipShape(RoundedRectangle(cornerRadius: 14))
                                        .shadow(color: .black.opacity(0.10), radius: 14, x: 0, y: 10)
                                }
                            }
                            .padding(.top, 8)
                        }

                        BottomLoginBar()
                            .padding(.horizontal, 16)
                    }
                    .padding(.vertical, 18)
                }
                .padding(.horizontal, 16)
            }
            .navigationBarHidden(true)
        }
        .environment(\.layoutDirection, .rightToLeft)
        .tint(.green)
    }

    // MARK: - Actions

    private func applyDomain(_ domain: String) {
        let cleaned = email.replacingOccurrences(of: " ", with: "")
        let local = cleaned.components(separatedBy: "@").first ?? ""
        let dom = domain.replacingOccurrences(of: "@", with: "")

        if local.isEmpty {
            // لو ما كتب اسم قبل @
            email = dom
        } else {
            email = "\(local)@\(dom)"
        }
    }

    private func submit() {
        switch accountType {
        case .jobSeeker:
            print("Signup JobSeeker:", fullName, email, password)
        case .employer:
            print("Signup Employer:", repName, phone, email, password)
        }
    }
}

// MARK: - UI Pieces

private struct Card<Content: View>: View {
    @ViewBuilder var content: Content
    var body: some View {
        VStack(spacing: 16) { content }
            .padding(18)
            .background(
                RoundedRectangle(cornerRadius: 28)
                    .fill(Color(.systemBackground))
                    .shadow(color: .black.opacity(0.10), radius: 18, x: 0, y: 12)
            )
    }
}

private struct Header: View {
    var body: some View {
        VStack(spacing: 10) {
            Text("انضم إلى منصة صابر")
                .font(.system(size: 28, weight: .bold))
                .multilineTextAlignment(.center)

            Text("افتح حسابك المجاني وابدأ في متابعة الفرص، بناء ملفك والانضمام إلى مجتمع صابر.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .lineSpacing(2)
        }
        .padding(.top, 4)
    }
}

private struct EmployerPrivacyCard: View {
    var body: some View {
        HStack(alignment: .top, spacing: 12) {
            VStack(alignment: .leading, spacing: 6) {
                Text("معلوماتك محمية بالكامل")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.green)

                Text("لن يظهر رقم هاتفك لأي شخص، ولن تتلقى أي اتصالات أولن يظهر رقم هاتفك لأي شخص، ولن تتلقى أي اتصالات أو رسائل مزعجة. بياناتك سرية تمامًا ولن تُشارك مع أي طرف.")
                    .font(.caption)
                    .foregroundStyle(.green.opacity(0.85))
                    .lineSpacing(2)
            }

            Spacer(minLength: 0)

            ZStack {
                Circle()
                    .fill(Color.green.opacity(0.15))
                    .frame(width: 40, height: 40)
                Image(systemName: "checkmark.shield.fill")
                    .foregroundStyle(.green)
                    .font(.system(size: 16, weight: .bold))
            }
        }
        .padding(14)
        .background(Color.green.opacity(0.10))
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.green.opacity(0.25), lineWidth: 1)
        )
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}

private struct SectionTitle: View {
    let text: String
    init(_ text: String) { self.text = text }
    var body: some View {
        Text(text)
            .font(.subheadline.weight(.semibold))
    }
}

private struct AccountTypeCard: View {
    let title: String
    let subtitle: String
    let icon: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                ZStack {
                    Circle()
                        .fill(Color.green.opacity(0.12))
                        .frame(width: 42, height: 42)
                    Image(systemName: icon)
                        .font(.system(size: 16, weight: .bold))
                        .foregroundStyle(.green)
                }

                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.headline)
                        .foregroundStyle(.primary)
                    Text(subtitle)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                        .lineSpacing(2)
                }

                Spacer(minLength: 0)
            }
            .padding(14)
            .frame(maxWidth: .infinity)
            .background(RoundedRectangle(cornerRadius: 16).fill(Color(.systemBackground)))
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(isSelected ? Color.green : Color.gray.opacity(0.15),
                            lineWidth: isSelected ? 1.6 : 1)
            )
        }
        .buttonStyle(.plain)
    }
}

private struct AppTextField: View {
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
            .overlay(
                RoundedRectangle(cornerRadius: 16)
                    .stroke(Color.gray.opacity(0.18), lineWidth: 1)
            )
    }
}

private struct SignupPasswordField: View {
    let placeholder: String
    @Binding var password: String
    @Binding var isVisible: Bool

    var body: some View {
        HStack(spacing: 10) {
            if isVisible {
                TextField(placeholder, text: $password)
                    .textInputAutocapitalization(.never)
                    .disableAutocorrection(true)
            } else {
                SecureField(placeholder, text: $password)
            }

            Button { isVisible.toggle() } label: {
                Image(systemName: isVisible ? "eye.slash" : "eye")
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.horizontal, 14)
        .padding(.vertical, 14)
        .background(Color(.systemBackground))
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color.gray.opacity(0.18), lineWidth: 1)
        )
    }
}

private struct TermsLine: View {
    var body: some View {
        HStack(spacing: 6) {
            Text("بإنشاء حساب، فإنك توافق على")
                .font(.caption)
                .foregroundStyle(.secondary)

            Button("شروط الخدمة") { print("Terms") }
                .font(.caption.weight(.semibold))

            Text("و")
                .font(.caption)
                .foregroundStyle(.secondary)

            Button("سياسة الخصوصية") { print("Privacy") }
                .font(.caption.weight(.semibold))

            Text(".")
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .foregroundStyle(.green)
        .multilineTextAlignment(.center)
        .frame(maxWidth: .infinity)
    }
}

private struct BottomLoginBar: View {
    var body: some View {
        HStack(spacing: 10) {
            Text("لديك حساب بالفعل؟")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Spacer()

            Button { print("Login") } label: {
                Text("تسجيل الدخول")
                    .font(.subheadline.weight(.semibold))
                    .padding(.horizontal, 18)
                    .padding(.vertical, 10)
                    .background(Color.green.opacity(0.12))
                    .foregroundStyle(.green)
                    .clipShape(Capsule())
                    .overlay(Capsule().stroke(Color.green.opacity(0.35), lineWidth: 1))
            }
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 18)
                .fill(Color(.systemBackground).opacity(0.85))
                .shadow(color: .black.opacity(0.06), radius: 12, x: 0, y: 8)
        )
    }
}

// MARK: - Chips Flow

private struct Chip: View {
    let title: String
    let action: () -> Void

    init(_ title: String, action: @escaping () -> Void) {
        self.title = title
        self.action = action
    }

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.caption.weight(.semibold))
                .foregroundStyle(.secondary)
                .padding(.horizontal, 12)
                .padding(.vertical, 8)
                .background(Color(.systemBackground))
                .overlay(Capsule().stroke(Color.gray.opacity(0.18), lineWidth: 1))
                .clipShape(Capsule())
        }
        .buttonStyle(.plain)
    }
}

private struct FlowChips<Content: View>: View {
    let spacing: CGFloat
    @ViewBuilder var content: Content

    init(spacing: CGFloat = 10, @ViewBuilder content: () -> Content) {
        self.spacing = spacing
        self.content = content()
    }

    var body: some View {
        if #available(iOS 16.0, *) {
            FlowLayout(spacing: spacing) { content }
        } else {
            VStack(alignment: .leading, spacing: spacing) { content }
        }
    }
}

@available(iOS 16.0, *)
private struct FlowLayout: Layout {
    var spacing: CGFloat = 10

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let maxWidth = proposal.width ?? 320
        var x: CGFloat = 0
        var y: CGFloat = 0
        var rowHeight: CGFloat = 0

        for v in subviews {
            let size = v.sizeThatFits(.unspecified)
            if x + size.width > maxWidth {
                x = 0
                y += rowHeight + spacing
                rowHeight = 0
            }
            x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
        }
        return CGSize(width: maxWidth, height: y + rowHeight)
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        var x = bounds.minX
        var y = bounds.minY
        var rowHeight: CGFloat = 0

        for v in subviews {
            let size = v.sizeThatFits(.unspecified)
            if x + size.width > bounds.maxX {
                x = bounds.minX
                y += rowHeight + spacing
                rowHeight = 0
            }
            v.place(at: CGPoint(x: x, y: y), proposal: ProposedViewSize(size))
            x += size.width + spacing
            rowHeight = max(rowHeight, size.height)
        }
    }
}

#Preview {
    SignupView()
}

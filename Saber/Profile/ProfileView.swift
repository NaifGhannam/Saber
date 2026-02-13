//
//  ProfileView.swift
//  Saber
//
//  Created by naif on 13/02/2026.
//

import SwiftUI

struct ProfileView: View {

    // بيانات تجريبية
    private let name = "نايف غنام المطيري"
    private let jobTitle = "iOS Developer"
    private let city = "المدينة المنورة"
    private let email = "naifghannams@gmail.com"
    private let phone = "0575911305"
    private let workStatus = "مستعد للانتقال للعمل"

    private let skills: [(String, String)] = [
        ("Swift", "متقدم"),
        ("SwiftUI", "متقدم"),
        ("MVVM", "متقدم"),
        ("Clean Architecture", "متقدم"),
        ("Swift Concurrency", "متقدم"),
        ("URLSession", "متقدم"),
        ("SPM", "متقدم"),
        ("Core Data", "متقدم"),
        ("Git", "متقدم"),
        ("GitHub", "متقدم"),
        ("Debugging", "متقدم"),
        ("Optimization", "متقدم"),
        ("Python", "متوسط"),
        ("SQL", "متوسط"),
        ("Power BI", "متوسط")
    ]

    private let experiences: [(String, String, String)] = [
        ("iOS Developer", "NTG Clarity (Nearshore for Elm Company)", "يونيو 2025 - فبراير 2026"),
        ("iOS Development Bootcamp", "Elm / AtomCamp", "فبراير 2025 - مايو 2025"),
        ("Cooperative Training", "University of Jeddah", "ديسمبر 2024 - يناير 2025"),
        ("Data Science & ML", "Tuwaiq Academy", "يوليو 2024 - سبتمبر 2024")
    ]

    private let certificates: [String] = [
        "MCIT Jr. Data Scientist",
        "Master Spring Boot MVC",
        "Machine Learning",
        "Python"
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 14) {

                    ProfileHeaderCardMobile(
                        name: name,
                        title: jobTitle,
                        city: city,
                        email: email,
                        phone: phone,
                        workStatus: workStatus
                    )

                    SegmentBarMobile()

                    // أقسام (عمود واحد)
                    EducationCardMobile()
                    ExperienceCardMobile(experiences: experiences)
                    ProjectsCardMobile()
                    CertificatesCardMobile(certificates: certificates)
                    SkillsCardMobile(skills: skills)
                    LanguagesCardMobile()
                    SectionsCardMobile()

                    Spacer(minLength: 10)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 14)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("الملف الشخصي")
            .navigationBarTitleDisplayMode(.inline)
        }
        .environment(\.layoutDirection, .rightToLeft)
        .tint(.green)
    }
}

// MARK: - Mobile Header

private struct ProfileHeaderCardMobile: View {
    let name: String
    let title: String
    let city: String
    let email: String
    let phone: String
    let workStatus: String

    var body: some View {
        VStack(spacing: 0) {
            // Banner
            RoundedRectangle(cornerRadius: 18)
                .fill(Color.green.opacity(0.10))
                .frame(height: 110)
                .overlay(alignment: .topLeading) {
                    Button { print("Edit") } label: {
                        HStack(spacing: 6) {
                            Image(systemName: "pencil")
                            Text("تعديل")
                        }
                        .font(.caption.weight(.semibold))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 7)
                        .background(Color(.systemBackground))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                        .shadow(color: .black.opacity(0.06), radius: 10, x: 0, y: 6)
                    }
                    .padding(12)
                }
                .overlay(alignment: .bottomTrailing) {
                    // Avatar
                    ZStack {
                        Circle()
                            .fill(Color(.systemBackground))
                            .frame(width: 86, height: 86)
                            .shadow(color: .black.opacity(0.12), radius: 16, x: 0, y: 10)

                        // بدّلها بصورتك من Assets لو تبي:
                        // Image("avatar").resizable().scaledToFill().clipShape(Circle())
                        Image(systemName: "person.fill")
                            .font(.system(size: 32, weight: .bold))
                            .foregroundStyle(.secondary)
                    }
                    .padding(.trailing, 14)
                    .padding(.bottom, -30)
                }

            VStack(alignment: .leading, spacing: 10) {

                // الاسم + الوظيفة
                VStack(alignment: .leading, spacing: 3) {
                    Text(name)
                        .font(.title3.bold())
                    Text(title)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
                .padding(.top, 30)

                Divider().opacity(0.6)

                // معلومات (Stack) مناسبة للجوال
                VStack(alignment: .leading, spacing: 8) {
                    HStack(spacing: 8) {
                        Image(systemName: "location").foregroundStyle(.secondary)
                        Text(city).foregroundStyle(.secondary)
                        Spacer()
                        StatusPillMobile(text: workStatus)
                    }

                    HStack(spacing: 8) {
                        Image(systemName: "envelope").foregroundStyle(.secondary)
                        Text(email).foregroundStyle(.secondary)
                            .lineLimit(1)
                            .truncationMode(.middle)
                    }

                    HStack(spacing: 8) {
                        Image(systemName: "phone").foregroundStyle(.secondary)
                        Text(phone).foregroundStyle(.secondary)
                    }
                }
                .font(.caption)
            }
            .padding(14)
        }
        .background(
            RoundedRectangle(cornerRadius: 18)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.06), radius: 14, x: 0, y: 8)
        )
    }
}

private struct StatusPillMobile: View {
    let text: String
    var body: some View {
        HStack(spacing: 6) {
            Image(systemName: "checkmark.seal.fill")
                .foregroundStyle(.green)
            Text(text)
                .foregroundStyle(.green)
        }
        .font(.caption2.weight(.semibold))
        .padding(.horizontal, 10)
        .padding(.vertical, 6)
        .background(Color.green.opacity(0.12))
        .clipShape(Capsule())
    }
}

// MARK: - Segment (Mobile)

private struct SegmentBarMobile: View {
    @State private var selected: Int = 1

    var body: some View {
        HStack(spacing: 0) {
            SegmentButtonMobile(title: "الجهات المضافة لي", isSelected: selected == 0) { selected = 0 }
            SegmentButtonMobile(title: "الملف الشخصي", isSelected: selected == 1) { selected = 1 }
        }
        .background(RoundedRectangle(cornerRadius: 12).fill(Color(.systemBackground)))
        .overlay(RoundedRectangle(cornerRadius: 12).stroke(Color.gray.opacity(0.15), lineWidth: 1))
    }
}

private struct SegmentButtonMobile: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(.subheadline.weight(.semibold))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(isSelected ? Color.green.opacity(0.22) : Color.clear)
                .foregroundStyle(isSelected ? .green : .secondary)
                .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        .buttonStyle(.plain)
    }
}

// MARK: - Reusable section container

private struct SectionCardMobile<Content: View>: View {
    let title: String
    let icon: String
    @ViewBuilder var content: Content

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            HStack {
                Text(title)
                    .font(.headline)
                Spacer()
                Image(systemName: icon)
                    .foregroundStyle(.green)
            }

            Divider().opacity(0.55)

            content
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.05), radius: 10, x: 0, y: 6)
        )
    }
}

// MARK: - Education

private struct EducationCardMobile: View {
    var body: some View {
        SectionCardMobile(title: "المؤهلات الدراسية", icon: "graduationcap.fill") {
            HStack(alignment: .top, spacing: 12) {
                Text("2024")
                    .font(.caption.weight(.semibold))
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(Color.gray.opacity(0.12))
                    .clipShape(Capsule())

                VStack(alignment: .leading, spacing: 6) {
                    Text("بكالوريوس في علوم الحاسب")
                        .font(.subheadline.weight(.semibold))
                    Text("جامعة طيبة")
                        .font(.caption)
                        .foregroundStyle(.secondary)

                    HStack(spacing: 8) {
                        Text("المعدل التراكمي:")
                            .foregroundStyle(.secondary)
                        Text("4.56 / 5")
                            .font(.caption2.weight(.semibold))
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(Color.gray.opacity(0.12))
                            .clipShape(RoundedRectangle(cornerRadius: 8))
                    }
                    .font(.caption)
                }

                Spacer()
            }
            .padding(12)
            .background(
                RoundedRectangle(cornerRadius: 14)
                    .fill(Color(.systemBackground))
                    .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.gray.opacity(0.12), lineWidth: 1))
            )
        }
    }
}

// MARK: - Experience

private struct ExperienceCardMobile: View {
    let experiences: [(String, String, String)]

    var body: some View {
        SectionCardMobile(title: "الخبرات الوظيفية", icon: "briefcase.fill") {
            VStack(spacing: 12) {
                ForEach(experiences.indices, id: \.self) { i in
                    let item = experiences[i]
                    ExperienceRowMobile(role: item.0, org: item.1, date: item.2)
                    if i != experiences.count - 1 { Divider().opacity(0.35) }
                }
            }
        }
    }
}

private struct ExperienceRowMobile: View {
    let role: String
    let org: String
    let date: String

    var body: some View {
        HStack(alignment: .top, spacing: 10) {
            Circle()
                .stroke(Color.green, lineWidth: 2)
                .frame(width: 10, height: 10)
                .padding(.top, 5)

            VStack(alignment: .leading, spacing: 3) {
                HStack {
                    Text(role)
                        .font(.subheadline.weight(.semibold))
                    Spacer()
                    Text(date)
                        .font(.caption2)
                        .foregroundStyle(.secondary)
                }

                Text(org)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.vertical, 2)
    }
}

// MARK: - Projects

private struct ProjectsCardMobile: View {
    var body: some View {
        SectionCardMobile(title: "المشاريع", icon: "square.stack.3d.up.fill") {
            VStack(spacing: 10) {
                Text("لم يتم إضافة مشاريع بعد")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Button { print("Add project") } label: {
                    Text("إضافة مشروع")
                        .font(.subheadline.weight(.semibold))
                        .padding(.horizontal, 14)
                        .padding(.vertical, 10)
                        .background(Color.gray.opacity(0.12))
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 6)
        }
    }
}

// MARK: - Certificates

private struct CertificatesCardMobile: View {
    let certificates: [String]

    var body: some View {
        SectionCardMobile(title: "الشهادات والدورات", icon: "medal.fill") {
            VStack(spacing: 10) {
                ForEach(certificates, id: \.self) { item in
                    HStack {
                        Image(systemName: "rosette")
                            .foregroundStyle(.yellow)
                        Text(item)
                            .font(.subheadline.weight(.semibold))
                        Spacer()
                        Text("غير محدد")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .padding(12)
                    .background(
                        RoundedRectangle(cornerRadius: 14)
                            .fill(Color(.systemBackground))
                            .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.gray.opacity(0.12), lineWidth: 1))
                    )
                }
            }
        }
    }
}

// MARK: - Skills (chips)

private struct SkillsCardMobile: View {
    let skills: [(String, String)]

    var body: some View {
        SectionCardMobile(title: "المهارات", icon: "wrench.and.screwdriver.fill") {
            FlowLayoutMobile(spacing: 8) {
                ForEach(skills, id: \.0) { item in
                    SkillChipMobile(title: item.0, level: item.1)
                }
            }
            .padding(.top, 4)
        }
    }
}

private struct SkillChipMobile: View {
    let title: String
    let level: String

    var body: some View {
        HStack(spacing: 6) {
            Text(level)
                .font(.caption2.weight(.semibold))
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .background(Color.gray.opacity(0.12))
                .clipShape(Capsule())

            Text(title)
                .font(.caption.weight(.semibold))
        }
        .padding(.horizontal, 10)
        .padding(.vertical, 8)
        .background(Color(.systemBackground))
        .overlay(
            RoundedRectangle(cornerRadius: 999)
                .stroke(Color.gray.opacity(0.12), lineWidth: 1)
        )
        .clipShape(Capsule())
    }
}

// MARK: - Languages

private struct LanguagesCardMobile: View {
    var body: some View {
        SectionCardMobile(title: "اللغات", icon: "character.bubble.fill") {
            VStack(spacing: 10) {
                LanguageRowMobile(level: "متقدم", lang: "الإنجليزية")
                LanguageRowMobile(level: "اللغة الأم", lang: "العربية")
            }
        }
    }
}

private struct LanguageRowMobile: View {
    let level: String
    let lang: String

    var body: some View {
        HStack {
            Text(level)
                .font(.caption.weight(.semibold))
                .padding(.horizontal, 10)
                .padding(.vertical, 6)
                .background(Color.gray.opacity(0.12))
                .clipShape(Capsule())
            Spacer()
            Text(lang)
                .font(.subheadline.weight(.semibold))
        }
        .padding(.vertical, 2)
    }
}

// MARK: - Sections list

private struct SectionsCardMobile: View {
    private let items: [(String, String)] = [
        ("المعلومات الشخصية", "person.fill"),
        ("المؤهلات الدراسية", "graduationcap.fill"),
        ("الخبرات الوظيفية", "briefcase.fill"),
        ("المشاريع", "square.stack.3d.up.fill"),
        ("الشهادات والدورات", "medal.fill"),
        ("المهارات", "wrench.and.screwdriver.fill"),
        ("اللغات", "character.bubble.fill")
    ]

    var body: some View {
        SectionCardMobile(title: "أقسام الملف", icon: "list.bullet.rectangle") {
            VStack(spacing: 10) {
                ForEach(items, id: \.0) { item in
                    HStack(spacing: 10) {
                        Image(systemName: item.1)
                            .foregroundStyle(.green)
                            .frame(width: 22)
                        Text(item.0)
                            .font(.subheadline)
                        Spacer()
                        Image(systemName: "chevron.left")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                    .padding(.vertical, 6)

                    if item.0 != items.last?.0 { Divider().opacity(0.35) }
                }
            }
        }
    }
}

// MARK: - Flow layout (iOS 16+)

private struct FlowLayoutMobile<Content: View>: View {
    let spacing: CGFloat
    @ViewBuilder var content: Content

    init(spacing: CGFloat = 8, @ViewBuilder content: () -> Content) {
        self.spacing = spacing
        self.content = content()
    }

    var body: some View {
        if #available(iOS 16.0, *) {
            FlowMobile(spacing: spacing) { content }
        } else {
            VStack(alignment: .leading, spacing: spacing) { content }
        }
    }
}

@available(iOS 16.0, *)
private struct FlowMobile: Layout {
    var spacing: CGFloat = 8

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

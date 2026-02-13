//
//  AboutView.swift
//  Saber
//
//  Created by naif on 13/02/2026.
//


import SwiftUI

struct AboutView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 28) {

                    HeroSection()

                    VisionMissionSection()

                    ValuesSection()

                    LaunchSection()

                    CTASection()
                }
                .padding(.vertical, 18)
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("")
            .navigationBarTitleDisplayMode(.inline)
        }
        .environment(\.layoutDirection, .rightToLeft)
    }
}

// MARK: - Hero

private struct HeroSection: View {
    var body: some View {
        VStack(spacing: 12) {
            // Pill
            Text("من نحن")
                .font(.caption.weight(.semibold))
                .padding(.horizontal, 12)
                .padding(.vertical, 6)
                .background(Color.green.opacity(0.15))
                .foregroundStyle(.green)
                .clipShape(Capsule())

            // Title (منصة صابر)
            HStack(spacing: 8) {
                Text("منصة")
                    .font(.system(size: 34, weight: .bold))
                    .foregroundStyle(.primary)
                Text("صابر")
                    .font(.system(size: 40, weight: .heavy))
                    .foregroundStyle(.green)
            }

            Text("منصة مبتكرة، صنعت بأيدٍ سعودية، تهدف إلى تسهيل التواصل بين الباحثين عن عمل وأصحاب العمل، مع التركيز على تطوير المهارات وتحقيق التوافق المثالي بين المواهب والفرص.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 20)

            Rectangle()
                .fill(Color.green)
                .frame(width: 70, height: 3)
                .cornerRadius(999)
                .padding(.top, 6)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 18)
        .background(
            RoundedRectangle(cornerRadius: 18)
                .fill(Color(.systemBackground))
        )
        .padding(.horizontal, 16)
    }
}

// MARK: - Vision / Mission

private struct VisionMissionSection: View {
    var body: some View {
        HStack(spacing: 16) {
            InfoCard(
                icon: "lightbulb.fill",
                iconTint: .yellow,
                title: "رؤيتنا",
                text: "أن تكون المنصة الرائدة في المملكة العربية السعودية لربط المواهب بالفرص، والمساهمة في بناء اقتصاد معرفي قوي يدعم رؤية المملكة 2030."
            )

            InfoCard(
                icon: "target",
                iconTint: .green,
                title: "رسالتنا",
                text: "تمكين الباحثين عن عمل من خلال توفير منصة شاملة تجمع بين التكنولوجيا المتطورة والخدمات المخصصة التي تساعدهم في تطويرهم المهني والوصول لأفضل الفرص المتاحة."
            )
        }
        .padding(.horizontal, 16)
    }
}

private struct InfoCard: View {
    let icon: String
    let iconTint: Color
    let title: String
    let text: String

    var body: some View {
        VStack(alignment: .center, spacing: 10) {
            ZStack {
                Circle()
                    .fill(iconTint.opacity(0.15))
                    .frame(width: 46, height: 46)
                Image(systemName: icon)
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(iconTint)
            }

            Text(title)
                .font(.headline)
                .foregroundStyle(iconTint)

            Text(text)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .lineSpacing(2)
        }
        .padding(16)
        .frame(maxWidth: .infinity, minHeight: 180)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.systemBackground))
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color.gray.opacity(0.12), lineWidth: 1)
                )
        )
    }
}

// MARK: - Values

private struct ValuesSection: View {
    let values: [(String, String, Color)] = [
        ("checkmark.seal.fill", "الشفافية", .green),
        ("person.2.fill", "التعاون", .yellow),
        ("chart.line.uptrend.xyaxis", "التطوير", .green),
        ("rosette", "التميز", .yellow)
    ]

    var body: some View {
        VStack(spacing: 16) {
            Text("قيمنا الأساسية")
                .font(.title2.bold())
                .foregroundStyle(.primary)

            HStack(spacing: 26) {
                ForEach(values.indices, id: \.self) { i in
                    let item = values[i]
                    ValueItem(icon: item.0, title: item.1, tint: item.2)
                }
            }
        }
        .frame(maxWidth: .infinity)
        .padding(.horizontal, 16)
        .padding(.top, 8)
    }
}

private struct ValueItem: View {
    let icon: String
    let title: String
    let tint: Color

    var body: some View {
        VStack(spacing: 10) {
            ZStack {
                Circle()
                    .fill(tint.opacity(0.15))
                    .frame(width: 52, height: 52)
                Image(systemName: icon)
                    .font(.system(size: 18, weight: .bold))
                    .foregroundStyle(tint)
            }
            Text(title)
                .font(.subheadline.weight(.semibold))
                .foregroundStyle(.primary)
        }
        .frame(maxWidth: .infinity)
    }
}

// MARK: - Launch section

private struct LaunchSection: View {
    var body: some View {
        HStack(alignment: .top, spacing: 16) {

            // Illustration placeholder
            ZStack(alignment: .bottomTrailing) {
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color(.systemBackground))
                    .frame(width: 170, height: 190)
                    .shadow(color: .black.opacity(0.06), radius: 10, x: 0, y: 6)

                // ضع هنا صورة توضيحية من Assets بدل الأيقونة
                Image(systemName: "person.3.sequence.fill")
                    .font(.system(size: 54, weight: .bold))
                    .foregroundStyle(.green.opacity(0.7))

                YearCard(year: "2024", subtitle: "بدأنا")
                    .padding(10)
            }

            VStack(alignment: .leading, spacing: 10) {
                Text("إطلاقه صابر")
                    .font(.title2.bold())

                Text("""
انطلقت فكرة منصة صابر من إيمان عميق بطموح شباب هذا الوطن، واستلهامًا من كلمات سمو ولي العهد: “رؤيتنا الأولى والأكبر أن نبني وطنًا أكثر ازدهارًا”.
آمنا أن هناك فجوة بين طموحات الشباب وفرص الوصول إلى بيئة عمل تدعم تطلعاتهم.
لذلك لم تكن صابر مجرد منصة توظيف، بل نظام متكامل يسهّل الوصول للفرص ويعزّز التواصل المهني.
""")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .lineSpacing(3)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(.horizontal, 16)
        .padding(.top, 10)
    }
}

private struct YearCard: View {
    let year: String
    let subtitle: String

    var body: some View {
        VStack(spacing: 2) {
            Text(year)
                .font(.title3.bold())
                .foregroundStyle(.green)
            Text(subtitle)
                .font(.caption)
                .foregroundStyle(.secondary)
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(
            RoundedRectangle(cornerRadius: 14)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.06), radius: 10, x: 0, y: 6)
        )
    }
}

// MARK: - CTA

private struct CTASection: View {
    var body: some View {
        VStack(spacing: 10) {
            Text("انضم إلى مجتمع صابر")
                .font(.title2.bold())
                .foregroundStyle(.white)

            Text("كن جزءًا من رحلة التطوير والنمو المهني")
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.85))

            HStack(spacing: 12) {
                Button {
                    print("تواصل معنا")
                } label: {
                    Text("تواصل معنا")
                        .font(.subheadline.weight(.semibold))
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                        .overlay(
                            RoundedRectangle(cornerRadius: 12)
                                .stroke(Color.white.opacity(0.9), lineWidth: 1)
                        )
                        .foregroundStyle(.white)
                }

                Button {
                    print("إبدأ الآن")
                } label: {
                    Text("إبدأ الآن")
                        .font(.subheadline.weight(.semibold))
                        .padding(.horizontal, 16)
                        .padding(.vertical, 12)
                        .background(Color.green)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                        .foregroundStyle(.white)
                }
            }
            .padding(.top, 8)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 26)
        .padding(.horizontal, 16)
        .background(Color.black.opacity(0.75))
        .clipShape(RoundedRectangle(cornerRadius: 0))
        .padding(.top, 8)
    }
}

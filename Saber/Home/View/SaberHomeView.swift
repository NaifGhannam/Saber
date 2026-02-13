//
//  SaberHomeView.swift
//  Saber
//
//  Created by naif on 11/02/2026.
//


import SwiftUI

struct SaberHomeView: View {

    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(spacing: 18) {
                
                TopBar()
                                    .padding(.horizontal, 16)
                                    .padding(.top, 12)
                
                HeroSection()
                    .padding(.horizontal, 16)
                
                ExamplesSection()
                    .padding(.top, 4)
                
                CTASection()
                    .padding(.horizontal, 16)
                    .padding(.bottom, 28)
            }
        }
//        .background(Color(uiColor: .systemGroupedBackground))
    }
}

// MARK: - Top Bar
private struct TopBar: View {
    var body: some View {
        HStack(spacing : 10) {
        
            
            Spacer()
            
            Text("صابر")
                .font(.system(size: 24, weight: .heavy))
                .foregroundStyle(Color.green)
        }
    }
}

// MARK: - Hero
private struct HeroSection: View {
    var body: some View {
        VStack(spacing: 14) {
            // Tag
            
            HStack{
                Image(systemName: "star")

                Text("منصة سعودية للمواهب الطموحة")
            }
                .font(.footnote.weight(.semibold))
                .foregroundStyle(Color.green)
                .padding(.horizontal, 14)
                .padding(.vertical, 8)
                .background(
                    Capsule(style: .continuous)
                        .fill(Color.green.opacity(0.12))
                )
                .frame(maxWidth: .infinity, alignment: .center)
            
            // Title
                
                VStack(spacing: 6) {
                    Image("emploee")
                        .resizable()
                        .frame(maxWidth: .infinity, maxHeight: 150)
                        
                    Spacer()
                    Text("مستقبلك يبدأ مع")
                        .font(.system(size: 30, weight: .heavy))
                        .foregroundStyle(.primary)
                    
                    Text("صابر")
                        .font(.system(size: 32, weight: .heavy))
                        .foregroundStyle(Color.green)
                }
                .frame(maxWidth: .infinity, alignment: .center)
            
            
            // Subtitle
            Text("أنشئ بطاقتك المهنية بثلاث خطوات وجهز نفسك لسوق العمل السعودي.")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 6)
            
            // Buttons
            VStack(spacing: 10) {
                Button(action: {}) {
                    Text("ابدأ الآن")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 52)
                        .background(Color.green, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                }
                
                Button(action: {}) {
                    Text("من نحن")
                        .font(.headline)
                        .foregroundStyle(Color.green)
                        .frame(maxWidth: .infinity)
                        .frame(height: 52)
                        .background(
                            RoundedRectangle(cornerRadius: 18, style: .continuous)
                                .stroke(Color.secondary.opacity(0.25), lineWidth: 1)
                        )
                        .background(
                            Color.white,
                            in: RoundedRectangle(cornerRadius: 18, style: .continuous)
                        )

                }
            }
            .padding(.top, 6)
            
            // Illustration placeholder
            IllustrationCard()
                .padding(.top, 8)
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 26, style: .continuous)
                .fill(.background)
                .shadow(color: .black.opacity(0.06), radius: 18, x: 0, y: 8)
        )
    }
}

private struct IllustrationCard: View {
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 22, style: .continuous)
                .fill(Color.green.opacity(0.08))
            ZStack{
                Image(systemName: "doc.clipboard")
                    .font(.system(size: 40, weight: .semibold))
                    .foregroundStyle(Color.green)
                VStack(spacing: 10) {
                    
                    Text("برنامج تطوير الخريجين (GDP)")
                        .foregroundStyle(Color.green)
                    Text("اطلع على الفرص المتاحة حالياً في برنامج تطوير الخريجين وابدأ رحلتك المهنية بسرعة.")
                        .font(.footnote.weight(.semibold))
                        .foregroundStyle(.secondary)
                }

            }
        }
        .frame(maxWidth: .infinity, alignment: .init(horizontal: .center, vertical: .top) )
    }
}

// MARK: - Examples
private struct ExamplesSection: View {
    var body: some View {
        VStack(alignment: .trailing, spacing: 12) {
            VStack(alignment: .trailing, spacing: 6) {
                Text("أمثلة على المواهب المكتملة")
                    .font(.title2.weight(.heavy))
                    .foregroundStyle(.primary)
                
                Text("عرض بطاقة الباحث عن عمل متاح بشكل كامل فقط لحسابات أصحاب العمل.")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }
            .padding(.horizontal, 16)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 12) {
                    ExampleCard()
                    ExampleCard()
                    ExampleCard()
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 4)
            }
        }
    }
}

private struct ExampleCard: View {
    var body: some View {
        VStack(alignment: .trailing, spacing: 10) {
            HStack(alignment: .top) {
                // Avatar placeholder
                Circle()
                    .fill(Color.green.opacity(0.22))
                    .frame(width: 42, height: 42)
                    .overlay(
                        Image(systemName: "person.fill")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundStyle(Color.green)
                    )
                
                Spacer()
                
                VStack(alignment: .trailing, spacing: 4) {
                    Text("تركي")
                        .font(.headline.weight(.bold))
                    Text("طالب / هندسة برمجيات")
                        .font(.footnote)
                        .foregroundStyle(.secondary)
                }
            }
            
            Divider().opacity(0.5)
            
            VStack(alignment: .trailing, spacing: 8) {
                InfoRow(icon: "mappin.and.ellipse", text: "الرياض")
                InfoRow(icon: "graduationcap.fill", text: "جامعة الإمام عبدالرحمن")
                InfoRow(icon: "calendar", text: "خريج 2023")
            }
        }
        .padding(14)
        .frame(width: 270)
        .background(.background, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .shadow(color: .black.opacity(0.06), radius: 14, x: 0, y: 8)
    }
}

private struct InfoRow: View {
    let icon: String
    let text: String
    
    var body: some View {
        HStack {
            Image(systemName: icon)
                .font(.system(size: 14, weight: .semibold))
                .foregroundStyle(Color.green)
                .frame(width: 20)
            
            Text(text)
                .font(.footnote)
                .foregroundStyle(.secondary)
            
            Spacer()
        }
    }
}

// MARK: - CTA
private struct CTASection: View {
    var body: some View {
        VStack(alignment: .trailing, spacing: 14) {
            Text("جاهز للخطوة التالية؟")
                .font(.title2.weight(.heavy))
                .foregroundStyle(.white)
            
            Text("انضم إلى صابر وابدأ رحلتك المهنية وشاهد الشركات تبحث عن المواهب السعودية.")
                .font(.subheadline)
                .foregroundStyle(.white.opacity(0.85))
            
            VStack(spacing: 10) {
                Button(action: {}) {
                    Text("ابدأ الآن مجانًا")
                        .font(.headline)
                        .foregroundStyle(.black)
                        .frame(maxWidth: .infinity)
                        .frame(height: 52)
                        .background(.white, in: RoundedRectangle(cornerRadius: 18, style: .continuous))
                }
                
                Button(action: {}) {
                    Text("تحدث مع فريقنا")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity)
                        .frame(height: 52)
                        .background(
                            RoundedRectangle(cornerRadius: 18, style: .continuous)
                                .stroke(.white.opacity(0.35), lineWidth: 1)
                        )
                }
            }
        }
        .padding(18)
        .background(
            RoundedRectangle(cornerRadius: 26, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [Color.black.opacity(0.9), Color.green.opacity(0.35)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
        )
        .shadow(color: .black.opacity(0.14), radius: 18, x: 0, y: 10)
    }
}

// MARK: - Preview
#Preview {
    SaberHomeView()
        .environment(\.layoutDirection, .rightToLeft)
}
private struct MenuSheet: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            List {
                Section {
                    MenuRow(icon: "house.fill", title: "الرئيسية") {
                        dismiss()
                    }
                    
                    MenuRow(icon: "info.circle.fill", title: "من نحن") {
                        dismiss()
                    }
                    
                    MenuRow(icon: "person.2.fill", title: "المواهب") {
                        dismiss()
                    }
                    
                    MenuRow(icon: "envelope.fill", title: "تواصل معنا") {
                        dismiss()
                    }
                }
                
                Section {

                    MenuRow(icon: "person.badge.plus.fill", title: "إنشاء حساب") {
                        dismiss()
                    }
                }
            }
            .navigationTitle("القائمة")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("إغلاق") { dismiss() }
                }
            }
        }
        .environment(\.layoutDirection, .rightToLeft)
    }
}

private struct MenuRow: View {
    let icon: String
    let title: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            HStack(spacing: 12) {
                Image(systemName: icon)
                    .foregroundStyle(.green)
                    .frame(width: 22)
                
                Text(title)
                    .foregroundStyle(.primary)
                
                Spacer()
                
                Image(systemName: "chevron.left")
                    .font(.footnote.weight(.semibold))
                    .foregroundStyle(.secondary)
            }
            .contentShape(Rectangle())
        }
    }
}

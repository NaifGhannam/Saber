//
//  GraduateProgramsView.swift
//  Saber
//
//  Created by naif on 13/02/2026.
//

import SwiftUI



// MARK: - Screen

struct GraduateProgramsView: View {
    
    @State private var query: String = ""
    @State private var selectedFilter: Filter = .all
    
    enum Filter: String, CaseIterable, Identifiable {
        case all = "جميع الحالات"
        case open = "المفتوحة"
        case closed = "المغلقة"
        var id: String { rawValue }
    }
    
    // بيانات تجريبية (بدّلها بالـ API/JSON)
    private let programs: [Program] = [
        .init(company: "KABI", programName: "GDP", status: .open, logoSystemName: "building.2"),
        .init(company: "BSF", programName: "Banker Technologist Program", status: .open, logoSystemName: "banknote"),
        .init(company: "GOSI", programName: "برنامج تطوير حديثي التخرج", status: .open, logoSystemName: "person.3"),
        .init(company: "مصرف الراجحي", programName: "برنامج تطوير الخريجين", status: .open, logoSystemName: "creditcard"),
        .init(company: "SABIC", programName: "Graduates", status: .open, logoSystemName: "leaf"),
        .init(company: "MEDGULF", programName: "GDP", status: .open, logoSystemName: "cross.case"),
        .init(company: "SAR", programName: "SAR Pioneer", status: .open, logoSystemName: "tram"),
        .init(company: "SNB", programName: "Rowad", status: .open, logoSystemName: "building.columns"),
        .init(company: "هيئة التخصصات الصحية", programName: "Patient Care Technician", status: .closed, logoSystemName: "stethoscope"),
        .init(company: "هيئة السياحة", programName: "The Saudi Experience", status: .closed, logoSystemName: "airplane")
    ]
    
    private var openPrograms: [Program] { filteredPrograms.filter { $0.status == .open } }
    private var closedPrograms: [Program] { filteredPrograms.filter { $0.status == .closed } }
    
    private var filteredPrograms: [Program] {
        let q = query.trimmingCharacters(in: .whitespacesAndNewlines)
        return programs
            .filter { program in
                if q.isEmpty { return true }
                return program.company.localizedCaseInsensitiveContains(q)
                || program.programName.localizedCaseInsensitiveContains(q)
            }
            .filter { program in
                switch selectedFilter {
                case .all: return true
                case .open: return program.status == .open
                case .closed: return program.status == .closed
                }
            }
    }
    
    private let columns = [
        GridItem(.flexible(), spacing: 16),
        GridItem(.flexible(), spacing: 16)
    ]
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 18) {
                    
                    HeaderSection()
                    
                    ControlsSection(query: $query, selectedFilter: $selectedFilter)
                    
                    // البرامج المفتوحة
                    SectionHeader(title: "البرامج المفتوحة", subtitle: "البرامج المتاحة حاليًا للتقديم")
                    
                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(openPrograms) { item in
                            ProgramCard(program: item, isEnabled: true) {
                                print("Apply: \(item.company)")
                            }
                        }
                    }
                    
                    // البرامج المغلقة
                    SectionHeader(title: "البرامج المغلقة", subtitle: "البرامج التي انتهت فترة التقديم عليها")
                        .padding(.top, 10)
                    
                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(closedPrograms) { item in
                            ProgramCard(program: item, isEnabled: false) {
                                // disabled
                            }
                        }
                    }
                }
                .padding(16)
            }
            .background(Color(.systemGroupedBackground))
            .navigationBarTitleDisplayMode(.inline)
        }
        // عشان تصير RTL مثل الصورة
        .environment(\.layoutDirection, .rightToLeft)
    }
}

// MARK: - Components

struct HeaderSection: View {
    var body: some View {
        VStack(spacing: 8) {
            Text("برامج تطوير الخريجين")
                .font(.system(size: 28, weight: .bold))
                .foregroundStyle(.primary)
            
            Text("اكتشف أفضل برامج تطوير الخريجين من الشركات الرائدة في المملكة العربية السعودية")
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
            
            Rectangle()
                .fill(Color.green)
                .frame(width: 70, height: 3)
                .cornerRadius(999)
                .padding(.top, 6)
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 14)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.systemBackground))
        )
    }
}

struct ControlsSection: View {
    @Binding var query: String
    @Binding var selectedFilter: GraduateProgramsView.Filter
    
    var body: some View {
        VStack(spacing: 12) {
            HStack(spacing: 12) {
                // فلتر
                Menu {
                    ForEach(GraduateProgramsView.Filter.allCases) { f in
                        Button {
                            selectedFilter = f
                        } label: {
                            Text(f.rawValue)
                        }
                    }
                } label: {
                    HStack(spacing: 8) {
                        Image(systemName: "line.3.horizontal.decrease.circle")
                        Text(selectedFilter.rawValue)
                            .font(.subheadline)
                        Image(systemName: "chevron.down")
                            .font(.caption)
                            .opacity(0.7)
                    }
                    .padding(.horizontal, 12)
                    .padding(.vertical, 10)
                    .background(RoundedRectangle(cornerRadius: 12).fill(Color(.systemBackground)))
                }
                
                // بحث
                HStack(spacing: 8) {
                    Image(systemName: "magnifyingglass")
                        .foregroundStyle(.secondary)
                    TextField("ابحث عن الشركة أو البرنامج...", text: $query)
                        .textInputAutocapitalization(.never)
                        .disableAutocorrection(true)
                }
                .padding(.horizontal, 12)
                .padding(.vertical, 10)
                .background(RoundedRectangle(cornerRadius: 12).fill(Color(.systemBackground)))
            }
        }
    }
}

struct SectionHeader: View {
    let title: String
    let subtitle: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title)
                .font(.headline)
            Text(subtitle)
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}

struct ProgramCard: View {
    let program: Program
    let isEnabled: Bool
    let onApply: () -> Void
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            
            HStack {
                Badge(text: program.status.title,
                      bg: program.status.badgeColor,
                      fg: program.status.textColor)
                
                Spacer()
            }
            
            HStack(spacing: 10) {
                ZStack {
                    RoundedRectangle(cornerRadius: 12)
                        .fill(Color(.systemGroupedBackground))
                        .frame(width: 44, height: 44)
                    
                    Image(systemName: program.logoSystemName)
                        .font(.system(size: 18, weight: .semibold))
                        .foregroundStyle(.primary)
                }
                
                VStack(alignment: .leading, spacing: 2) {
                    Text(program.company)
                        .font(.headline)
                        .lineLimit(1)
                    Text(program.programName)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .lineLimit(1)
                }
            }
            
            // رابط/نبذة
            Button {
                print("About: \(program.company)")
            } label: {
                Text("نبذة عن الشركة")
                    .font(.subheadline)
            }
            .buttonStyle(.plain)
            .foregroundStyle(.green)
            .opacity(isEnabled ? 1 : 0.7)
            
            // زر تقديم
            Button {
                onApply()
            } label: {
                Text(isEnabled ? "تقديم الآن" : "انتهت فترة التقديم")
                    .font(.subheadline.weight(.semibold))
                    .frame(maxWidth: .infinity)
                    .padding(.vertical, 12)
                    .background(isEnabled ? Color.green : Color.gray.opacity(0.25))
                    .foregroundStyle(isEnabled ? .white : .gray)
                    .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .disabled(!isEnabled)
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 16)
                .fill(Color(.systemBackground))
                .shadow(color: .black.opacity(0.06), radius: 10, x: 0, y: 6)
        )
    }
}

struct Badge: View {
    let text: String
    let bg: Color
    let fg: Color
    
    var body: some View {
        Text(text)
            .font(.caption.weight(.semibold))
            .foregroundStyle(fg)
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(bg)
            .clipShape(Capsule())
    }
}

// MARK: - Preview

#Preview {
    GraduateProgramsView()
}

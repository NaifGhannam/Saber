//
//  MainTabView.swift
//  Saber
//
//  Created by naif on 13/02/2026.
//


import SwiftUI

struct MainTabView: View {
    
    enum Tab: Hashable {
        case home, programs, about, contact, profile
    }
    
    @State private var selectedTab: Tab = .home
    
    var body: some View {
        TabView(selection: $selectedTab) {
            
          
            GraduateProgramsView()
                .tag(Tab.programs)
                .tabItem {
                    Label("برامج الخريجين", systemImage: "graduationcap.fill")
                }
            
            AboutView()
                .tag(Tab.about)
                .tabItem {
                    Label("من نحن", systemImage: "info.circle.fill")
                }
            SaberHomeView()
                .tag(Tab.home)
                .tabItem {
                    Label("الرئيسية", systemImage: "house.fill")
                }
            ContactView()
                .tag(Tab.contact)
                .tabItem {
                    Label("تواصل معنا", systemImage: "phone.fill")
                }
            
            ProfileView()
                .tag(Tab.profile)
                .tabItem {
                    Label("الملف الشخصي", systemImage: "person.crop.circle.fill")
                }
        }
        .environment(\.layoutDirection, .rightToLeft)
        .tint(.green) // نفس الإحساس الأخضر بالصورة
    }
}



#Preview {
    MainTabView()
}

//
//  LoginView.swift
//  Saber
//
//  Created by naif on 13/02/2026.
//

import SwiftUI

struct LoginView: View {
    
    @State private var email = ""
    @State private var password = ""
    
    var body: some View {
        ZStack {
            
            Color(.systemGroupedBackground)
                .ignoresSafeArea()
            
            VStack(spacing: 20) {
                
                LoginHeaderView()
                
                EmailField(email: $email)
                
                PasswordField(password: $password)
                
                ForgotPasswordButton()
                
                LoginButton {
                    print("Login tapped")
                }
                
                RegisterSection()
            }
            .padding(20)
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 20))
            .shadow(color: .black.opacity(0.08), radius: 20, x: 0, y: 10)
            .padding(16)
        }
        .environment(\.layoutDirection, .rightToLeft)
    }
}
struct LoginHeaderView: View {
    var body: some View {
        VStack(alignment: .trailing, spacing: 6) {
            
            Text("ياهلاً 👋")
                .font(.system(size: 28, weight: .bold))
            
            Text("أدخل بيانات حسابك للعودة إلى لوحة التحكم الخاصة بك.")
                .font(.system(size: 15))
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .trailing)
    }
}
struct EmailField: View {
    
    @Binding var email: String
    
    var body: some View {
        VStack(alignment: .trailing, spacing: 8) {
            
            Text("البريد الإلكتروني")
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(.secondary)
            
            TextField(
                "",
                text: $email,
                prompt: Text("name@example.com")
                    .foregroundStyle(.secondary)
            )
            .keyboardType(.emailAddress)
            .textInputAutocapitalization(.never)
            .autocorrectionDisabled(true)
            .padding()
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .overlay(
                RoundedRectangle(cornerRadius: 14)
                    .stroke(Color(.systemGray5), lineWidth: 1)
            )
        }
    }
}
struct PasswordField: View {
    
    @Binding var password: String
    @State private var showPassword = false
    
    var body: some View {
        VStack(alignment: .trailing, spacing: 8) {
            
            Text("كلمة المرور")
                .font(.system(size: 16, weight: .semibold))
                .foregroundStyle(.secondary)
            
            HStack {
                
                if showPassword {
                    TextField("••••••••", text: $password)
                } else {
                    SecureField("••••••••", text: $password)
                }
                
                Button {
                    showPassword.toggle()
                } label: {
                    Image(systemName: showPassword ? "eye.slash" : "eye")
                        .foregroundStyle(.secondary)
                }
            }
            .padding()
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 14))
            .overlay(
                RoundedRectangle(cornerRadius: 14)
                    .stroke(Color(.systemGray5), lineWidth: 1)
            )
        }
    }
}
struct ForgotPasswordButton: View {
    var body: some View {
        HStack {
            Spacer()
            
            Button("نسيت كلمة المرور؟") {
                print("Forgot password tapped")
            }
            .font(.system(size: 14, weight: .semibold))
            .foregroundStyle(.green)
        }
    }
}
struct LoginButton: View {
    
    var action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text("تسجيل الدخول")
                .font(.system(size: 18, weight: .bold))
                .frame(maxWidth: .infinity)
                .padding(.vertical, 14)
        }
        .foregroundStyle(.white)
        .background(Color.green)
        .clipShape(RoundedRectangle(cornerRadius: 16))
    }
}
struct RegisterSection: View {
    
    var body: some View {
        HStack(spacing: 10) {
            
            Text("ليس لديك حساب؟")
                .foregroundStyle(.secondary)
                .font(.system(size: 14, weight: .semibold))
            
            Button("إنشاء حساب جديد") {
                print("Register tapped")
            }
            .font(.system(size: 14, weight: .bold))
            .padding(.vertical, 8)
            .padding(.horizontal, 14)
            .overlay(
                Capsule()
                    .stroke(Color.green.opacity(0.35), lineWidth: 1)
            )
            .foregroundStyle(.green)
        }
    }
}
#Preview {
    LoginView()
}

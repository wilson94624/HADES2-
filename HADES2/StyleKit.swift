//
//  StyleKit.swift
//  HADES2
//
//  Created by 劉耀升 on 2025/10/26.
//

import SwiftUI

// MARK: - 共用背景 Modifier
struct HadesBackgroundModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .background(
                ZStack {
                    Image("Background")
                        .resizable()
                        .scaledToFill()
                        .ignoresSafeArea()
                        .accessibilityHidden(true)
                    LinearGradient(
                        colors: [Color.black.opacity(0.55), Color.black.opacity(0.25)],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                    .ignoresSafeArea()
                }
                .allowsHitTesting(false)
            )
    }
}

extension View {
    func hadesBackground() -> some View {
        modifier(HadesBackgroundModifier())
    }
}

// MARK: - 共用導航列白色樣式
struct HadesNavBarStyleModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .toolbarBackground(.clear, for: .navigationBar)
            .toolbarColorScheme(.dark, for: .navigationBar) // 深色背景下顯示白色字
            .tint(.white) // 導覽列按鈕白色
    }
}

extension View {
    func hadesNavBarStyle() -> some View {
        modifier(HadesNavBarStyleModifier())
    }
}

// MARK: - 共用小標頭
struct SectionHeader: View {
    let title: String
    let systemImage: String
    var body: some View {
        HStack(spacing: 8) {
            Image(systemName: systemImage)
            Text(title)
                .font(.title3.bold())
            Spacer()
        }
        .foregroundStyle(.white)
        .accessibilityElement(children: .combine)
    }
}


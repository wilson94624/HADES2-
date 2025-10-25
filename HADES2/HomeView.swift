//
//  HomeView.swift
//  HADES2
//
//  Created by 劉耀升 on 2025/10/25.
//

import SwiftUI

struct HomeView: View {

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                heroSection
                gameplaySection
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 32)
        }
        .hadesBackground()
        .hadesNavBarStyle()
    }

    // MARK: - 主視覺（海報卡）
    private var heroSection: some View {
        VStack(spacing: 12) {
            Image("homephoto")
                .resizable()
                .scaledToFit()
                .frame(maxHeight: 300)
                .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: 16, style: .continuous)
                        .strokeBorder(Color.white.opacity(0.08), lineWidth: 1)
                )
                .shadow(color: .black.opacity(0.25), radius: 12, x: 0, y: 8)
                .accessibilityHidden(true)

            Text("黑帝斯 II")
                .font(.system(.largeTitle, design: .rounded).weight(.bold))
                .multilineTextAlignment(.center)
                .foregroundStyle(.white)
                .shadow(radius: 6)

            Text("冥界新篇章 · Roguelike 動作與神話敘事的結合")
                .font(.system(.headline, design: .rounded))
                .multilineTextAlignment(.center)
                .foregroundStyle(.white.opacity(0.9))
                .padding(.horizontal)
        }
        .padding(20)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(.ultraThinMaterial.opacity(0.5))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .strokeBorder(Color.white.opacity(0.06), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.25), radius: 10, x: 0, y: 6)
    }

    // MARK: - 玩法介紹
    private var gameplaySection: some View {
        VStack(alignment: .leading, spacing: 10) {
            SectionHeader(title: "遊戲玩法", systemImage: "gamecontroller")

            Text("""
            如同前作一樣，《黑帝斯 II》是一款迷宮探索類動作角色扮演遊戲。故事時間設在扎格柔斯引發的一連串事件後，他的妹妹兼冥府公主「墨利諾厄」與其導師黑卡蒂一起密謀刺殺時間之神「柯羅諾斯」。
            """)
            .font(.body)
            .foregroundStyle(.white.opacity(0.95))
            .lineSpacing(6)

            Text("""
            新增「魔法條」（Magick Bar）：在戰鬥中施放魔法會消耗，開場回滿；而「神力模式」（God Mode）亦宣告回歸，讓玩家在每次挑戰中逐步變強，體驗從失敗中成長的樂趣。
            """)
            .font(.body)
            .foregroundStyle(.white.opacity(0.95))
            .lineSpacing(6)
        }
        .padding(16)
        .background(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .fill(.ultraThinMaterial.opacity(0.5))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .strokeBorder(Color.white.opacity(0.06), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.25), radius: 10, x: 0, y: 6)
    }
}

#Preview {
    HomeView()
}

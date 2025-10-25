//
//  ContentView.swift
//  HADES2
//
//  Created by 劉耀升 on 2025/10/25.
//

import SwiftUI

struct ContentView: View {
    // 深綠品牌色（祖母綠）
    private let brandGreen = Color(.sRGB, red: 0.00, green: 0.65, blue: 0.45, opacity: 1.0)

    var body: some View {
        TabView {
            // 主頁（無導航列）
            HomeView()
                .tabItem {
                    Label("主頁", systemImage: "book")
                }
            
            // 角色（無導航列）
            EntryListView(chapter: .characters)
                .tabItem {
                    Label("角色", systemImage: "person.2")
                }
            
            // 武器（無導航列）
            EntryListView(chapter: .weapons)
                .tabItem {
                    Label("武器", systemImage: "hammer")
                }
            
            // 其他（無導航列）
            EntryListView(chapter: .links)
                .tabItem {
                    Label("其他", systemImage: "link")
                }
        }
        .tint(brandGreen) // Tab 選中色
        .toolbarColorScheme(.dark, for: .tabBar)
    }
}

#Preview {
    ContentView()
}

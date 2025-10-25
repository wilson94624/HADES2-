//
//  HADES2App.swift
//  HADES2
//
//  Created by 劉耀升 on 2025/10/25.
//

import SwiftUI

@main
struct HADES2App: App {
    init() {
        AppAppearance.apply() // 全域套用導航列白色與透明背景
    }

    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

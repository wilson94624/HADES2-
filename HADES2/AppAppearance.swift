//
//  AppAppearance.swift
//  HADES2
//
//  Created by 劉耀升 on 2025/10/26.
//

import SwiftUI

enum AppAppearance {
    static func apply() {
        let appearance = UINavigationBarAppearance()
        appearance.configureWithTransparentBackground()
        appearance.backgroundEffect = nil
        appearance.backgroundColor = .clear

        // 標題白色
        appearance.titleTextAttributes = [
            .foregroundColor: UIColor.white
        ]
        appearance.largeTitleTextAttributes = [
            .foregroundColor: UIColor.white
        ]

        // 導航列按鈕（返回、右側）白色
        let barButtonAppearance = UIBarButtonItemAppearance(style: .plain)
        barButtonAppearance.normal.titleTextAttributes = [.foregroundColor: UIColor.white]
        barButtonAppearance.highlighted.titleTextAttributes = [.foregroundColor: UIColor.white]
        barButtonAppearance.disabled.titleTextAttributes = [.foregroundColor: UIColor.white.withAlphaComponent(0.5)]
        barButtonAppearance.focused.titleTextAttributes = [.foregroundColor: UIColor.white]

        appearance.buttonAppearance = barButtonAppearance
        appearance.backButtonAppearance = barButtonAppearance
        // appearance.doneButtonAppearance = barButtonAppearance // Deprecated in iOS 26.0 — remove

        // 套用到所有狀態
        UINavigationBar.appearance().standardAppearance = appearance
        UINavigationBar.appearance().scrollEdgeAppearance = appearance
        UINavigationBar.appearance().compactAppearance = appearance
        UINavigationBar.appearance().tintColor = .white // 返回箭頭圖示顏色
    }
}

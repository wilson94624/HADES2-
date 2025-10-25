//
//  Chapter.swift
//  HADES2
//
//  Created by 劉耀升 on 2025/10/25.
//

import Foundation

enum Chapter: CaseIterable, Hashable {
    case home        // 主頁（故事與玩法）
    case characters  // 角色
    case weapons     // 武器（祝福/流派）
    case links       // 其他（論壇/攻略連結）
    
    var title: String {
        switch self {
        case .home: return "主頁（故事與玩法）"
        case .characters: return "角色"
        case .weapons: return "武器（祝福/流派）"
        case .links: return "其他（論壇/攻略連結）"
        }
    }
    
    // 使用相容性較好的 SF Symbols
    var systemImageName: String {
        switch self {
        case .home: return "book"
        case .characters: return "person.2"
        case .weapons: return "hammer"   // 用 hammer 取代較新的 sword
        case .links: return "link"
        }
    }
}

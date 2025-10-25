//
//  Entry.swift
//  HADES2
//
//  Created by 劉耀升 on 2025/10/25.
//

import Foundation

struct Entry: Identifiable, Hashable {
    let id: UUID
    let title: String
    let subtitle: String?
    
    // 新增：列表小圖與詳情大圖可分開
    let iconImageName: String?
    let detailImageName: String?
    
    // 舊欄位保留相容（若兩者皆為 nil，會退回用它）
    let coverImageName: String?
    
    let content: [String]       // 多段落文字
    let tags: [String]
    
    init(
        id: UUID = UUID(),
        title: String,
        subtitle: String? = nil,
        iconImageName: String? = nil,
        detailImageName: String? = nil,
        coverImageName: String? = nil,
        content: [String],
        tags: [String] = []
    ) {
        self.id = id
        self.title = title
        self.subtitle = subtitle
        self.iconImageName = iconImageName
        self.detailImageName = detailImageName
        self.coverImageName = coverImageName
        self.content = content
        self.tags = tags
    }
    
    // 列表用圖（優先 icon，其次 cover）
    var listImageName: String? {
        iconImageName ?? coverImageName
    }
    
    // 詳情用圖（優先 detail，其次 icon，再次 cover）
    var detailHeroImageName: String? {
        detailImageName ?? iconImageName ?? coverImageName
    }
}


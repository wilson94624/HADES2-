//
//  LinkItem.swift
//  HADES2
//
//  Created by 劉耀升 on 2025/10/25.
//

import Foundation

struct LinkItem: Identifiable, Hashable {
    let id: UUID
    let title: String
    let url: String
    let iconSystemName: String
    let summary: String?
    
    init(
        id: UUID = UUID(),
        title: String,
        url: String,
        iconSystemName: String = "link",
        summary: String? = nil
    ) {
        self.id = id
        self.title = title
        self.url = url
        self.iconSystemName = iconSystemName
        self.summary = summary
    }
}

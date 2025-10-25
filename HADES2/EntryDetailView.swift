//
//  EntryDetailView.swift
//  HADES2
//
//  Created by 劉耀升 on 2025/10/25.
//

import SwiftUI

struct EntryDetailView: View {
    let entry: Entry
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                if let hero = entry.detailHeroImageName {
                    // 頂部圖片卡片：優先顯示資源圖片；找不到才使用 SF Symbols
                    VStack(spacing: 0) {
                        if UIImage(named: hero) != nil {
                            Image(hero)
                                .resizable()
                                .scaledToFit()
                                .frame(maxWidth: .infinity)
                                .accessibilityLabel(Text(entry.title))
                        } else {
                            Image(systemName: hero)
                                .resizable()
                                .scaledToFit()
                                .frame(height: 120)
                                .foregroundStyle(.white)
                                .padding(12)
                                .frame(maxWidth: .infinity)
                        }
                    }
                    .background(
                        RoundedRectangle(cornerRadius: 20, style: .continuous)
                            .fill(.ultraThinMaterial.opacity(0.6))
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 20, style: .continuous)
                            .strokeBorder(Color.white.opacity(0.08), lineWidth: 1)
                    )
                    .shadow(color: .black.opacity(0.25), radius: 12, x: 0, y: 8)
                }
                
                VStack(alignment: .leading, spacing: 10) {
                    Text(entry.title)
                        .font(.title.bold())
                        .foregroundStyle(.white)
                    if let subtitle = entry.subtitle {
                        Text(subtitle)
                            .font(.headline)
                            .foregroundStyle(.white.opacity(0.8))
                    }
                    Divider().overlay(Color.white.opacity(0.2))
                    
                    VStack(alignment: .leading, spacing: 12) {
                        ForEach(entry.content.indices, id: \.self) { idx in
                            Text(entry.content[idx])
                                .font(.body)
                                .foregroundStyle(.white.opacity(0.95))
                                .lineSpacing(6)
                                .fixedSize(horizontal: false, vertical: true)
                        }
                    }
                    
                    if !entry.tags.isEmpty {
                        Divider().overlay(Color.white.opacity(0.2)).padding(.vertical, 4)
                        Text("標籤：\(entry.tags.joined(separator: " · "))")
                            .font(.footnote)
                            .foregroundStyle(.white.opacity(0.75))
                    }
                }
                .padding(16)
                .background(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .fill(.ultraThinMaterial.opacity(0.6))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .strokeBorder(Color.white.opacity(0.08), lineWidth: 1)
                )
                .shadow(color: .black.opacity(0.25), radius: 12, x: 0, y: 8)
            }
            .padding()
        }
        .hadesBackground()
        .hadesNavBarStyle()
        .navigationTitle(entry.title)
        .navigationBarTitleDisplayMode(.inline)
    }
}


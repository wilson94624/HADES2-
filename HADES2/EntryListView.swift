//
//  EntryListView.swift
//  HADES2
//
//  Created by 劉耀升 on 2025/10/25.
//

import SwiftUI

struct EntryListView: View {
    let chapter: Chapter

    // 直接在這裡定義每個分頁要顯示的內容
    // 打開這個檔案就能改字，無需再到 MockData
    private var entries: [Entry] {
        switch chapter {
        case .home:
            return [
                Entry(
                    title: "故事介紹",
                    subtitle: "冥界的延續，新主角的旅程",
                    coverImageName: "book.pages",
                    content: [
                        "HADES II 延續了冥界的傳說，玩家將跟隨主角「墨莉諾厄」展開全新的旅程。故事以希臘神話為背景，結合 Roguelike 機制與快節奏戰鬥。",
                        "在每一次的嘗試中，你將逐步解鎖劇情、角色關係與新的能力，體驗從失敗中成長的樂趣。"
                    ],
                    tags: ["故事", "背景", "冥界"]
                ),
                Entry(
                    title: "玩法特色",
                    subtitle: "Roguelike、祝福與流派構築",
                    coverImageName: "sparkles",
                    content: [
                        "遊戲核心為隨機化的地城闖關，透過眾神的祝福形成多樣化的流派。每次冒險都能組合出不同的打法與策略。",
                        "你可以強化武器、習得新法術，並根據當下的祝福組合調整戰術，創造擁有個人風格的 Build。"
                    ],
                    tags: ["玩法", "Roguelike", "Build"]
                )
            ]

        case .characters:
            // 角色頁面：使用兩張不同圖片（列表小圖 vs 詳情大圖）
            return [
                Entry(
                    title: "墨莉諾厄",
                    subtitle: "主角",
                    iconImageName: "Melinoë",          // 列表用小圖
                    detailImageName: "Melinoë_Detail", // 詳情用大圖
                    content: [
                        "墨莉諾厄是本作的主角，擁有多樣戰鬥風格與法術運用能力。",
                        "透過與冥界眾神的互動，能獲得各式祝福，形成不同的流派與打法。"
                    ],
                    tags: ["主角", "角色"]
                ),
                Entry(
                    title: "黑卡蒂",
                    subtitle: "導師 · 主要角色",
                    // 這裡暫時同圖；若你有不同資產，改成 icon/detail 各自名稱即可
                    iconImageName: "Hecate",
                    detailImageName: "Hecate_Detail",
                    content: [
                        "黑卡蒂是《黑帝斯 II》中的關鍵角色，亦是墨莉諾厄的導師與引路人。",
                        "她象徵夜與魔法，與冥界力量有深厚聯繫，指導墨莉諾厄習得各式法術與戰技。",
                        "在故事中，黑卡蒂協助主角對抗強大的敵手，並在多次試煉中提供指引與支持。"
                    ],
                    tags: ["角色", "導師", "主要角色"]
                )
            ]

        case .weapons:
            // 武器頁面：示範 icon 與 detail 分開的兩張圖
            return [
                Entry(
                    title: "女巫法杖",
                    subtitle: "遠程穩定流",
                    iconImageName: "staff_Icon",     // 列表小圖
                    detailImageName: "staff_Detail",  // 詳情大圖
                    content: [
                        "這是你遊戲開始就能用的武器，操作門檻較低。",
                        "普通攻擊為三段連擊近身揮擊，範圍與實用性都不錯。",
                        "特殊攻擊為長距離魔法飛彈／法杖射擊，可對群體造成傷害。當你按住進行 Ω（Omega）版本時，會發出更強的直線爆裂射線，穿透敵人並造成高傷害。",
                        "適合「魔法風／穩健輸出」風格：如果你喜歡保持一定距離、點射或控場，這把很適合。",
                        "優點：入門佳，範圍、距離兼具。缺點：相比某些武器在「近身爆發」或「高速連擊」上可能稍顯弱勢。"
                    ],
                    tags: ["武器", "遠程", "魔法", "穩定流", "入門推薦"]
                ),

                // 其餘武器先保留占位（如需也分兩張圖，替換為你的資產名即可）
                Entry(
                    title: "姊妹雙刃",
                    subtitle: "閃避刺殺流",
                    iconImageName: "dagger_Icon",     // 列表小圖
                    detailImageName: "dagger_Detail",  // 詳情大圖
                    content: [
                        "攻速極快、適合近身連擊型玩法。",
                        "普通攻擊範圍較短、需要貼近敵人；但 Ω 攻擊能瞬移到敵人背後造成背刺，帶來極強的機動性與爆發。",
                        "特殊攻擊為投擲型或遠距離刀刃攻擊，提供部分控場能力。",
                        "適合喜歡高速戰鬥與Hit & Run風格的玩家。",
                        "優點：輸出迅速、動作華麗。缺點：距離短、防禦要求高。"
                    ],
                    tags: ["武器", "近戰", "高速", "刺殺", "閃避流"]
                ),

                Entry(
                    title: "闇焰火炬",
                    subtitle: "魔焰控場流",
                    iconImageName: "torch_Icon",     // 列表小圖
                    detailImageName: "torch_Detail",  // 詳情大圖
                    content: [
                        "主打魔法型輸出，可發射火焰彈或召喚環繞自身的火焰球。",
                        "Ω 攻擊會釋放更大範圍的爆發火焰，能持續燃燒敵人。",
                        "需掌握距離與魔力使用節奏，操作難度略高。",
                        "適合擅長預判與走位的戰術型玩家。",
                        "優點：控場與群體輸出強。缺點：起手速度慢、對位置依賴大。"
                    ],
                    tags: ["武器", "魔法", "範圍", "控場", "持續傷害"]
                ),

                Entry(
                    title: "月石戰斧",
                    subtitle: "重擊霸體流",
                    iconImageName: "axe_Icon",     // 列表小圖
                    detailImageName: "axe_Detail",  // 詳情大圖
                    content: [
                        "重型近戰武器，攻擊速度慢但每一擊威力驚人。",
                        "普通攻擊有極高的打擊感與清場能力。",
                        "Ω 攻擊蓄力後可造成強力範圍震地效果。",
                        "適合喜歡穩扎穩打、以力壓制的玩家。",
                        "優點：傷害高、打擊爽快。缺點：動作慢、容錯率低。"
                    ],
                    tags: ["武器", "近戰", "重型", "高傷害", "霸體流"]
                ),

                Entry(
                    title: "銀白顱骸",
                    subtitle: "彈藥戰術流",
                    iconImageName: "skull_Icon",     // 列表小圖
                    detailImageName: "skull_Detail",  // 詳情大圖
                    content: [
                        "最具戰術特色的武器，擁有彈藥機制。",
                        "可發射三顆骷髏彈，每次發射後彈藥會留在地上，需要回收才能再次使用。",
                        "特殊攻擊或衝刺能幫助回收彈藥並造成爆發。",
                        "適合喜歡控制戰場節奏、重視走位與回收時機的玩家。",
                        "優點：玩法獨特、靈活。缺點：需要熟悉彈藥節奏與地形。"
                    ],
                    tags: ["武器", "戰術型", "彈藥機制", "靈活", "高操作"]
                ),

                Entry(
                    title: "漆黑戰甲",
                    subtitle: "機甲混戰流",
                    iconImageName: "coat_Icon",     // 列表小圖
                    detailImageName: "coat_Detail",  // 詳情大圖
                    content: [
                        "最具特色的夜之武器，可視為一套機甲般的戰鬥裝備。",
                        "普通攻擊為拳擊連打，Ω 攻擊為強力蓄力爆拳。",
                        "特殊攻擊能發射導彈，Ω 版本則可鎖定多個敵人同時轟炸。",
                        "結合近戰與遠程的多功能武器，靈活度高。",
                        "優點：攻守兼備，適應性強。缺點：操作稍複雜。"
                    ],
                    tags: ["武器", "混合型", "近戰", "遠程", "機甲流"]
                )
            ]

        case .links:
            return []
        }
    }

    private var links: [LinkItem] {
        switch chapter {
        case .links:
            return [
                LinkItem(
                    title: "Hades II Wiki",
                    url: "https://hades.fandom.com/wiki/Hades_II",
                    iconSystemName: "globe",
                    summary: "社群維基，包含系統、角色、武器與更新資訊。"
                ),
                LinkItem(
                    title: "Reddit 社群",
                    url: "https://www.reddit.com/r/HadesTheGame/",
                    iconSystemName: "bubble.left.and.bubble.right",
                    summary: "玩家交流討論與心得分享。"
                ),
                LinkItem(
                    title: "Steam 社群",
                    url: "https://steamcommunity.com/app/1145350",
                    iconSystemName: "person.3.sequence",
                    summary: "遊戲新聞、更新與玩家社群。"
                )
            ]
        default:
            return []
        }
    }

    // 用於 sheet 呈現詳情（我們已移除 NavigationStack）
    @State private var selectedEntry: Entry?
    @State private var selectedLink: LinkItem?

    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 16) {
                if !entries.isEmpty {
                    SectionHeader(title: "條目", systemImage: "list.bullet")
                        .padding(.horizontal)
                        .padding(.top, 8)

                    ForEach(entries, id: \.id) { entry in
                        Button {
                            selectedEntry = entry
                        } label: {
                            EntryRow(
                                entry: entry,
                                showAvatarBackground: false,
                                // 尺寸調整：角色與武器都用 52，其他維持 36
                                avatarSize: (chapter == .characters || chapter == .weapons) ? 52 : 36
                            )
                            .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
                        .padding(.horizontal)
                    }
                }

                if !links.isEmpty {
                    SectionHeader(title: "外部連結", systemImage: "link")
                        .padding(.horizontal)
                        .padding(.top, 8)

                    ForEach(links, id: \.id) { link in
                        Button {
                            selectedLink = link
                        } label: {
                            LinkRow(link: link)
                                .contentShape(Rectangle())
                        }
                        .buttonStyle(.plain)
                        .padding(.horizontal)
                    }
                }
            }
            .padding(.vertical, 12)
        }
        .hadesBackground()
        // 不再使用導航列
        .safeAreaInset(edge: .top) {
            Color.clear.frame(height: 8)
        }
        .sheet(item: $selectedEntry) { entry in
            EntryDetailView(entry: entry)
                .hadesBackground()
                .presentationDetents([.large])
                .presentationDragIndicator(.visible)
        }
        .sheet(item: $selectedLink) { link in
            LinkDetailView(link: link)
                .hadesBackground()
                .presentationDetents([.large])
                .presentationDragIndicator(.visible)
        }
    }
}

private struct EntryRow: View {
    let entry: Entry
    let showAvatarBackground: Bool
    let avatarSize: CGFloat   // 新增：內層頭像尺寸（直徑）

    var body: some View {
        let iconName = entry.listImageName   // 改用列表專用欄位
        let subtitle = entry.subtitle
        let tags = entry.tags

        HStack(spacing: 12) {
            if let icon = iconName {
                // 先嘗試載入資源圖片，若失敗再退回 SF Symbols
                let avatar = Group {
                    if UIImage(named: icon) != nil {
                        Image(icon)
                            .resizable()
                            .scaledToFill()
                            .frame(width: avatarSize, height: avatarSize)
                            .clipShape(Circle())
                    } else {
                        Image(systemName: icon)
                            .font(.system(size: max(18, avatarSize * 0.6), weight: .semibold))
                            .frame(width: avatarSize, height: avatarSize)
                            .foregroundStyle(.white)
                            .background(Circle().fill(Color.white.opacity(0.08)))
                            .clipShape(Circle())
                    }
                }

                if showAvatarBackground {
                    avatar
                        .padding(8)
                        .background(
                            Circle().fill(
                                LinearGradient(
                                    colors: [Color.purple.opacity(0.85), Color.indigo.opacity(0.85)],
                                    startPoint: .topLeading, endPoint: .bottomTrailing
                                )
                            )
                        )
                } else {
                    avatar
                }
            }
            VStack(alignment: .leading, spacing: 4) {
                Text(entry.title)
                    .font(.headline)
                    .foregroundStyle(.white)
                if let subtitle {
                    Text(subtitle)
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.8))
                }
                if !tags.isEmpty {
                    Text(tags.joined(separator: " · "))
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.7))
                }
            }
            Spacer(minLength: 0)
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(.ultraThinMaterial.opacity(0.6))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .strokeBorder(Color.white.opacity(0.08), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.25), radius: 10, x: 0, y: 6)
    }
}

private struct LinkRow: View {
    let link: LinkItem

    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: link.iconSystemName)
                .font(.title3)
                .frame(width: 36, height: 36)
                .foregroundStyle(.white)
                .padding(8)
                .background(
                    Circle().fill(
                        LinearGradient(
                            colors: [Color.teal.opacity(0.9), Color.blue.opacity(0.9)],
                            startPoint: .topLeading, endPoint: .bottomTrailing
                        )
                    )
                )
            VStack(alignment: .leading, spacing: 4) {
                Text(link.title)
                    .font(.headline)
                    .foregroundStyle(.white)
                if let summary = link.summary {
                    Text(summary)
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.75))
                        .lineLimit(2)
                }
            }
            Spacer()
        }
        .padding(14)
        .background(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .fill(.ultraThinMaterial.opacity(0.6))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 16, style: .continuous)
                .strokeBorder(Color.white.opacity(0.08), lineWidth: 1)
        )
        .shadow(color: .black.opacity(0.25), radius: 10, x: 0, y: 6)
    }
}

// 連結詳情（保持卡片風格）
private struct LinkDetailView: View {
    let link: LinkItem
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                HStack(spacing: 12) {
                    Image(systemName: link.iconSystemName)
                        .font(.system(size: 40, weight: .semibold))
                        .foregroundStyle(.white)
                        .padding(10)
                        .background(
                            Circle().fill(
                                LinearGradient(
                                    colors: [Color.teal.opacity(0.9), Color.blue.opacity(0.9)],
                                    startPoint: .topLeading, endPoint: .bottomTrailing
                                )
                            )
                        )
                    Text(link.title)
                        .font(.title2.bold())
                        .foregroundStyle(.white)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(16)
                .background(.ultraThinMaterial.opacity(0.6), in: RoundedRectangle(cornerRadius: 20, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .strokeBorder(Color.white.opacity(0.08), lineWidth: 1)
                )
                .shadow(color: .black.opacity(0.25), radius: 12, x: 0, y: 8)

                VStack(alignment: .leading, spacing: 10) {
                    if let summary = link.summary {
                        Text(summary)
                            .font(.body)
                            .foregroundStyle(.white.opacity(0.95))
                            .lineSpacing(6)
                    }
                    if let url = URL(string: link.url) {
                        Link("在瀏覽器中開啟", destination: url)
                            .font(.headline)
                    } else {
                        Text("無效的連結")
                            .foregroundStyle(.red)
                    }
                }
                .padding(16)
                .background(.ultraThinMaterial.opacity(0.6), in: RoundedRectangle(cornerRadius: 20, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .strokeBorder(Color.white.opacity(0.08), lineWidth: 1)
                )
                .shadow(color: .black.opacity(0.25), radius: 12, x: 0, y: 8)
            }
            .padding()
        }
    }
}


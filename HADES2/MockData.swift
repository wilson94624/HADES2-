//
//  MockData.swift
//  HADES2
//
//  Created by 劉耀升 on 2025/10/25.
//

import Foundation

enum MockData {
    // 主頁（故事與玩法）
    static let homeEntries: [Entry] = [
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
                "你可以強化武器、習得新法術，並根據當下的祝福組合調整戰術，創造屬於自己的 Build。"
            ],
            tags: ["玩法", "Roguelike", "Build"]
        )
    ]
    
    // 角色
    static let characterEntries: [Entry] = [
        Entry(
            title: "墨莉諾厄",
            subtitle: "主角",
            coverImageName: "person.crop.circle",
            content: [
                "墨莉諾厄是本作的主角，擁有操控魔法與多樣戰鬥風格的能力。",
                "透過與冥界眾神的互動，可以獲得各式各樣的祝福，形成獨特的戰鬥流派。"
            ],
            tags: ["主角", "角色"]
        ),
        Entry(
            title: "其他角色",
            subtitle: "冥界的眾神與盟友",
            coverImageName: "person.2.crop.square.stack",
            content: [
                "冥界中有許多熟悉與新登場的角色，他們會在你的旅途中提供幫助或考驗。",
                "隨著推進進度，將逐步解鎖更多角色的故事與互動。"
            ],
            tags: ["角色", "劇情"]
        )
    ]
    
    // 武器（示例六種）
    static let weaponEntries: [Entry] = [
        Entry(
            title: "新月鐮刀",
            subtitle: "快速近戰流",
            coverImageName: "moon.stars",
            content: [
                "以高速揮擊為主，適合黏身輸出並快速觸發祝福效果。",
                "建議搭配攻速與暴擊相關的祝福，提升持續輸出能力。"
            ],
            tags: ["武器", "近戰", "快速流"]
        ),
        Entry(
            title: "魔女法杖",
            subtitle: "控場法術流",
            coverImageName: "wand.and.stars",
            content: [
                "以中遠距離的法術輸出為主，擅長範圍與控制。",
                "建議搭配冷卻縮短與範圍增幅的祝福，維持穩定輸出與安全距離。"
            ],
            tags: ["武器", "法術", "控場"]
        ),
        Entry(
            title: "冥河短刃",
            subtitle: "敏捷刺殺流",
            coverImageName: "bolt.fill",
            content: [
                "高機動性與爆發力，擅長背刺與位移穿梭。",
                "建議搭配移速與暴擊祝福，迅速擊破脆弱目標。"
            ],
            tags: ["武器", "敏捷", "爆發"]
        ),
        Entry(
            title: "泰坦之鎚",
            subtitle: "重擊破甲流",
            coverImageName: "hammer",
            content: [
                "出手較慢但傷害與硬直高，適合對付高甲量敵人。",
                "建議搭配護甲破壞與霸體的祝福，穩定輸出。"
            ],
            tags: ["武器", "重擊", "破甲"]
        ),
        Entry(
            title: "冥火弓弩",
            subtitle: "遠程精準流",
            coverImageName: "scope",
            content: [
                "以遠距離射擊與精準打擊為主，維持安全距離進行輸出。",
                "建議搭配暴擊與穿透的祝福，提高單發效益。"
            ],
            tags: ["武器", "遠程", "精準"]
        ),
        Entry(
            title: "星界鐐銬",
            subtitle: "召喚協同流",
            coverImageName: "asterisk.circle",
            content: [
                "透過召喚物或同伴協同作戰，持續累積場面優勢。",
                "建議搭配持續傷害與輔助型祝福，提升整體續航。"
            ],
            tags: ["武器", "召喚", "輔助"]
        )
    ]
    
    // 其他（外部連結）
    static let linkItems: [LinkItem] = [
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
}

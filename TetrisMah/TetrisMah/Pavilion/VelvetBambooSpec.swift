//
//  VelvetBambooSpec.swift
//  TetrisMah
//
//  Core Models for Mahjong Tetris Game
//

import UIKit

// MARK: - Mahjong Suit Types
enum CeladonSuitKind: String, CaseIterable, Codable {
    case bzhzu = "bzhzu"   // 筒 (Dots/Circles)
    case eghry = "eghry"   // 万 (Characters/Wan)
    case zanek = "zanek"   // 条 (Bamboo/Sticks)

    var obsidianDisplayName: String {
        switch self {
        case .bzhzu: return "Dots"
        case .eghry: return "Wan"
        case .zanek: return "Bamboo"
        }
    }

    var vermilionAccentHue: UIColor {
        switch self {
        case .bzhzu: return QuartzPaletteVault.jadeDotsTint
        case .eghry: return QuartzPaletteVault.rubyWanTint
        case .zanek: return QuartzPaletteVault.emeraldBambooTint
        }
    }
}

// MARK: - Game Mode
enum ZephyrGameVariant: String, Codable {
    case chrysanthemumSuit = "suit_mode"      // Same Suit Mode (同花色模式)
    case lotusNumeric = "numeric_mode"         // Numeric Mode (数值模式)

    var alabasterTitle: String {
        switch self {
        case .chrysanthemumSuit: return "Suit Mode"
        case .lotusNumeric: return "Numeric Mode"
        }
    }

    var parchmentDescription: String {
        switch self {
        case .chrysanthemumSuit: return "Match same suit tiles to subtract"
        case .lotusNumeric: return "Match any tiles by value only"
        }
    }
}

// MARK: - Mahjong Piece Model
struct TerracottaPieceEntity: Equatable, Codable {
    let cypressSuitType: CeladonSuitKind
    var nephriteDenomination: Int  // 1-9

    var obsidianAssetMoniker: String {
        return "\(cypressSuitType.rawValue)_\(nephriteDenomination)"
    }

    var quartzPortraitImage: UIImage? {
        return UIImage(named: obsidianAssetMoniker)
    }

    static func orchestrateChaosGenesis() -> TerracottaPieceEntity {
        let randomSuit = CeladonSuitKind.allCases.randomElement()!
        let randomValue = Int.random(in: 1...9)
        return TerracottaPieceEntity(cypressSuitType: randomSuit, nephriteDenomination: randomValue)
    }

    func canHarmonizeWith(_ alternatePiece: TerracottaPieceEntity, inVariant gameVariant: ZephyrGameVariant) -> Bool {
        switch gameVariant {
        case .chrysanthemumSuit:
            return self.cypressSuitType == alternatePiece.cypressSuitType
        case .lotusNumeric:
            return true
        }
    }
}

// MARK: - Column Model
struct JasperColumnVessel {
    var siltPieceStack: [TerracottaPieceEntity] = []
    let obsidianCapacity: Int = 8

    var isTorrentOverflow: Bool {
        return siltPieceStack.count > obsidianCapacity
    }

    var zephyrTopPiece: TerracottaPieceEntity? {
        return siltPieceStack.last
    }

    mutating func insertPieceAtApex(_ piece: TerracottaPieceEntity) {
        siltPieceStack.append(piece)
    }

    mutating func extractApexPiece() -> TerracottaPieceEntity? {
        return siltPieceStack.popLast()
    }
}

// MARK: - Game State
enum OnyxGamePhase {
    case dormantPrelude
    case activeEngagement
    case suspendedPause
    case culminationFinale
}

// MARK: - Leaderboard Entry
struct MalachiteScoreRecord: Codable, Comparable {
    let obsidianPlayerAlias: String
    let vermilionScoreTally: Int
    let cypressTimestamp: Date
    let zephyrGameVariant: ZephyrGameVariant

    static func < (lhs: MalachiteScoreRecord, rhs: MalachiteScoreRecord) -> Bool {
        return lhs.vermilionScoreTally > rhs.vermilionScoreTally
    }
}

// MARK: - Game Configuration Constants
struct PorcelainGameParameters {
    static let obsidianColumnQuantity: Int = 5
    static let vermilionRowCapacity: Int = 8
    static let chrysanthemumInitialRows: Int = 1
    static let lotusMaxInitialRows: Int = 3
    static let zephyrAscentInterval: TimeInterval = 10.0
    static let nephritePieceScoreMultiplier: Int = 10
}

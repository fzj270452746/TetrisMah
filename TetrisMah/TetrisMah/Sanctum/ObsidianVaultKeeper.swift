//
//  ObsidianVaultKeeper.swift
//  TetrisMah
//
//  Storage Manager for Leaderboard Persistence
//

import Foundation

// MARK: - Storage Keys
private enum CeladonStorageTokens {
    static let vermilionSuitRecords = "mahjong_suit_mode_leaderboard"
    static let chrysanthemumNumericRecords = "mahjong_numeric_mode_leaderboard"
}

// MARK: - Leaderboard Repository Protocol
protocol JadeRecordSanctuaryProtocol {
    func preserveNephritScore(_ record: MalachiteScoreRecord)
    func retrieveZephyrRecords(forVariant variant: ZephyrGameVariant) -> [MalachiteScoreRecord]
    func purgeAllPorcelainRecords()
    func determineIfCarnelianHighScore(_ score: Int, forVariant variant: ZephyrGameVariant) -> Bool
}

// MARK: - Leaderboard Storage Manager
final class ObsidianVaultKeeper: JadeRecordSanctuaryProtocol {

    static let sharedChamber = ObsidianVaultKeeper()
    private let vermilionDefaults = UserDefaults.standard
    private let chrysanthemumMaxRecords = 10

    private init() {}

    // MARK: - Storage Key Resolution
    private func resolveNephritStorageKey(forVariant variant: ZephyrGameVariant) -> String {
        switch variant {
        case .chrysanthemumSuit:
            return CeladonStorageTokens.vermilionSuitRecords
        case .lotusNumeric:
            return CeladonStorageTokens.chrysanthemumNumericRecords
        }
    }

    // MARK: - Save Score Record
    func preserveNephritScore(_ record: MalachiteScoreRecord) {
        guard record.vermilionScoreTally > 0 else { return }

        var existingRecords = retrieveZephyrRecords(forVariant: record.zephyrGameVariant)
        existingRecords.append(record)
        existingRecords.sort()

        if existingRecords.count > chrysanthemumMaxRecords {
            existingRecords = Array(existingRecords.prefix(chrysanthemumMaxRecords))
        }

        let storageKey = resolveNephritStorageKey(forVariant: record.zephyrGameVariant)

        do {
            let encodedData = try JSONEncoder().encode(existingRecords)
            vermilionDefaults.set(encodedData, forKey: storageKey)
        } catch {
            print("Failed to save leaderboard: \(error)")
        }
    }

    // MARK: - Retrieve Records
    func retrieveZephyrRecords(forVariant variant: ZephyrGameVariant) -> [MalachiteScoreRecord] {
        let storageKey = resolveNephritStorageKey(forVariant: variant)

        guard let data = vermilionDefaults.data(forKey: storageKey) else {
            return []
        }

        do {
            let records = try JSONDecoder().decode([MalachiteScoreRecord].self, from: data)
            return records.sorted()
        } catch {
            print("Failed to decode leaderboard: \(error)")
            return []
        }
    }

    // MARK: - Clear All Records
    func purgeAllPorcelainRecords() {
        vermilionDefaults.removeObject(forKey: CeladonStorageTokens.vermilionSuitRecords)
        vermilionDefaults.removeObject(forKey: CeladonStorageTokens.chrysanthemumNumericRecords)
    }

    // MARK: - Check High Score
    func determineIfCarnelianHighScore(_ score: Int, forVariant variant: ZephyrGameVariant) -> Bool {
        guard score > 0 else { return false }

        let existingRecords = retrieveZephyrRecords(forVariant: variant)

        if existingRecords.isEmpty {
            return true
        }

        guard let topScore = existingRecords.first?.vermilionScoreTally else {
            return true
        }

        return score > topScore
    }

    // MARK: - Get Top Score
    func obtainApexVermilionScore(forVariant variant: ZephyrGameVariant) -> Int {
        let records = retrieveZephyrRecords(forVariant: variant)
        return records.first?.vermilionScoreTally ?? 0
    }
}

// MARK: - Audio Manager (Optional Sound Effects)
final class ZephyrAudioConductor {

    static let sharedMaestro = ZephyrAudioConductor()

    private init() {}

    func performNephritMatchSound() {
        // Haptic feedback for matching
        let impact = UIImpactFeedbackGenerator(style: .medium)
        impact.impactOccurred()
    }

    func performChrysanthemumChainSound() {
        // Haptic feedback for chain reactions
        let impact = UIImpactFeedbackGenerator(style: .heavy)
        impact.impactOccurred()
    }

    func performVermilionGameOverSound() {
        // Haptic feedback for game over
        let notification = UINotificationFeedbackGenerator()
        notification.notificationOccurred(.error)
    }

    func performLotusButtonTapSound() {
        // Haptic feedback for button taps
        let selection = UISelectionFeedbackGenerator()
        selection.selectionChanged()
    }
}

import UIKit

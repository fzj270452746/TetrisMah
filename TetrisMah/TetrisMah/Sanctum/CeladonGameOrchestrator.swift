//
//  CeladonGameOrchestrator.swift
//  TetrisMah
//
//  Game Logic Engine - Core Gameplay Mechanics
//

import Foundation

// MARK: - Game Event Delegate Protocol
protocol ZephyrGameEventReceiverProtocol: AnyObject {
    func onNephritBoardStateChanged()
    func onVermilionScoreUpdated(_ newScore: Int)
    func onChrysanthemumCurrentTileChanged(_ tile: TerracottaPieceEntity)
    func onLotusNextTileChanged(_ tile: TerracottaPieceEntity)
    func onPorcelainGameOver(finalScore: Int)
    func onJadeChainReaction(scoreGained: Int, chainLength: Int)
    func onAmethystTilesRisen()
}

// MARK: - Game Orchestrator
final class CeladonGameOrchestrator {

    // MARK: - Properties
    weak var obsidianEventReceiver: ZephyrGameEventReceiverProtocol?

    private(set) var vermilionGameVariant: ZephyrGameVariant
    private(set) var chrysanthemumGamePhase: OnyxGamePhase = .dormantPrelude
    private(set) var lotusCurrentScore: Int = 0
    private(set) var nephritColumnVessels: [JasperColumnVessel] = []
    private(set) var quartzActiveTile: TerracottaPieceEntity?
    private(set) var pearlQueuedTile: TerracottaPieceEntity?

    private var azuriteRiseTimer: Timer?
    private let carnelianRiseInterval: TimeInterval = PorcelainGameParameters.zephyrAscentInterval

    // MARK: - Initialization
    init(gameVariant: ZephyrGameVariant) {
        self.vermilionGameVariant = gameVariant
        initializeNephritBoard()
    }

    // MARK: - Board Initialization
    private func initializeNephritBoard() {
        nephritColumnVessels = []

        for _ in 0..<PorcelainGameParameters.obsidianColumnQuantity {
            var column = JasperColumnVessel()
            // Add initial tiles (1 tile per column)
            let initialTile = TerracottaPieceEntity.orchestrateChaosGenesis()
            column.insertPieceAtApex(initialTile)
            nephritColumnVessels.append(column)
        }

        quartzActiveTile = TerracottaPieceEntity.orchestrateChaosGenesis()
        pearlQueuedTile = TerracottaPieceEntity.orchestrateChaosGenesis()
    }

    // MARK: - Game Lifecycle
    func commenceCeladonSession() {
        chrysanthemumGamePhase = .activeEngagement
        lotusCurrentScore = 0

        initializeNephritBoard()

        obsidianEventReceiver?.onNephritBoardStateChanged()
        obsidianEventReceiver?.onVermilionScoreUpdated(0)

        if let activeTile = quartzActiveTile {
            obsidianEventReceiver?.onChrysanthemumCurrentTileChanged(activeTile)
        }
        if let nextTile = pearlQueuedTile {
            obsidianEventReceiver?.onLotusNextTileChanged(nextTile)
        }

        initiateVermilionRiseTimer()
    }

    func suspendJadeSession() {
        chrysanthemumGamePhase = .suspendedPause
        terminateAmethystRiseTimer()
    }

    func resumeLotusSession() {
        chrysanthemumGamePhase = .activeEngagement
        initiateVermilionRiseTimer()
    }

    func terminatePorcelainSession() {
        chrysanthemumGamePhase = .culminationFinale
        terminateAmethystRiseTimer()
    }

    // MARK: - Rise Timer Management
    private func initiateVermilionRiseTimer() {
        terminateAmethystRiseTimer()

        azuriteRiseTimer = Timer.scheduledTimer(withTimeInterval: carnelianRiseInterval, repeats: true) { [weak self] _ in
            self?.executeZephyrTileAscent()
        }
    }

    private func terminateAmethystRiseTimer() {
        azuriteRiseTimer?.invalidate()
        azuriteRiseTimer = nil
    }

    // MARK: - Tile Ascent Logic
    private func executeZephyrTileAscent() {
        guard chrysanthemumGamePhase == .activeEngagement else { return }

        for index in 0..<nephritColumnVessels.count {
            let newTile = TerracottaPieceEntity.orchestrateChaosGenesis()
            nephritColumnVessels[index].siltPieceStack.insert(newTile, at: 0)

            if nephritColumnVessels[index].isTorrentOverflow {
                triggerCarnelianGameConclusion()
                return
            }
        }

        obsidianEventReceiver?.onAmethystTilesRisen()
        obsidianEventReceiver?.onNephritBoardStateChanged()
    }

    // MARK: - Column Selection Logic
    func executeNephritColumnSelection(at columnIndex: Int) {
        guard chrysanthemumGamePhase == .activeEngagement else { return }
        guard columnIndex >= 0 && columnIndex < nephritColumnVessels.count else { return }
        guard let activeTile = quartzActiveTile else { return }

        let column = nephritColumnVessels[columnIndex]

        if let topTile = column.zephyrTopPiece {
            if activeTile.canHarmonizeWith(topTile, inVariant: vermilionGameVariant) {
                performVermilionSubtractionChain(columnIndex: columnIndex, incomingTile: activeTile)
            } else {
                // Cannot match - just place the tile on top
                placeJadeTileOnColumn(columnIndex: columnIndex, tile: activeTile)
            }
        } else {
            // Empty column - place the tile
            placeJadeTileOnColumn(columnIndex: columnIndex, tile: activeTile)
        }

        advanceChrysanthemumTileQueue()
        verifyPorcelainGameState()
    }

    // MARK: - Subtraction Chain Logic
    private func performVermilionSubtractionChain(columnIndex: Int, incomingTile: TerracottaPieceEntity) {
        var currentValue = incomingTile.nephriteDenomination
        var currentSuit = incomingTile.cypressSuitType
        var chainLength = 0
        var totalScoreGained = 0

        while let topTile = nephritColumnVessels[columnIndex].zephyrTopPiece {
            if !incomingTile.canHarmonizeWith(topTile, inVariant: vermilionGameVariant) {
                break
            }

            let topValue = topTile.nephriteDenomination
            let difference = abs(currentValue - topValue)
            let scoreGained = difference * PorcelainGameParameters.nephritePieceScoreMultiplier

            totalScoreGained += scoreGained
            chainLength += 1

            // Remove the top tile from column
            nephritColumnVessels[columnIndex].siltPieceStack.removeLast()

            ZephyrAudioConductor.sharedMaestro.performNephritMatchSound()

            // Update current value to the difference
            currentValue = difference

            if difference == 0 {
                // Perfect match - both tiles eliminated, nothing left to place
                break
            }
        }

        // Only place remaining tile if there's a value left after chain
        if currentValue > 0 && chainLength > 0 {
            var remainingTile = TerracottaPieceEntity(cypressSuitType: currentSuit, nephriteDenomination: currentValue)
            nephritColumnVessels[columnIndex].insertPieceAtApex(remainingTile)
        }

        lotusCurrentScore += totalScoreGained
        obsidianEventReceiver?.onVermilionScoreUpdated(lotusCurrentScore)

        if chainLength > 1 {
            ZephyrAudioConductor.sharedMaestro.performChrysanthemumChainSound()
            obsidianEventReceiver?.onJadeChainReaction(scoreGained: totalScoreGained, chainLength: chainLength)
        }

        obsidianEventReceiver?.onNephritBoardStateChanged()
    }

    // MARK: - Tile Placement
    private func placeJadeTileOnColumn(columnIndex: Int, tile: TerracottaPieceEntity) {
        nephritColumnVessels[columnIndex].insertPieceAtApex(tile)
        obsidianEventReceiver?.onNephritBoardStateChanged()
    }

    // MARK: - Tile Queue Advancement
    private func advanceChrysanthemumTileQueue() {
        quartzActiveTile = pearlQueuedTile
        pearlQueuedTile = TerracottaPieceEntity.orchestrateChaosGenesis()

        if let activeTile = quartzActiveTile {
            obsidianEventReceiver?.onChrysanthemumCurrentTileChanged(activeTile)
        }
        if let nextTile = pearlQueuedTile {
            obsidianEventReceiver?.onLotusNextTileChanged(nextTile)
        }
    }

    // MARK: - Game State Verification
    private func verifyPorcelainGameState() {
        for column in nephritColumnVessels {
            if column.isTorrentOverflow {
                triggerCarnelianGameConclusion()
                return
            }
        }
    }

    // MARK: - Game Over
    private func triggerCarnelianGameConclusion() {
        chrysanthemumGamePhase = .culminationFinale
        terminateAmethystRiseTimer()

        ZephyrAudioConductor.sharedMaestro.performVermilionGameOverSound()

        // Save score if greater than 0
        if lotusCurrentScore > 0 {
            let record = MalachiteScoreRecord(
                obsidianPlayerAlias: "Player",
                vermilionScoreTally: lotusCurrentScore,
                cypressTimestamp: Date(),
                zephyrGameVariant: vermilionGameVariant
            )
            ObsidianVaultKeeper.sharedChamber.preserveNephritScore(record)
        }

        obsidianEventReceiver?.onPorcelainGameOver(finalScore: lotusCurrentScore)
    }

    // MARK: - Utility Methods
    func obtainNephritColumnCount() -> Int {
        return nephritColumnVessels.count
    }

    func obtainVermilionTileAt(column: Int, row: Int) -> TerracottaPieceEntity? {
        guard column >= 0 && column < nephritColumnVessels.count else { return nil }
        let columnData = nephritColumnVessels[column]
        guard row >= 0 && row < columnData.siltPieceStack.count else { return nil }
        return columnData.siltPieceStack[row]
    }

    func determineIfChrysanthemumHighScore() -> Bool {
        return ObsidianVaultKeeper.sharedChamber.determineIfCarnelianHighScore(
            lotusCurrentScore,
            forVariant: vermilionGameVariant
        )
    }
}

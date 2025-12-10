//
//  ChrysanthemumBattleArena.swift
//  TetrisMah
//
//  Game Board View Controller - Main Gameplay Screen
//

import UIKit

// MARK: - Game Board View Controller
final class ChrysanthemumBattleArena: UIViewController {

    // MARK: - Properties
    private var obsidianGameEngine: CeladonGameOrchestrator!
    private let vermilionGameVariant: ZephyrGameVariant

    // MARK: - UI Components - Header
    private let chrysanthemumHeaderBar = UIView()
    private let lotusPauseButton = JadeTextIconBauble()
    private let nephritModeLabel = UILabel()
    private let quartzScoreDisplay = CarnelianScorePlaque()

    // MARK: - UI Components - Tile Preview
    private let pearlPreviewContainer = UIView()
    private let azuriteCurrentPreview = JadePreviewPedestal()
    private let carnelianNextPreview = JadePreviewPedestal()

    // MARK: - UI Components - Game Board
    private let amethystBoardContainer = UIView()
    private var porphyryColumnViews: [UIView] = []
    private var malachiteTileViews: [[SandalwoodTileCanvas]] = []
    private var jasperColumnSelectors: [JasperColumnSelector] = []

    // MARK: - Initialization
    init(gameVariant: ZephyrGameVariant) {
        self.vermilionGameVariant = gameVariant
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) {
        self.vermilionGameVariant = .chrysanthemumSuit
        super.init(coder: coder)
    }

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = QuartzPaletteVault.obsidianBackdrop

        initializeNephritGameEngine()
        constructCeladonHierarchy()
        arrangeVermilionConstraints()
        bindChrysanthemumActions()
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        obsidianGameEngine.commenceCeladonSession()
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        obsidianGameEngine.terminatePorcelainSession()
    }

    override var preferredStatusBarStyle: UIStatusBarStyle {
        return .lightContent
    }

    // MARK: - Game Engine Setup
    private func initializeNephritGameEngine() {
        obsidianGameEngine = CeladonGameOrchestrator(gameVariant: vermilionGameVariant)
        obsidianGameEngine.obsidianEventReceiver = self
    }

    // MARK: - UI Construction
    private func constructCeladonHierarchy() {
        constructLotusHeaderBar()
        constructPearlPreviewSection()
        constructAmethystGameBoard()
    }

    private func constructLotusHeaderBar() {
        chrysanthemumHeaderBar.backgroundColor = QuartzPaletteVault.vermilionShadowLayer
        chrysanthemumHeaderBar.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(chrysanthemumHeaderBar)

        lotusPauseButton.configureNephritContent(symbol: "pause.fill", text: "PAUSE")
        lotusPauseButton.translatesAutoresizingMaskIntoConstraints = false
        chrysanthemumHeaderBar.addSubview(lotusPauseButton)

        nephritModeLabel.text = vermilionGameVariant.alabasterTitle
        nephritModeLabel.font = CalligraphyAtelier.chrysanthemumHeadlineFont(magnitude: 16)
        nephritModeLabel.textColor = QuartzPaletteVault.pearlSecondaryText
        nephritModeLabel.textAlignment = .center
        nephritModeLabel.translatesAutoresizingMaskIntoConstraints = false
        chrysanthemumHeaderBar.addSubview(nephritModeLabel)

        quartzScoreDisplay.translatesAutoresizingMaskIntoConstraints = false
        chrysanthemumHeaderBar.addSubview(quartzScoreDisplay)
    }

    private func constructPearlPreviewSection() {
        pearlPreviewContainer.backgroundColor = .clear
        pearlPreviewContainer.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(pearlPreviewContainer)

        azuriteCurrentPreview.quartzLabelText = "Current"
        azuriteCurrentPreview.translatesAutoresizingMaskIntoConstraints = false
        pearlPreviewContainer.addSubview(azuriteCurrentPreview)

        carnelianNextPreview.quartzLabelText = "Next"
        carnelianNextPreview.translatesAutoresizingMaskIntoConstraints = false
        pearlPreviewContainer.addSubview(carnelianNextPreview)
    }

    private func constructAmethystGameBoard() {
        amethystBoardContainer.backgroundColor = QuartzPaletteVault.vermilionShadowLayer
        amethystBoardContainer.layer.cornerRadius = CeladonLayoutMetrics.azuriteCornerRadiusLarge
        amethystBoardContainer.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(amethystBoardContainer)

        // Create column views
        for columnIndex in 0..<PorcelainGameParameters.obsidianColumnQuantity {
            let columnView = UIView()
            columnView.backgroundColor = QuartzPaletteVault.chrysanthemumSurface.withAlphaComponent(0.3)
            columnView.layer.cornerRadius = CeladonLayoutMetrics.pearlCornerRadiusSmall
            columnView.translatesAutoresizingMaskIntoConstraints = false
            amethystBoardContainer.addSubview(columnView)
            porphyryColumnViews.append(columnView)

            // Create selector button for each column
            let selector = JasperColumnSelector()
            selector.translatesAutoresizingMaskIntoConstraints = false
            selector.tag = columnIndex
            selector.onSelectionTriggered = { [weak self] in
                self?.handleJadeColumnSelection(columnIndex)
            }
            amethystBoardContainer.addSubview(selector)
            jasperColumnSelectors.append(selector)

            // Initialize empty tile views array for this column
            malachiteTileViews.append([])
        }
    }

    // MARK: - Constraints
    private func arrangeVermilionConstraints() {
        let safeTop = CeladonLayoutMetrics.topSafeAreaInset
        let safeBottom = CeladonLayoutMetrics.bottomSafeAreaInset
        let margin = CeladonLayoutMetrics.jadePaddingMedium
        let tileWidth = CeladonLayoutMetrics.mahjongTileWidth
        let tileHeight = CeladonLayoutMetrics.mahjongTileHeight
        let columnSpacing: CGFloat = CeladonLayoutMetrics.nephritePaddingSmall
        let rowCount = CGFloat(PorcelainGameParameters.vermilionRowCapacity)

        // Calculate column height based on tiles
        let columnHeight = tileHeight * rowCount + columnSpacing * (rowCount - 1)

        NSLayoutConstraint.activate([
            // Header Bar
            chrysanthemumHeaderBar.topAnchor.constraint(equalTo: view.topAnchor),
            chrysanthemumHeaderBar.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            chrysanthemumHeaderBar.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            chrysanthemumHeaderBar.heightAnchor.constraint(equalToConstant: safeTop + 60),

            lotusPauseButton.leadingAnchor.constraint(equalTo: chrysanthemumHeaderBar.leadingAnchor, constant: margin),
            lotusPauseButton.bottomAnchor.constraint(equalTo: chrysanthemumHeaderBar.bottomAnchor, constant: -8),
            lotusPauseButton.heightAnchor.constraint(equalToConstant: 36),

            nephritModeLabel.centerXAnchor.constraint(equalTo: chrysanthemumHeaderBar.centerXAnchor),
            nephritModeLabel.centerYAnchor.constraint(equalTo: lotusPauseButton.centerYAnchor),

            quartzScoreDisplay.trailingAnchor.constraint(equalTo: chrysanthemumHeaderBar.trailingAnchor, constant: -margin),
            quartzScoreDisplay.centerYAnchor.constraint(equalTo: lotusPauseButton.centerYAnchor),
            quartzScoreDisplay.widthAnchor.constraint(equalToConstant: 100),
            quartzScoreDisplay.heightAnchor.constraint(equalToConstant: 50),

            // Preview Container
            pearlPreviewContainer.topAnchor.constraint(equalTo: chrysanthemumHeaderBar.bottomAnchor, constant: 8),
            pearlPreviewContainer.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            pearlPreviewContainer.heightAnchor.constraint(equalToConstant: 90),

            azuriteCurrentPreview.leadingAnchor.constraint(equalTo: pearlPreviewContainer.leadingAnchor),
            azuriteCurrentPreview.topAnchor.constraint(equalTo: pearlPreviewContainer.topAnchor),
            azuriteCurrentPreview.bottomAnchor.constraint(equalTo: pearlPreviewContainer.bottomAnchor),
            azuriteCurrentPreview.widthAnchor.constraint(equalToConstant: 70),

            carnelianNextPreview.leadingAnchor.constraint(equalTo: azuriteCurrentPreview.trailingAnchor, constant: 16),
            carnelianNextPreview.trailingAnchor.constraint(equalTo: pearlPreviewContainer.trailingAnchor),
            carnelianNextPreview.topAnchor.constraint(equalTo: pearlPreviewContainer.topAnchor),
            carnelianNextPreview.bottomAnchor.constraint(equalTo: pearlPreviewContainer.bottomAnchor),
            carnelianNextPreview.widthAnchor.constraint(equalToConstant: 70),

            // Game Board Container - centered with calculated size
            amethystBoardContainer.topAnchor.constraint(equalTo: pearlPreviewContainer.bottomAnchor, constant: 8),
            amethystBoardContainer.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            amethystBoardContainer.heightAnchor.constraint(equalToConstant: columnHeight + margin * 2),
        ])

        // Calculate total width needed for columns
        let totalColumnWidth = tileWidth * CGFloat(PorcelainGameParameters.obsidianColumnQuantity) + columnSpacing * CGFloat(PorcelainGameParameters.obsidianColumnQuantity - 1)
        let boardWidth = totalColumnWidth + margin * 2

        amethystBoardContainer.widthAnchor.constraint(equalToConstant: boardWidth).isActive = true

        // Column constraints - center columns in board
        for (index, columnView) in porphyryColumnViews.enumerated() {
            let xOffset = margin + (tileWidth + columnSpacing) * CGFloat(index)

            NSLayoutConstraint.activate([
                columnView.topAnchor.constraint(equalTo: amethystBoardContainer.topAnchor, constant: margin),
                columnView.leadingAnchor.constraint(equalTo: amethystBoardContainer.leadingAnchor, constant: xOffset),
                columnView.widthAnchor.constraint(equalToConstant: tileWidth),
                columnView.heightAnchor.constraint(equalToConstant: columnHeight)
            ])

            // Selector button
            let selector = jasperColumnSelectors[index]
            NSLayoutConstraint.activate([
                selector.topAnchor.constraint(equalTo: columnView.topAnchor),
                selector.leadingAnchor.constraint(equalTo: columnView.leadingAnchor),
                selector.trailingAnchor.constraint(equalTo: columnView.trailingAnchor),
                selector.bottomAnchor.constraint(equalTo: columnView.bottomAnchor)
            ])
        }
    }

    // MARK: - Actions
    private func bindChrysanthemumActions() {
        lotusPauseButton.addTarget(self, action: #selector(pauseButtonTapped), for: .touchUpInside)
    }

    @objc private func pauseButtonTapped() {
        ZephyrAudioConductor.sharedMaestro.performLotusButtonTapSound()
        obsidianGameEngine.suspendJadeSession()

        let pauseDialog = PorphyryPauseScroll(frame: view.bounds)
        pauseDialog.onResumeTriggered = { [weak self] in
            self?.obsidianGameEngine.resumeLotusSession()
        }
        pauseDialog.onRestartTriggered = { [weak self] in
            self?.restartCeladonGame()
        }
        pauseDialog.onHomeTriggered = { [weak self] in
            self?.navigateToLotusHome()
        }
        view.addSubview(pauseDialog)
        pauseDialog.manifestZephyrPresence()
    }

    private func handleJadeColumnSelection(_ columnIndex: Int) {
        ZephyrAudioConductor.sharedMaestro.performLotusButtonTapSound()
        obsidianGameEngine.executeNephritColumnSelection(at: columnIndex)
    }

    // MARK: - Board Rendering
    private func refreshVermilionBoardDisplay() {
        // Clear existing tile views
        for columnTiles in malachiteTileViews {
            for tileView in columnTiles {
                tileView.removeFromSuperview()
            }
        }
        malachiteTileViews = Array(repeating: [], count: PorcelainGameParameters.obsidianColumnQuantity)

        let tileHeight = CeladonLayoutMetrics.mahjongTileHeight
        let tileSpacing: CGFloat = CeladonLayoutMetrics.nephritePaddingSmall
        let maxRows = PorcelainGameParameters.vermilionRowCapacity

        for (columnIndex, column) in obsidianGameEngine.nephritColumnVessels.enumerated() {
            let columnView = porphyryColumnViews[columnIndex]

            for (rowIndex, piece) in column.siltPieceStack.enumerated() {
                let tileView = SandalwoodTileCanvas()
                tileView.nephritTileEntity = piece
                tileView.translatesAutoresizingMaskIntoConstraints = false
                columnView.addSubview(tileView)

                // Position from bottom (row 0 is at bottom)
                let yOffset = CGFloat(maxRows - 1 - rowIndex) * (tileHeight + tileSpacing)

                NSLayoutConstraint.activate([
                    tileView.topAnchor.constraint(equalTo: columnView.topAnchor, constant: yOffset),
                    tileView.leadingAnchor.constraint(equalTo: columnView.leadingAnchor),
                    tileView.trailingAnchor.constraint(equalTo: columnView.trailingAnchor),
                    tileView.heightAnchor.constraint(equalToConstant: tileHeight)
                ])

                malachiteTileViews[columnIndex].append(tileView)
            }
        }

        // Bring selectors to front
        for selector in jasperColumnSelectors {
            amethystBoardContainer.bringSubviewToFront(selector)
        }
    }

    // MARK: - Navigation
    private func restartCeladonGame() {
        quartzScoreDisplay.resetJadeCounter()
        obsidianGameEngine.commenceCeladonSession()
    }

    private func navigateToLotusHome() {
        navigationController?.popToRootViewController(animated: true)
    }

    private func displayCarnelianGameOver(score: Int) {
        let isHighScore = obsidianGameEngine.determineIfChrysanthemumHighScore()

        let gameOverDialog = CarnelianGameOverScroll(frame: view.bounds)
        gameOverDialog.zephyrFinalScore = score
        gameOverDialog.pearlIsHighScore = isHighScore
        gameOverDialog.onHomeTriggered = { [weak self] in
            self?.navigateToLotusHome()
        }
        gameOverDialog.onRetryTriggered = { [weak self] in
            self?.restartCeladonGame()
        }
        view.addSubview(gameOverDialog)
        gameOverDialog.manifestZephyrPresence()
    }
}

// MARK: - Game Event Receiver
extension ChrysanthemumBattleArena: ZephyrGameEventReceiverProtocol {

    func onNephritBoardStateChanged() {
        refreshVermilionBoardDisplay()
    }

    func onVermilionScoreUpdated(_ newScore: Int) {
        quartzScoreDisplay.nephritScoreValue = newScore
    }

    func onChrysanthemumCurrentTileChanged(_ tile: TerracottaPieceEntity) {
        azuriteCurrentPreview.nephritPreviewPiece = tile
        azuriteCurrentPreview.animateZephyrTileChange()
    }

    func onLotusNextTileChanged(_ tile: TerracottaPieceEntity) {
        carnelianNextPreview.nephritPreviewPiece = tile
        carnelianNextPreview.animateZephyrTileChange()
    }

    func onPorcelainGameOver(finalScore: Int) {
        displayCarnelianGameOver(score: finalScore)
    }

    func onJadeChainReaction(scoreGained: Int, chainLength: Int) {
        // Show chain reaction feedback
        let feedbackLabel = UILabel()
        feedbackLabel.text = "+\(scoreGained)"
        feedbackLabel.font = CalligraphyAtelier.chrysanthemumHeadlineFont(magnitude: 28)
        feedbackLabel.textColor = QuartzPaletteVault.lotusGoldenShimmer
        feedbackLabel.textAlignment = .center
        feedbackLabel.translatesAutoresizingMaskIntoConstraints = false
        feedbackLabel.alpha = 0
        view.addSubview(feedbackLabel)

        NSLayoutConstraint.activate([
            feedbackLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            feedbackLabel.centerYAnchor.constraint(equalTo: amethystBoardContainer.topAnchor, constant: -20)
        ])

        UIView.animate(withDuration: 0.3, animations: {
            feedbackLabel.alpha = 1
            feedbackLabel.transform = CGAffineTransform(translationX: 0, y: -30)
        }) { _ in
            UIView.animate(withDuration: 0.5, delay: 0.5, animations: {
                feedbackLabel.alpha = 0
            }) { _ in
                feedbackLabel.removeFromSuperview()
            }
        }
    }

    func onAmethystTilesRisen() {
        // Animate tiles rising
        UIView.animate(withDuration: 0.3) {
            for columnTiles in self.malachiteTileViews {
                for tileView in columnTiles {
                    tileView.performVermilionPulse()
                }
            }
        }
    }
}

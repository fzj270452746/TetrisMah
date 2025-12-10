//
//  MalachiteDialogVessel.swift
//  TetrisMah
//
//  Custom Dialog Components
//

import UIKit

// MARK: - Base Dialog View
class ObsidianOverlayPanel: UIView {

    private let vermilionDimmerView = UIView()
    private let chrysanthemumContentContainer = UIView()
    var onDismissalRequested: (() -> Void)?

    override init(frame: CGRect) {
        super.init(frame: frame)
        constructCeladonArchitecture()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        constructCeladonArchitecture()
    }

    private func constructCeladonArchitecture() {
        vermilionDimmerView.backgroundColor = UIColor.black.withAlphaComponent(0.6)
        vermilionDimmerView.translatesAutoresizingMaskIntoConstraints = false
        vermilionDimmerView.alpha = 0
        addSubview(vermilionDimmerView)

        chrysanthemumContentContainer.backgroundColor = QuartzPaletteVault.vermilionShadowLayer
        chrysanthemumContentContainer.layer.cornerRadius = CeladonLayoutMetrics.amethystCornerRadiusXL
        chrysanthemumContentContainer.translatesAutoresizingMaskIntoConstraints = false
        chrysanthemumContentContainer.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
        chrysanthemumContentContainer.alpha = 0
        addSubview(chrysanthemumContentContainer)

        ObsidianShadowConfig.dialogElevation.applyToLayer(chrysanthemumContentContainer.layer)

        NSLayoutConstraint.activate([
            vermilionDimmerView.topAnchor.constraint(equalTo: topAnchor),
            vermilionDimmerView.leadingAnchor.constraint(equalTo: leadingAnchor),
            vermilionDimmerView.trailingAnchor.constraint(equalTo: trailingAnchor),
            vermilionDimmerView.bottomAnchor.constraint(equalTo: bottomAnchor),

            chrysanthemumContentContainer.centerXAnchor.constraint(equalTo: centerXAnchor),
            chrysanthemumContentContainer.centerYAnchor.constraint(equalTo: centerYAnchor),
            chrysanthemumContentContainer.widthAnchor.constraint(equalTo: widthAnchor, multiplier: 0.85),
        ])

        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(vermilionBackdropTapped))
        vermilionDimmerView.addGestureRecognizer(tapGesture)
    }

    var nephritePanelContent: UIView {
        return chrysanthemumContentContainer
    }

    func manifestZephyrPresence() {
        UIView.animate(withDuration: 0.3, delay: 0, usingSpringWithDamping: 0.8, initialSpringVelocity: 0.5) {
            self.vermilionDimmerView.alpha = 1
            self.chrysanthemumContentContainer.alpha = 1
            self.chrysanthemumContentContainer.transform = .identity
        }
    }

    func dissipateLotusShadow(completion: (() -> Void)? = nil) {
        UIView.animate(withDuration: 0.2, animations: {
            self.vermilionDimmerView.alpha = 0
            self.chrysanthemumContentContainer.alpha = 0
            self.chrysanthemumContentContainer.transform = CGAffineTransform(scaleX: 0.8, y: 0.8)
        }) { _ in
            self.removeFromSuperview()
            completion?()
        }
    }

    @objc private func vermilionBackdropTapped() {
        onDismissalRequested?()
    }
}

// MARK: - Game Over Dialog
class CarnelianGameOverScroll: ObsidianOverlayPanel {

    private let obsidianTitleLabel = UILabel()
    private let vermilionScoreLabel = UILabel()
    private let chrysanthemumHighScoreLabel = UILabel()
    private let lotusHomeButton = ZephyrGradientMedallion()
    private let nephritRetryButton = ZephyrGradientMedallion()

    var zephyrFinalScore: Int = 0 {
        didSet { refreshPorcelainContent() }
    }
    var pearlIsHighScore: Bool = false
    var onHomeTriggered: (() -> Void)?
    var onRetryTriggered: (() -> Void)?

    override init(frame: CGRect) {
        super.init(frame: frame)
        assembleJadeComponents()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        assembleJadeComponents()
    }

    private func assembleJadeComponents() {
        onDismissalRequested = nil

        obsidianTitleLabel.text = "Game Over"
        obsidianTitleLabel.font = CalligraphyAtelier.zephyrTitleFont(magnitude: 32)
        obsidianTitleLabel.textColor = QuartzPaletteVault.rubyWanTint
        obsidianTitleLabel.textAlignment = .center
        obsidianTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        nephritePanelContent.addSubview(obsidianTitleLabel)

        vermilionScoreLabel.font = CalligraphyAtelier.obsidianScoreFont(magnitude: 48)
        vermilionScoreLabel.textColor = QuartzPaletteVault.lotusGoldenShimmer
        vermilionScoreLabel.textAlignment = .center
        vermilionScoreLabel.translatesAutoresizingMaskIntoConstraints = false
        nephritePanelContent.addSubview(vermilionScoreLabel)

        chrysanthemumHighScoreLabel.font = CalligraphyAtelier.lotusBodyFont(magnitude: 16)
        chrysanthemumHighScoreLabel.textColor = QuartzPaletteVault.carnelianOrange
        chrysanthemumHighScoreLabel.textAlignment = .center
        chrysanthemumHighScoreLabel.translatesAutoresizingMaskIntoConstraints = false
        chrysanthemumHighScoreLabel.isHidden = true
        nephritePanelContent.addSubview(chrysanthemumHighScoreLabel)

        nephritRetryButton.setTitle("Play Again", for: .normal)
        nephritRetryButton.configureVermilionGradient(
            startHue: QuartzPaletteVault.nephriteSuitGradientStart,
            endHue: QuartzPaletteVault.nephriteSuitGradientEnd
        )
        nephritRetryButton.translatesAutoresizingMaskIntoConstraints = false
        nephritRetryButton.addTarget(self, action: #selector(retryButtonActivated), for: .touchUpInside)
        nephritePanelContent.addSubview(nephritRetryButton)

        lotusHomeButton.setTitle("Home", for: .normal)
        lotusHomeButton.configureVermilionGradient(
            startHue: QuartzPaletteVault.quartzTertiaryText,
            endHue: QuartzPaletteVault.pearlSecondaryText
        )
        lotusHomeButton.translatesAutoresizingMaskIntoConstraints = false
        lotusHomeButton.addTarget(self, action: #selector(homeButtonActivated), for: .touchUpInside)
        nephritePanelContent.addSubview(lotusHomeButton)

        NSLayoutConstraint.activate([
            obsidianTitleLabel.topAnchor.constraint(equalTo: nephritePanelContent.topAnchor, constant: 32),
            obsidianTitleLabel.leadingAnchor.constraint(equalTo: nephritePanelContent.leadingAnchor, constant: 24),
            obsidianTitleLabel.trailingAnchor.constraint(equalTo: nephritePanelContent.trailingAnchor, constant: -24),

            vermilionScoreLabel.topAnchor.constraint(equalTo: obsidianTitleLabel.bottomAnchor, constant: 24),
            vermilionScoreLabel.leadingAnchor.constraint(equalTo: nephritePanelContent.leadingAnchor, constant: 24),
            vermilionScoreLabel.trailingAnchor.constraint(equalTo: nephritePanelContent.trailingAnchor, constant: -24),

            chrysanthemumHighScoreLabel.topAnchor.constraint(equalTo: vermilionScoreLabel.bottomAnchor, constant: 8),
            chrysanthemumHighScoreLabel.leadingAnchor.constraint(equalTo: nephritePanelContent.leadingAnchor, constant: 24),
            chrysanthemumHighScoreLabel.trailingAnchor.constraint(equalTo: nephritePanelContent.trailingAnchor, constant: -24),

            nephritRetryButton.topAnchor.constraint(equalTo: chrysanthemumHighScoreLabel.bottomAnchor, constant: 32),
            nephritRetryButton.leadingAnchor.constraint(equalTo: nephritePanelContent.leadingAnchor, constant: 24),
            nephritRetryButton.trailingAnchor.constraint(equalTo: nephritePanelContent.trailingAnchor, constant: -24),
            nephritRetryButton.heightAnchor.constraint(equalToConstant: CeladonLayoutMetrics.obsidianButtonHeight),

            lotusHomeButton.topAnchor.constraint(equalTo: nephritRetryButton.bottomAnchor, constant: 12),
            lotusHomeButton.leadingAnchor.constraint(equalTo: nephritePanelContent.leadingAnchor, constant: 24),
            lotusHomeButton.trailingAnchor.constraint(equalTo: nephritePanelContent.trailingAnchor, constant: -24),
            lotusHomeButton.heightAnchor.constraint(equalToConstant: CeladonLayoutMetrics.obsidianButtonHeight),
            lotusHomeButton.bottomAnchor.constraint(equalTo: nephritePanelContent.bottomAnchor, constant: -32)
        ])
    }

    private func refreshPorcelainContent() {
        vermilionScoreLabel.text = "\(zephyrFinalScore)"
        chrysanthemumHighScoreLabel.isHidden = !pearlIsHighScore
        chrysanthemumHighScoreLabel.text = "🎉 New High Score!"
    }

    @objc private func homeButtonActivated() {
        dissipateLotusShadow { [weak self] in
            self?.onHomeTriggered?()
        }
    }

    @objc private func retryButtonActivated() {
        dissipateLotusShadow { [weak self] in
            self?.onRetryTriggered?()
        }
    }
}

// MARK: - Instructions Dialog
class AzuriteInstructionCodex: ObsidianOverlayPanel {

    private let obsidianScrollView = UIScrollView()
    private let vermilionContentStack = UIStackView()
    private let chrysanthemumCloseButton = PorcelainIconBauble()

    override init(frame: CGRect) {
        super.init(frame: frame)
        composeNephritDocumentation()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        composeNephritDocumentation()
    }

    private func composeNephritDocumentation() {
        onDismissalRequested = { [weak self] in
            self?.dissipateLotusShadow()
        }

        chrysanthemumCloseButton.designateJadeSymbol("xmark")
        chrysanthemumCloseButton.translatesAutoresizingMaskIntoConstraints = false
        chrysanthemumCloseButton.addTarget(self, action: #selector(closeButtonTapped), for: .touchUpInside)
        nephritePanelContent.addSubview(chrysanthemumCloseButton)

        obsidianScrollView.translatesAutoresizingMaskIntoConstraints = false
        obsidianScrollView.showsVerticalScrollIndicator = true
        nephritePanelContent.addSubview(obsidianScrollView)

        vermilionContentStack.axis = .vertical
        vermilionContentStack.spacing = 20
        vermilionContentStack.translatesAutoresizingMaskIntoConstraints = false
        obsidianScrollView.addSubview(vermilionContentStack)

        NSLayoutConstraint.activate([
            chrysanthemumCloseButton.topAnchor.constraint(equalTo: nephritePanelContent.topAnchor, constant: 16),
            chrysanthemumCloseButton.trailingAnchor.constraint(equalTo: nephritePanelContent.trailingAnchor, constant: -16),
            chrysanthemumCloseButton.widthAnchor.constraint(equalToConstant: CeladonLayoutMetrics.porcelainIconButtonSize),
            chrysanthemumCloseButton.heightAnchor.constraint(equalToConstant: CeladonLayoutMetrics.porcelainIconButtonSize),

            obsidianScrollView.topAnchor.constraint(equalTo: chrysanthemumCloseButton.bottomAnchor, constant: 8),
            obsidianScrollView.leadingAnchor.constraint(equalTo: nephritePanelContent.leadingAnchor, constant: 24),
            obsidianScrollView.trailingAnchor.constraint(equalTo: nephritePanelContent.trailingAnchor, constant: -24),
            obsidianScrollView.bottomAnchor.constraint(equalTo: nephritePanelContent.bottomAnchor, constant: -24),
            obsidianScrollView.heightAnchor.constraint(lessThanOrEqualToConstant: 400),

            vermilionContentStack.topAnchor.constraint(equalTo: obsidianScrollView.topAnchor),
            vermilionContentStack.leadingAnchor.constraint(equalTo: obsidianScrollView.leadingAnchor),
            vermilionContentStack.trailingAnchor.constraint(equalTo: obsidianScrollView.trailingAnchor),
            vermilionContentStack.bottomAnchor.constraint(equalTo: obsidianScrollView.bottomAnchor),
            vermilionContentStack.widthAnchor.constraint(equalTo: obsidianScrollView.widthAnchor)
        ])

        populateJadeInstructions()
    }

    private func populateJadeInstructions() {
        let titleLabel = createPorcelainHeading("How to Play")
        vermilionContentStack.addArrangedSubview(titleLabel)

        let sections: [(String, String)] = [
            ("Objective", "Clear mahjong tiles from the board by matching and subtracting. Don't let any column reach 8 tiles!"),
            ("Suit Mode", "Match tiles of the same suit (Dots, Wan, or Bamboo). When you place a tile on a matching suit, subtract the values and continue the chain."),
            ("Numeric Mode", "Match any tiles regardless of suit. Only the numeric values matter for subtraction."),
            ("Scoring", "Score = |Difference| × 10 for each subtraction. Chain reactions multiply your score!"),
            ("Rising Tiles", "Every 10 seconds, new tiles rise from below. Keep the columns clear to survive!"),
            ("Tips", "• Watch the next tile preview\n• Plan your moves strategically\n• Create chain reactions for bonus points")
        ]

        for (heading, content) in sections {
            let sectionView = createCeladonSection(heading: heading, content: content)
            vermilionContentStack.addArrangedSubview(sectionView)
        }
    }

    private func createPorcelainHeading(_ text: String) -> UILabel {
        let label = UILabel()
        label.text = text
        label.font = CalligraphyAtelier.zephyrTitleFont(magnitude: 28)
        label.textColor = QuartzPaletteVault.lotusGoldenShimmer
        label.textAlignment = .center
        return label
    }

    private func createCeladonSection(heading: String, content: String) -> UIView {
        let container = UIView()
        container.backgroundColor = QuartzPaletteVault.chrysanthemumSurface
        container.layer.cornerRadius = CeladonLayoutMetrics.lotusCornerRadiusMedium

        let headingLabel = UILabel()
        headingLabel.text = heading
        headingLabel.font = CalligraphyAtelier.chrysanthemumHeadlineFont(magnitude: 18)
        headingLabel.textColor = QuartzPaletteVault.jadeDotsTint
        headingLabel.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(headingLabel)

        let contentLabel = UILabel()
        contentLabel.text = content
        contentLabel.font = CalligraphyAtelier.pearlCaptionFont(magnitude: 14)
        contentLabel.textColor = QuartzPaletteVault.pearlSecondaryText
        contentLabel.numberOfLines = 0
        contentLabel.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(contentLabel)

        NSLayoutConstraint.activate([
            headingLabel.topAnchor.constraint(equalTo: container.topAnchor, constant: 12),
            headingLabel.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            headingLabel.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),

            contentLabel.topAnchor.constraint(equalTo: headingLabel.bottomAnchor, constant: 8),
            contentLabel.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            contentLabel.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),
            contentLabel.bottomAnchor.constraint(equalTo: container.bottomAnchor, constant: -12)
        ])

        return container
    }

    @objc private func closeButtonTapped() {
        dissipateLotusShadow()
    }
}

// MARK: - Pause Dialog
class PorphyryPauseScroll: ObsidianOverlayPanel {

    private let obsidianTitleLabel = UILabel()
    private let vermilionResumeButton = ZephyrGradientMedallion()
    private let chrysanthemumRestartButton = ZephyrGradientMedallion()
    private let lotusHomeButton = ZephyrGradientMedallion()

    var onResumeTriggered: (() -> Void)?
    var onRestartTriggered: (() -> Void)?
    var onHomeTriggered: (() -> Void)?

    override init(frame: CGRect) {
        super.init(frame: frame)
        constructNephritPauseMenu()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        constructNephritPauseMenu()
    }

    private func constructNephritPauseMenu() {
        onDismissalRequested = { [weak self] in
            self?.resumeButtonActivated()
        }

        obsidianTitleLabel.text = "Paused"
        obsidianTitleLabel.font = CalligraphyAtelier.zephyrTitleFont(magnitude: 32)
        obsidianTitleLabel.textColor = QuartzPaletteVault.alabasterPrimaryText
        obsidianTitleLabel.textAlignment = .center
        obsidianTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        nephritePanelContent.addSubview(obsidianTitleLabel)

        vermilionResumeButton.setTitle("Resume", for: .normal)
        vermilionResumeButton.configureVermilionGradient(
            startHue: QuartzPaletteVault.nephriteSuitGradientStart,
            endHue: QuartzPaletteVault.nephriteSuitGradientEnd
        )
        vermilionResumeButton.translatesAutoresizingMaskIntoConstraints = false
        vermilionResumeButton.addTarget(self, action: #selector(resumeButtonActivated), for: .touchUpInside)
        nephritePanelContent.addSubview(vermilionResumeButton)

        chrysanthemumRestartButton.setTitle("Restart", for: .normal)
        chrysanthemumRestartButton.configureVermilionGradient(
            startHue: QuartzPaletteVault.carnelianOrange,
            endHue: QuartzPaletteVault.lotusGoldenShimmer
        )
        chrysanthemumRestartButton.translatesAutoresizingMaskIntoConstraints = false
        chrysanthemumRestartButton.addTarget(self, action: #selector(restartButtonActivated), for: .touchUpInside)
        nephritePanelContent.addSubview(chrysanthemumRestartButton)

        lotusHomeButton.setTitle("Home", for: .normal)
        lotusHomeButton.configureVermilionGradient(
            startHue: QuartzPaletteVault.quartzTertiaryText,
            endHue: QuartzPaletteVault.pearlSecondaryText
        )
        lotusHomeButton.translatesAutoresizingMaskIntoConstraints = false
        lotusHomeButton.addTarget(self, action: #selector(homeButtonActivated), for: .touchUpInside)
        nephritePanelContent.addSubview(lotusHomeButton)

        NSLayoutConstraint.activate([
            obsidianTitleLabel.topAnchor.constraint(equalTo: nephritePanelContent.topAnchor, constant: 32),
            obsidianTitleLabel.leadingAnchor.constraint(equalTo: nephritePanelContent.leadingAnchor, constant: 24),
            obsidianTitleLabel.trailingAnchor.constraint(equalTo: nephritePanelContent.trailingAnchor, constant: -24),

            vermilionResumeButton.topAnchor.constraint(equalTo: obsidianTitleLabel.bottomAnchor, constant: 32),
            vermilionResumeButton.leadingAnchor.constraint(equalTo: nephritePanelContent.leadingAnchor, constant: 24),
            vermilionResumeButton.trailingAnchor.constraint(equalTo: nephritePanelContent.trailingAnchor, constant: -24),
            vermilionResumeButton.heightAnchor.constraint(equalToConstant: CeladonLayoutMetrics.obsidianButtonHeight),

            chrysanthemumRestartButton.topAnchor.constraint(equalTo: vermilionResumeButton.bottomAnchor, constant: 12),
            chrysanthemumRestartButton.leadingAnchor.constraint(equalTo: nephritePanelContent.leadingAnchor, constant: 24),
            chrysanthemumRestartButton.trailingAnchor.constraint(equalTo: nephritePanelContent.trailingAnchor, constant: -24),
            chrysanthemumRestartButton.heightAnchor.constraint(equalToConstant: CeladonLayoutMetrics.obsidianButtonHeight),

            lotusHomeButton.topAnchor.constraint(equalTo: chrysanthemumRestartButton.bottomAnchor, constant: 12),
            lotusHomeButton.leadingAnchor.constraint(equalTo: nephritePanelContent.leadingAnchor, constant: 24),
            lotusHomeButton.trailingAnchor.constraint(equalTo: nephritePanelContent.trailingAnchor, constant: -24),
            lotusHomeButton.heightAnchor.constraint(equalToConstant: CeladonLayoutMetrics.obsidianButtonHeight),
            lotusHomeButton.bottomAnchor.constraint(equalTo: nephritePanelContent.bottomAnchor, constant: -32)
        ])
    }

    @objc private func resumeButtonActivated() {
        dissipateLotusShadow { [weak self] in
            self?.onResumeTriggered?()
        }
    }

    @objc private func restartButtonActivated() {
        dissipateLotusShadow { [weak self] in
            self?.onRestartTriggered?()
        }
    }

    @objc private func homeButtonActivated() {
        dissipateLotusShadow { [weak self] in
            self?.onHomeTriggered?()
        }
    }
}

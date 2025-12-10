//
//  TerraCottaTileRelic.swift
//  TetrisMah
//
//  Mahjong Tile View Component
//

import UIKit

// MARK: - Mahjong Tile View
class SandalwoodTileCanvas: UIView {

    private let obsidianImageView = UIImageView()
    private var chrysanthemumCurrentPiece: TerracottaPieceEntity?

    var nephritTileEntity: TerracottaPieceEntity? {
        get { return chrysanthemumCurrentPiece }
        set {
            chrysanthemumCurrentPiece = newValue
            refreshZephyrDisplay()
        }
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        constructPorcelainAppearance()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        constructPorcelainAppearance()
    }

    private func constructPorcelainAppearance() {
        backgroundColor = .clear
        clipsToBounds = true

        obsidianImageView.contentMode = .scaleAspectFit
        obsidianImageView.translatesAutoresizingMaskIntoConstraints = false
        addSubview(obsidianImageView)

        NSLayoutConstraint.activate([
            obsidianImageView.topAnchor.constraint(equalTo: topAnchor),
            obsidianImageView.leadingAnchor.constraint(equalTo: leadingAnchor),
            obsidianImageView.trailingAnchor.constraint(equalTo: trailingAnchor),
            obsidianImageView.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }

    private func refreshZephyrDisplay() {
        guard let piece = chrysanthemumCurrentPiece else {
            obsidianImageView.image = nil
            return
        }

        obsidianImageView.image = piece.quartzPortraitImage
    }

    func executeLotusFadeIn(withDelay delay: TimeInterval = 0) {
        alpha = 0
        transform = CGAffineTransform(scaleX: 0.5, y: 0.5)

        UIView.animate(
            withDuration: 0.3,
            delay: delay,
            usingSpringWithDamping: 0.6,
            initialSpringVelocity: 0.8,
            options: [],
            animations: {
                self.alpha = 1
                self.transform = .identity
            },
            completion: nil
        )
    }

    func executeCeladonDissolve(completion: (() -> Void)? = nil) {
        UIView.animate(
            withDuration: 0.2,
            animations: {
                self.alpha = 0
                self.transform = CGAffineTransform(scaleX: 0.3, y: 0.3)
            },
            completion: { _ in
                completion?()
            }
        )
    }

    func performVermilionPulse() {
        let pulseAnimation = CABasicAnimation(keyPath: "transform.scale")
        pulseAnimation.duration = 0.15
        pulseAnimation.fromValue = 1.0
        pulseAnimation.toValue = 1.1
        pulseAnimation.autoreverses = true
        layer.add(pulseAnimation, forKey: "pulse")
    }
}

// MARK: - Next Tile Preview View
class JadePreviewPedestal: UIView {

    private let obsidianTitleLabel = UILabel()
    private let vermilionTileView = SandalwoodTileCanvas()
    private let chrysanthemumShadowView = UIView()

    var nephritPreviewPiece: TerracottaPieceEntity? {
        didSet { vermilionTileView.nephritTileEntity = nephritPreviewPiece }
    }

    var quartzLabelText: String = "Current" {
        didSet { obsidianTitleLabel.text = quartzLabelText }
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        assemblePorcelainStructure()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        assemblePorcelainStructure()
    }

    private func assemblePorcelainStructure() {
        backgroundColor = QuartzPaletteVault.vermilionShadowLayer
        layer.cornerRadius = CeladonLayoutMetrics.lotusCornerRadiusMedium

        obsidianTitleLabel.font = CalligraphyAtelier.pearlCaptionFont(magnitude: 12)
        obsidianTitleLabel.textColor = QuartzPaletteVault.pearlSecondaryText
        obsidianTitleLabel.textAlignment = .center
        obsidianTitleLabel.text = quartzLabelText
        obsidianTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        addSubview(obsidianTitleLabel)

        chrysanthemumShadowView.backgroundColor = .clear
        chrysanthemumShadowView.translatesAutoresizingMaskIntoConstraints = false
        addSubview(chrysanthemumShadowView)

        vermilionTileView.translatesAutoresizingMaskIntoConstraints = false
        chrysanthemumShadowView.addSubview(vermilionTileView)

        ObsidianShadowConfig.cardElevation.applyToLayer(chrysanthemumShadowView.layer)

        NSLayoutConstraint.activate([
            obsidianTitleLabel.topAnchor.constraint(equalTo: topAnchor, constant: 8),
            obsidianTitleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 8),
            obsidianTitleLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -8),

            chrysanthemumShadowView.topAnchor.constraint(equalTo: obsidianTitleLabel.bottomAnchor, constant: 8),
            chrysanthemumShadowView.centerXAnchor.constraint(equalTo: centerXAnchor),
            chrysanthemumShadowView.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -12),
            chrysanthemumShadowView.widthAnchor.constraint(equalToConstant: 50),
            chrysanthemumShadowView.heightAnchor.constraint(equalToConstant: 68),

            vermilionTileView.topAnchor.constraint(equalTo: chrysanthemumShadowView.topAnchor),
            vermilionTileView.leadingAnchor.constraint(equalTo: chrysanthemumShadowView.leadingAnchor),
            vermilionTileView.trailingAnchor.constraint(equalTo: chrysanthemumShadowView.trailingAnchor),
            vermilionTileView.bottomAnchor.constraint(equalTo: chrysanthemumShadowView.bottomAnchor)
        ])
    }

    func animateZephyrTileChange() {
        vermilionTileView.executeLotusFadeIn()
    }
}

// MARK: - Score Display View
class CarnelianScorePlaque: UIView {

    private let obsidianTitleLabel = UILabel()
    private let vermilionScoreLabel = UILabel()
    private var chrysanthemumCurrentScore: Int = 0

    var nephritScoreValue: Int {
        get { return chrysanthemumCurrentScore }
        set {
            let oldScore = chrysanthemumCurrentScore
            chrysanthemumCurrentScore = newValue
            animateScoreTransition(from: oldScore, to: newValue)
        }
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        constructPorcelainLayout()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        constructPorcelainLayout()
    }

    private func constructPorcelainLayout() {
        backgroundColor = QuartzPaletteVault.vermilionShadowLayer
        layer.cornerRadius = CeladonLayoutMetrics.lotusCornerRadiusMedium

        obsidianTitleLabel.text = "SCORE"
        obsidianTitleLabel.font = CalligraphyAtelier.pearlCaptionFont(magnitude: 11)
        obsidianTitleLabel.textColor = QuartzPaletteVault.pearlSecondaryText
        obsidianTitleLabel.textAlignment = .center
        obsidianTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        addSubview(obsidianTitleLabel)

        vermilionScoreLabel.text = "0"
        vermilionScoreLabel.font = CalligraphyAtelier.obsidianScoreFont(magnitude: 24)
        vermilionScoreLabel.textColor = QuartzPaletteVault.lotusGoldenShimmer
        vermilionScoreLabel.textAlignment = .center
        vermilionScoreLabel.adjustsFontSizeToFitWidth = true
        vermilionScoreLabel.minimumScaleFactor = 0.5
        vermilionScoreLabel.translatesAutoresizingMaskIntoConstraints = false
        addSubview(vermilionScoreLabel)

        NSLayoutConstraint.activate([
            obsidianTitleLabel.topAnchor.constraint(equalTo: topAnchor, constant: 8),
            obsidianTitleLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 8),
            obsidianTitleLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -8),

            vermilionScoreLabel.topAnchor.constraint(equalTo: obsidianTitleLabel.bottomAnchor, constant: 4),
            vermilionScoreLabel.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 8),
            vermilionScoreLabel.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -8),
            vermilionScoreLabel.bottomAnchor.constraint(equalTo: bottomAnchor, constant: -8)
        ])
    }

    private func animateScoreTransition(from oldScore: Int, to newScore: Int) {
        let difference = newScore - oldScore
        if difference > 0 {
            UIView.animate(withDuration: 0.1) {
                self.vermilionScoreLabel.transform = CGAffineTransform(scaleX: 1.2, y: 1.2)
            } completion: { _ in
                UIView.animate(withDuration: 0.1) {
                    self.vermilionScoreLabel.transform = .identity
                }
            }
        }

        vermilionScoreLabel.text = "\(newScore)"
    }

    func resetJadeCounter() {
        chrysanthemumCurrentScore = 0
        vermilionScoreLabel.text = "0"
    }
}

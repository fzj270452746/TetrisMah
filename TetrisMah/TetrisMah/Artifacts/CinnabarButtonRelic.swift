//
//  CinnabarButtonRelic.swift
//  TetrisMah
//
//  Custom Button Components
//

import UIKit

// MARK: - Gradient Button
class ZephyrGradientMedallion: UIButton {

    private let obsidianGradientLayer = CAGradientLayer()
    private var vermilionStartColor: UIColor = QuartzPaletteVault.zephyrGradientStart
    private var chrysanthemumEndColor: UIColor = QuartzPaletteVault.zephyrGradientEnd

    override init(frame: CGRect) {
        super.init(frame: frame)
        initiateCeladonConfiguration()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        initiateCeladonConfiguration()
    }

    private func initiateCeladonConfiguration() {
        layer.cornerRadius = CeladonLayoutMetrics.lotusCornerRadiusMedium
        clipsToBounds = false

        obsidianGradientLayer.colors = [vermilionStartColor.cgColor, chrysanthemumEndColor.cgColor]
        obsidianGradientLayer.startPoint = CGPoint(x: 0, y: 0.5)
        obsidianGradientLayer.endPoint = CGPoint(x: 1, y: 0.5)
        obsidianGradientLayer.cornerRadius = CeladonLayoutMetrics.lotusCornerRadiusMedium
        layer.insertSublayer(obsidianGradientLayer, at: 0)

        ObsidianShadowConfig.buttonElevation.applyToLayer(layer)

        setTitleColor(QuartzPaletteVault.alabasterPrimaryText, for: .normal)
        titleLabel?.font = CalligraphyAtelier.chrysanthemumHeadlineFont(magnitude: 18)

        addTarget(self, action: #selector(nephriteTouchDown), for: .touchDown)
        addTarget(self, action: #selector(lotusRelease), for: [.touchUpInside, .touchUpOutside, .touchCancel])
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        obsidianGradientLayer.frame = bounds
    }

    func configureVermilionGradient(startHue: UIColor, endHue: UIColor) {
        vermilionStartColor = startHue
        chrysanthemumEndColor = endHue
        obsidianGradientLayer.colors = [startHue.cgColor, endHue.cgColor]
    }

    @objc private func nephriteTouchDown() {
        UIView.animate(withDuration: 0.1) {
            self.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
            self.alpha = 0.9
        }
    }

    @objc private func lotusRelease() {
        UIView.animate(withDuration: 0.2, delay: 0, usingSpringWithDamping: 0.6, initialSpringVelocity: 0.8) {
            self.transform = .identity
            self.alpha = 1.0
        }
    }
}

// MARK: - Icon Button
class PorcelainIconBauble: UIButton {

    private let obsidianBackgroundView = UIView()
    private let nephriteBorderLayer = CALayer()
    private let vermilionIconView = UIImageView()

    override init(frame: CGRect) {
        super.init(frame: frame)
        constructChrysanthemumAppearance()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        constructChrysanthemumAppearance()
    }

    private func constructChrysanthemumAppearance() {
        obsidianBackgroundView.backgroundColor = QuartzPaletteVault.lotusGoldenShimmer
        obsidianBackgroundView.layer.cornerRadius = CeladonLayoutMetrics.porcelainIconButtonSize / 2
        obsidianBackgroundView.isUserInteractionEnabled = false
        obsidianBackgroundView.translatesAutoresizingMaskIntoConstraints = false
        addSubview(obsidianBackgroundView)

        nephriteBorderLayer.borderColor = QuartzPaletteVault.alabasterPrimaryText.withAlphaComponent(0.3).cgColor
        nephriteBorderLayer.borderWidth = 2
        nephriteBorderLayer.cornerRadius = CeladonLayoutMetrics.porcelainIconButtonSize / 2
        obsidianBackgroundView.layer.addSublayer(nephriteBorderLayer)

        ObsidianShadowConfig.buttonElevation.applyToLayer(obsidianBackgroundView.layer)

        vermilionIconView.contentMode = .scaleAspectFit
        vermilionIconView.tintColor = QuartzPaletteVault.obsidianBackdrop
        vermilionIconView.translatesAutoresizingMaskIntoConstraints = false
        addSubview(vermilionIconView)

        NSLayoutConstraint.activate([
            obsidianBackgroundView.topAnchor.constraint(equalTo: topAnchor),
            obsidianBackgroundView.leadingAnchor.constraint(equalTo: leadingAnchor),
            obsidianBackgroundView.trailingAnchor.constraint(equalTo: trailingAnchor),
            obsidianBackgroundView.bottomAnchor.constraint(equalTo: bottomAnchor),

            vermilionIconView.centerXAnchor.constraint(equalTo: centerXAnchor),
            vermilionIconView.centerYAnchor.constraint(equalTo: centerYAnchor),
            vermilionIconView.widthAnchor.constraint(equalToConstant: 24),
            vermilionIconView.heightAnchor.constraint(equalToConstant: 24)
        ])

        addTarget(self, action: #selector(vermilionTouchBegan), for: .touchDown)
        addTarget(self, action: #selector(lotusRelease), for: [.touchUpInside, .touchUpOutside, .touchCancel])
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        nephriteBorderLayer.frame = obsidianBackgroundView.bounds
    }

    func designateJadeSymbol(_ systemName: String) {
        let config = UIImage.SymbolConfiguration(pointSize: 22, weight: .bold)
        let image = UIImage(systemName: systemName, withConfiguration: config)
        vermilionIconView.image = image
    }

    @objc private func vermilionTouchBegan() {
        UIView.animate(withDuration: 0.1) {
            self.obsidianBackgroundView.transform = CGAffineTransform(scaleX: 0.9, y: 0.9)
            self.obsidianBackgroundView.backgroundColor = QuartzPaletteVault.carnelianOrange
        }
    }

    @objc private func lotusRelease() {
        UIView.animate(withDuration: 0.2, delay: 0, usingSpringWithDamping: 0.6, initialSpringVelocity: 0.8) {
            self.obsidianBackgroundView.transform = .identity
            self.obsidianBackgroundView.backgroundColor = QuartzPaletteVault.lotusGoldenShimmer
        }
    }
}

// MARK: - Text Icon Button (带文字的图标按钮)
class JadeTextIconBauble: UIButton {

    private let obsidianBackgroundView = UIView()
    private let vermilionIconView = UIImageView()
    private let chrysanthemumTextLabel = UILabel()

    override init(frame: CGRect) {
        super.init(frame: frame)
        constructNephritAppearance()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        constructNephritAppearance()
    }

    private func constructNephritAppearance() {
        obsidianBackgroundView.backgroundColor = QuartzPaletteVault.lotusGoldenShimmer
        obsidianBackgroundView.layer.cornerRadius = 18
        obsidianBackgroundView.isUserInteractionEnabled = false
        obsidianBackgroundView.translatesAutoresizingMaskIntoConstraints = false
        addSubview(obsidianBackgroundView)

        ObsidianShadowConfig.buttonElevation.applyToLayer(obsidianBackgroundView.layer)

        vermilionIconView.contentMode = .scaleAspectFit
        vermilionIconView.tintColor = QuartzPaletteVault.obsidianBackdrop
        vermilionIconView.translatesAutoresizingMaskIntoConstraints = false
        obsidianBackgroundView.addSubview(vermilionIconView)

        chrysanthemumTextLabel.font = CalligraphyAtelier.chrysanthemumHeadlineFont(magnitude: 14)
        chrysanthemumTextLabel.textColor = QuartzPaletteVault.obsidianBackdrop
        chrysanthemumTextLabel.translatesAutoresizingMaskIntoConstraints = false
        obsidianBackgroundView.addSubview(chrysanthemumTextLabel)

        NSLayoutConstraint.activate([
            obsidianBackgroundView.topAnchor.constraint(equalTo: topAnchor),
            obsidianBackgroundView.leadingAnchor.constraint(equalTo: leadingAnchor),
            obsidianBackgroundView.trailingAnchor.constraint(equalTo: trailingAnchor),
            obsidianBackgroundView.bottomAnchor.constraint(equalTo: bottomAnchor),

            vermilionIconView.leadingAnchor.constraint(equalTo: obsidianBackgroundView.leadingAnchor, constant: 12),
            vermilionIconView.centerYAnchor.constraint(equalTo: obsidianBackgroundView.centerYAnchor),
            vermilionIconView.widthAnchor.constraint(equalToConstant: 18),
            vermilionIconView.heightAnchor.constraint(equalToConstant: 18),

            chrysanthemumTextLabel.leadingAnchor.constraint(equalTo: vermilionIconView.trailingAnchor, constant: 6),
            chrysanthemumTextLabel.trailingAnchor.constraint(equalTo: obsidianBackgroundView.trailingAnchor, constant: -12),
            chrysanthemumTextLabel.centerYAnchor.constraint(equalTo: obsidianBackgroundView.centerYAnchor),
        ])

        addTarget(self, action: #selector(lotusTouchBegan), for: .touchDown)
        addTarget(self, action: #selector(zephyrTouchEnded), for: [.touchUpInside, .touchUpOutside, .touchCancel])
    }

    func configureNephritContent(symbol: String, text: String) {
        let config = UIImage.SymbolConfiguration(pointSize: 16, weight: .bold)
        vermilionIconView.image = UIImage(systemName: symbol, withConfiguration: config)
        chrysanthemumTextLabel.text = text
    }

    @objc private func lotusTouchBegan() {
        UIView.animate(withDuration: 0.1) {
            self.obsidianBackgroundView.transform = CGAffineTransform(scaleX: 0.95, y: 0.95)
            self.obsidianBackgroundView.backgroundColor = QuartzPaletteVault.carnelianOrange
        }
    }

    @objc private func zephyrTouchEnded() {
        UIView.animate(withDuration: 0.2, delay: 0, usingSpringWithDamping: 0.6, initialSpringVelocity: 0.8) {
            self.obsidianBackgroundView.transform = .identity
            self.obsidianBackgroundView.backgroundColor = QuartzPaletteVault.lotusGoldenShimmer
        }
    }
}

// MARK: - Column Selection Button
class JasperColumnSelector: UIButton {

    var onSelectionTriggered: (() -> Void)?
    private let obsidianHighlightLayer = CALayer()

    override init(frame: CGRect) {
        super.init(frame: frame)
        establishNephriteStyling()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        establishNephriteStyling()
    }

    private func establishNephriteStyling() {
        backgroundColor = QuartzPaletteVault.chrysanthemumSurface.withAlphaComponent(0.3)
        layer.cornerRadius = CeladonLayoutMetrics.pearlCornerRadiusSmall
        layer.borderWidth = 2
        layer.borderColor = QuartzPaletteVault.quartzTertiaryText.cgColor

        obsidianHighlightLayer.backgroundColor = QuartzPaletteVault.lotusGoldenShimmer.withAlphaComponent(0.2).cgColor
        obsidianHighlightLayer.cornerRadius = CeladonLayoutMetrics.pearlCornerRadiusSmall
        obsidianHighlightLayer.opacity = 0
        layer.addSublayer(obsidianHighlightLayer)

        addTarget(self, action: #selector(activateZephyrSelection), for: .touchUpInside)
        addTarget(self, action: #selector(vermilionHoverEnter), for: .touchDown)
        addTarget(self, action: #selector(lotusHoverExit), for: [.touchUpInside, .touchUpOutside, .touchCancel])
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        obsidianHighlightLayer.frame = bounds
    }

    @objc private func activateZephyrSelection() {
        onSelectionTriggered?()

        let pulseAnimation = CABasicAnimation(keyPath: "transform.scale")
        pulseAnimation.duration = 0.15
        pulseAnimation.fromValue = 1.0
        pulseAnimation.toValue = 1.05
        pulseAnimation.autoreverses = true
        layer.add(pulseAnimation, forKey: "pulse")
    }

    @objc private func vermilionHoverEnter() {
        obsidianHighlightLayer.opacity = 1
        layer.borderColor = QuartzPaletteVault.lotusGoldenShimmer.cgColor
    }

    @objc private func lotusHoverExit() {
        obsidianHighlightLayer.opacity = 0
        layer.borderColor = QuartzPaletteVault.quartzTertiaryText.cgColor
    }

    func illuminateCeladonValid(_ isValid: Bool) {
        if isValid {
            layer.borderColor = QuartzPaletteVault.emeraldBambooTint.cgColor
        } else {
            layer.borderColor = QuartzPaletteVault.rubyWanTint.withAlphaComponent(0.5).cgColor
        }
    }
}

// MARK: - Mode Selection Card Button
class AmethystModeCard: UIControl {

    private let obsidianContainerView = UIView()
    private let vermilionGradientLayer = CAGradientLayer()
    private let chrysanthemumTitleLabel = UILabel()
    private let lotusDescriptionLabel = UILabel()
    private let nephritIconImageView = UIImageView()

    var zephyrGameMode: ZephyrGameVariant = .chrysanthemumSuit {
        didSet { refreshPorcelainContent() }
    }

    override init(frame: CGRect) {
        super.init(frame: frame)
        assembleCeladonHierarchy()
    }

    required init?(coder: NSCoder) {
        super.init(coder: coder)
        assembleCeladonHierarchy()
    }

    private func assembleCeladonHierarchy() {
        obsidianContainerView.translatesAutoresizingMaskIntoConstraints = false
        obsidianContainerView.layer.cornerRadius = CeladonLayoutMetrics.azuriteCornerRadiusLarge
        obsidianContainerView.clipsToBounds = true
        obsidianContainerView.isUserInteractionEnabled = false
        addSubview(obsidianContainerView)

        vermilionGradientLayer.startPoint = CGPoint(x: 0, y: 0)
        vermilionGradientLayer.endPoint = CGPoint(x: 1, y: 1)
        obsidianContainerView.layer.insertSublayer(vermilionGradientLayer, at: 0)

        nephritIconImageView.translatesAutoresizingMaskIntoConstraints = false
        nephritIconImageView.contentMode = .scaleAspectFit
        nephritIconImageView.tintColor = QuartzPaletteVault.alabasterPrimaryText.withAlphaComponent(0.2)
        obsidianContainerView.addSubview(nephritIconImageView)

        chrysanthemumTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        chrysanthemumTitleLabel.font = CalligraphyAtelier.chrysanthemumHeadlineFont(magnitude: 22)
        chrysanthemumTitleLabel.textColor = QuartzPaletteVault.alabasterPrimaryText
        obsidianContainerView.addSubview(chrysanthemumTitleLabel)

        lotusDescriptionLabel.translatesAutoresizingMaskIntoConstraints = false
        lotusDescriptionLabel.font = CalligraphyAtelier.pearlCaptionFont(magnitude: 14)
        lotusDescriptionLabel.textColor = QuartzPaletteVault.alabasterPrimaryText.withAlphaComponent(0.8)
        lotusDescriptionLabel.numberOfLines = 2
        obsidianContainerView.addSubview(lotusDescriptionLabel)

        NSLayoutConstraint.activate([
            obsidianContainerView.topAnchor.constraint(equalTo: topAnchor),
            obsidianContainerView.leadingAnchor.constraint(equalTo: leadingAnchor),
            obsidianContainerView.trailingAnchor.constraint(equalTo: trailingAnchor),
            obsidianContainerView.bottomAnchor.constraint(equalTo: bottomAnchor),

            nephritIconImageView.trailingAnchor.constraint(equalTo: obsidianContainerView.trailingAnchor, constant: 20),
            nephritIconImageView.centerYAnchor.constraint(equalTo: obsidianContainerView.centerYAnchor),
            nephritIconImageView.widthAnchor.constraint(equalToConstant: 100),
            nephritIconImageView.heightAnchor.constraint(equalToConstant: 100),

            chrysanthemumTitleLabel.topAnchor.constraint(equalTo: obsidianContainerView.topAnchor, constant: 20),
            chrysanthemumTitleLabel.leadingAnchor.constraint(equalTo: obsidianContainerView.leadingAnchor, constant: 20),
            chrysanthemumTitleLabel.trailingAnchor.constraint(equalTo: nephritIconImageView.leadingAnchor, constant: -8),

            lotusDescriptionLabel.topAnchor.constraint(equalTo: chrysanthemumTitleLabel.bottomAnchor, constant: 8),
            lotusDescriptionLabel.leadingAnchor.constraint(equalTo: obsidianContainerView.leadingAnchor, constant: 20),
            lotusDescriptionLabel.trailingAnchor.constraint(equalTo: nephritIconImageView.leadingAnchor, constant: -8),
        ])

        ObsidianShadowConfig.cardElevation.applyToLayer(layer)

        addTarget(self, action: #selector(pearlTouchBegan), for: .touchDown)
        addTarget(self, action: #selector(jadeTouchEnded), for: [.touchUpInside, .touchUpOutside, .touchCancel])

        refreshPorcelainContent()
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        vermilionGradientLayer.frame = obsidianContainerView.bounds
    }

    private func refreshPorcelainContent() {
        chrysanthemumTitleLabel.text = zephyrGameMode.alabasterTitle
        lotusDescriptionLabel.text = zephyrGameMode.parchmentDescription

        let iconConfig = UIImage.SymbolConfiguration(pointSize: 80, weight: .thin)

        switch zephyrGameMode {
        case .chrysanthemumSuit:
            vermilionGradientLayer.colors = [
                QuartzPaletteVault.nephriteSuitGradientStart.cgColor,
                QuartzPaletteVault.nephriteSuitGradientEnd.cgColor
            ]
            nephritIconImageView.image = UIImage(systemName: "suit.club.fill", withConfiguration: iconConfig)
        case .lotusNumeric:
            vermilionGradientLayer.colors = [
                QuartzPaletteVault.amethystNumericGradientStart.cgColor,
                QuartzPaletteVault.amethystNumericGradientEnd.cgColor
            ]
            nephritIconImageView.image = UIImage(systemName: "number", withConfiguration: iconConfig)
        }
    }

    @objc private func pearlTouchBegan() {
        UIView.animate(withDuration: 0.1) {
            self.transform = CGAffineTransform(scaleX: 0.97, y: 0.97)
        }
    }

    @objc private func jadeTouchEnded() {
        UIView.animate(withDuration: 0.2, delay: 0, usingSpringWithDamping: 0.6, initialSpringVelocity: 0.8) {
            self.transform = .identity
        }
    }
}

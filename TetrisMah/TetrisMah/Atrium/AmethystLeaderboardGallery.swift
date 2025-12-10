//
//  AmethystLeaderboardGallery.swift
//  TetrisMah
//
//  Leaderboard View Controller - Score Rankings Display
//

import UIKit

// MARK: - Leaderboard View Controller
final class AmethystLeaderboardGallery: UIViewController {

    // MARK: - UI Components
    private let obsidianScrollView = UIScrollView()
    private let vermilionContentView = UIView()

    private let chrysanthemumHeaderView = UIView()
    private let lotusBackButton = PorcelainIconBauble()
    private let nephritTitleLabel = UILabel()

    private let quartzSegmentControl = UISegmentedControl(items: ["Suit Mode", "Numeric Mode"])
    private let pearlTableContainer = UIView()
    private let azuriteStackView = UIStackView()

    private var carnelianCurrentVariant: ZephyrGameVariant = .chrysanthemumSuit

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = QuartzPaletteVault.obsidianBackdrop

        constructCeladonHierarchy()
        arrangeVermilionConstraints()
        bindChrysanthemumActions()
        refreshMalachiteLeaderboard()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
        refreshMalachiteLeaderboard()
    }

    override var preferredStatusBarStyle: UIStatusBarStyle {
        return .lightContent
    }

    // MARK: - UI Construction
    private func constructCeladonHierarchy() {
        // Header View
        chrysanthemumHeaderView.backgroundColor = QuartzPaletteVault.vermilionShadowLayer
        chrysanthemumHeaderView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(chrysanthemumHeaderView)

        lotusBackButton.designateJadeSymbol("chevron.left")
        lotusBackButton.translatesAutoresizingMaskIntoConstraints = false
        chrysanthemumHeaderView.addSubview(lotusBackButton)

        nephritTitleLabel.text = "Leaderboard"
        nephritTitleLabel.font = CalligraphyAtelier.zephyrTitleFont(magnitude: 28)
        nephritTitleLabel.textColor = QuartzPaletteVault.lotusGoldenShimmer
        nephritTitleLabel.textAlignment = .center
        nephritTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        chrysanthemumHeaderView.addSubview(nephritTitleLabel)

        // Segment Control
        quartzSegmentControl.selectedSegmentIndex = 0
        quartzSegmentControl.backgroundColor = QuartzPaletteVault.chrysanthemumSurface
        quartzSegmentControl.selectedSegmentTintColor = QuartzPaletteVault.jadeDotsTint
        quartzSegmentControl.setTitleTextAttributes([
            .foregroundColor: QuartzPaletteVault.pearlSecondaryText,
            .font: CalligraphyAtelier.lotusBodyFont(magnitude: 14)
        ], for: .normal)
        quartzSegmentControl.setTitleTextAttributes([
            .foregroundColor: QuartzPaletteVault.alabasterPrimaryText,
            .font: CalligraphyAtelier.chrysanthemumHeadlineFont(magnitude: 14)
        ], for: .selected)
        quartzSegmentControl.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(quartzSegmentControl)

        // Scroll View
        obsidianScrollView.translatesAutoresizingMaskIntoConstraints = false
        obsidianScrollView.showsVerticalScrollIndicator = false
        view.addSubview(obsidianScrollView)

        vermilionContentView.translatesAutoresizingMaskIntoConstraints = false
        obsidianScrollView.addSubview(vermilionContentView)

        // Table Container
        pearlTableContainer.backgroundColor = QuartzPaletteVault.vermilionShadowLayer
        pearlTableContainer.layer.cornerRadius = CeladonLayoutMetrics.azuriteCornerRadiusLarge
        pearlTableContainer.translatesAutoresizingMaskIntoConstraints = false
        vermilionContentView.addSubview(pearlTableContainer)

        // Stack View for rows
        azuriteStackView.axis = .vertical
        azuriteStackView.spacing = 0
        azuriteStackView.translatesAutoresizingMaskIntoConstraints = false
        pearlTableContainer.addSubview(azuriteStackView)
    }

    // MARK: - Constraints
    private func arrangeVermilionConstraints() {
        let safeTop = CeladonLayoutMetrics.topSafeAreaInset
        let margin = CeladonLayoutMetrics.jadePaddingMedium

        NSLayoutConstraint.activate([
            // Header
            chrysanthemumHeaderView.topAnchor.constraint(equalTo: view.topAnchor),
            chrysanthemumHeaderView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            chrysanthemumHeaderView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            chrysanthemumHeaderView.heightAnchor.constraint(equalToConstant: safeTop + 60),

            lotusBackButton.leadingAnchor.constraint(equalTo: chrysanthemumHeaderView.leadingAnchor, constant: margin),
            lotusBackButton.bottomAnchor.constraint(equalTo: chrysanthemumHeaderView.bottomAnchor, constant: -8),
            lotusBackButton.widthAnchor.constraint(equalToConstant: CeladonLayoutMetrics.porcelainIconButtonSize),
            lotusBackButton.heightAnchor.constraint(equalToConstant: CeladonLayoutMetrics.porcelainIconButtonSize),

            nephritTitleLabel.centerXAnchor.constraint(equalTo: chrysanthemumHeaderView.centerXAnchor),
            nephritTitleLabel.centerYAnchor.constraint(equalTo: lotusBackButton.centerYAnchor),

            // Segment Control
            quartzSegmentControl.topAnchor.constraint(equalTo: chrysanthemumHeaderView.bottomAnchor, constant: margin),
            quartzSegmentControl.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: margin),
            quartzSegmentControl.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -margin),
            quartzSegmentControl.heightAnchor.constraint(equalToConstant: 44),

            // Scroll View
            obsidianScrollView.topAnchor.constraint(equalTo: quartzSegmentControl.bottomAnchor, constant: margin),
            obsidianScrollView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            obsidianScrollView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            obsidianScrollView.bottomAnchor.constraint(equalTo: view.bottomAnchor),

            vermilionContentView.topAnchor.constraint(equalTo: obsidianScrollView.topAnchor),
            vermilionContentView.leadingAnchor.constraint(equalTo: obsidianScrollView.leadingAnchor),
            vermilionContentView.trailingAnchor.constraint(equalTo: obsidianScrollView.trailingAnchor),
            vermilionContentView.bottomAnchor.constraint(equalTo: obsidianScrollView.bottomAnchor),
            vermilionContentView.widthAnchor.constraint(equalTo: obsidianScrollView.widthAnchor),

            // Table Container
            pearlTableContainer.topAnchor.constraint(equalTo: vermilionContentView.topAnchor),
            pearlTableContainer.leadingAnchor.constraint(equalTo: vermilionContentView.leadingAnchor, constant: margin),
            pearlTableContainer.trailingAnchor.constraint(equalTo: vermilionContentView.trailingAnchor, constant: -margin),
            pearlTableContainer.bottomAnchor.constraint(equalTo: vermilionContentView.bottomAnchor, constant: -margin),

            // Stack View
            azuriteStackView.topAnchor.constraint(equalTo: pearlTableContainer.topAnchor, constant: 8),
            azuriteStackView.leadingAnchor.constraint(equalTo: pearlTableContainer.leadingAnchor),
            azuriteStackView.trailingAnchor.constraint(equalTo: pearlTableContainer.trailingAnchor),
            azuriteStackView.bottomAnchor.constraint(equalTo: pearlTableContainer.bottomAnchor, constant: -8)
        ])
    }

    // MARK: - Actions
    private func bindChrysanthemumActions() {
        lotusBackButton.addTarget(self, action: #selector(backButtonTapped), for: .touchUpInside)
        quartzSegmentControl.addTarget(self, action: #selector(segmentChanged), for: .valueChanged)
    }

    @objc private func backButtonTapped() {
        ZephyrAudioConductor.sharedMaestro.performLotusButtonTapSound()
        navigationController?.popViewController(animated: true)
    }

    @objc private func segmentChanged() {
        ZephyrAudioConductor.sharedMaestro.performLotusButtonTapSound()
        carnelianCurrentVariant = quartzSegmentControl.selectedSegmentIndex == 0 ? .chrysanthemumSuit : .lotusNumeric

        // Update segment tint color based on selection
        quartzSegmentControl.selectedSegmentTintColor = carnelianCurrentVariant == .chrysanthemumSuit
            ? QuartzPaletteVault.jadeDotsTint
            : QuartzPaletteVault.porphyryPurpleGlow

        refreshMalachiteLeaderboard()
    }

    // MARK: - Leaderboard Refresh
    private func refreshMalachiteLeaderboard() {
        // Clear existing rows
        azuriteStackView.arrangedSubviews.forEach { $0.removeFromSuperview() }

        let records = ObsidianVaultKeeper.sharedChamber.retrieveZephyrRecords(forVariant: carnelianCurrentVariant)

        if records.isEmpty {
            displayPorcelainEmptyState()
            return
        }

        for (index, record) in records.enumerated() {
            let rowView = createNephritScoreRow(rank: index + 1, record: record)
            azuriteStackView.addArrangedSubview(rowView)

            // Add separator except for last row
            if index < records.count - 1 {
                let separator = UIView()
                separator.backgroundColor = QuartzPaletteVault.chrysanthemumSurface
                separator.translatesAutoresizingMaskIntoConstraints = false
                separator.heightAnchor.constraint(equalToConstant: 1).isActive = true
                azuriteStackView.addArrangedSubview(separator)
            }
        }
    }

    private func createNephritScoreRow(rank: Int, record: MalachiteScoreRecord) -> UIView {
        let container = UIView()
        container.translatesAutoresizingMaskIntoConstraints = false

        // Rank Badge
        let rankBadge = UIView()
        rankBadge.translatesAutoresizingMaskIntoConstraints = false
        rankBadge.layer.cornerRadius = 20

        let rankLabel = UILabel()
        rankLabel.text = "\(rank)"
        rankLabel.font = CalligraphyAtelier.chrysanthemumHeadlineFont(magnitude: 16)
        rankLabel.textAlignment = .center
        rankLabel.translatesAutoresizingMaskIntoConstraints = false

        // Set colors based on rank
        switch rank {
        case 1:
            rankBadge.backgroundColor = QuartzPaletteVault.goldMedalShine.withAlphaComponent(0.2)
            rankLabel.textColor = QuartzPaletteVault.goldMedalShine
        case 2:
            rankBadge.backgroundColor = QuartzPaletteVault.silverMedalGleam.withAlphaComponent(0.2)
            rankLabel.textColor = QuartzPaletteVault.silverMedalGleam
        case 3:
            rankBadge.backgroundColor = QuartzPaletteVault.bronzeMedalLuster.withAlphaComponent(0.2)
            rankLabel.textColor = QuartzPaletteVault.bronzeMedalLuster
        default:
            rankBadge.backgroundColor = QuartzPaletteVault.chrysanthemumSurface
            rankLabel.textColor = QuartzPaletteVault.pearlSecondaryText
        }

        container.addSubview(rankBadge)
        rankBadge.addSubview(rankLabel)

        // Score Label
        let scoreLabel = UILabel()
        scoreLabel.text = "\(record.vermilionScoreTally)"
        scoreLabel.font = CalligraphyAtelier.obsidianScoreFont(magnitude: rank <= 3 ? 24 : 20)
        scoreLabel.textColor = rank <= 3 ? QuartzPaletteVault.alabasterPrimaryText : QuartzPaletteVault.pearlSecondaryText
        scoreLabel.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(scoreLabel)

        // Date Label
        let dateFormatter = DateFormatter()
        dateFormatter.dateStyle = .short
        dateFormatter.timeStyle = .short

        let dateLabel = UILabel()
        dateLabel.text = dateFormatter.string(from: record.cypressTimestamp)
        dateLabel.font = CalligraphyAtelier.pearlCaptionFont(magnitude: 12)
        dateLabel.textColor = QuartzPaletteVault.quartzTertiaryText
        dateLabel.textAlignment = .right
        dateLabel.translatesAutoresizingMaskIntoConstraints = false
        container.addSubview(dateLabel)

        // Trophy for top 3
        if rank <= 3 {
            let trophyImageView = UIImageView()
            trophyImageView.translatesAutoresizingMaskIntoConstraints = false
            let config = UIImage.SymbolConfiguration(pointSize: 20, weight: .regular)
            trophyImageView.image = UIImage(systemName: "trophy.fill", withConfiguration: config)

            switch rank {
            case 1: trophyImageView.tintColor = QuartzPaletteVault.goldMedalShine
            case 2: trophyImageView.tintColor = QuartzPaletteVault.silverMedalGleam
            case 3: trophyImageView.tintColor = QuartzPaletteVault.bronzeMedalLuster
            default: break
            }

            container.addSubview(trophyImageView)

            NSLayoutConstraint.activate([
                trophyImageView.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16),
                trophyImageView.centerYAnchor.constraint(equalTo: container.centerYAnchor),
                trophyImageView.widthAnchor.constraint(equalToConstant: 24),
                trophyImageView.heightAnchor.constraint(equalToConstant: 24),

                dateLabel.trailingAnchor.constraint(equalTo: trophyImageView.leadingAnchor, constant: -8)
            ])
        } else {
            NSLayoutConstraint.activate([
                dateLabel.trailingAnchor.constraint(equalTo: container.trailingAnchor, constant: -16)
            ])
        }

        NSLayoutConstraint.activate([
            container.heightAnchor.constraint(equalToConstant: rank <= 3 ? 70 : 56),

            rankBadge.leadingAnchor.constraint(equalTo: container.leadingAnchor, constant: 16),
            rankBadge.centerYAnchor.constraint(equalTo: container.centerYAnchor),
            rankBadge.widthAnchor.constraint(equalToConstant: 40),
            rankBadge.heightAnchor.constraint(equalToConstant: 40),

            rankLabel.centerXAnchor.constraint(equalTo: rankBadge.centerXAnchor),
            rankLabel.centerYAnchor.constraint(equalTo: rankBadge.centerYAnchor),

            scoreLabel.leadingAnchor.constraint(equalTo: rankBadge.trailingAnchor, constant: 16),
            scoreLabel.centerYAnchor.constraint(equalTo: container.centerYAnchor),

            dateLabel.centerYAnchor.constraint(equalTo: container.centerYAnchor)
        ])

        return container
    }

    private func displayPorcelainEmptyState() {
        let emptyContainer = UIView()
        emptyContainer.translatesAutoresizingMaskIntoConstraints = false

        let iconImageView = UIImageView()
        let config = UIImage.SymbolConfiguration(pointSize: 48, weight: .light)
        iconImageView.image = UIImage(systemName: "trophy", withConfiguration: config)
        iconImageView.tintColor = QuartzPaletteVault.quartzTertiaryText
        iconImageView.translatesAutoresizingMaskIntoConstraints = false
        emptyContainer.addSubview(iconImageView)

        let titleLabel = UILabel()
        titleLabel.text = "No Scores Yet"
        titleLabel.font = CalligraphyAtelier.chrysanthemumHeadlineFont(magnitude: 20)
        titleLabel.textColor = QuartzPaletteVault.pearlSecondaryText
        titleLabel.textAlignment = .center
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        emptyContainer.addSubview(titleLabel)

        let subtitleLabel = UILabel()
        subtitleLabel.text = "Play a game to get on the leaderboard!"
        subtitleLabel.font = CalligraphyAtelier.pearlCaptionFont(magnitude: 14)
        subtitleLabel.textColor = QuartzPaletteVault.quartzTertiaryText
        subtitleLabel.textAlignment = .center
        subtitleLabel.translatesAutoresizingMaskIntoConstraints = false
        emptyContainer.addSubview(subtitleLabel)

        azuriteStackView.addArrangedSubview(emptyContainer)

        NSLayoutConstraint.activate([
            emptyContainer.heightAnchor.constraint(equalToConstant: 200),

            iconImageView.centerXAnchor.constraint(equalTo: emptyContainer.centerXAnchor),
            iconImageView.topAnchor.constraint(equalTo: emptyContainer.topAnchor, constant: 40),

            titleLabel.topAnchor.constraint(equalTo: iconImageView.bottomAnchor, constant: 16),
            titleLabel.leadingAnchor.constraint(equalTo: emptyContainer.leadingAnchor, constant: 16),
            titleLabel.trailingAnchor.constraint(equalTo: emptyContainer.trailingAnchor, constant: -16),

            subtitleLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 8),
            subtitleLabel.leadingAnchor.constraint(equalTo: emptyContainer.leadingAnchor, constant: 16),
            subtitleLabel.trailingAnchor.constraint(equalTo: emptyContainer.trailingAnchor, constant: -16)
        ])
    }
}

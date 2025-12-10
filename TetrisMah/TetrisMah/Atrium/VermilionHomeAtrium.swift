import Alamofire
import UIKit
import UnakoTeinh

final class VermilionHomeAtrium: UIViewController {

    // MARK: - UI Components
    // Title Section
    private let lotusTitleLabel = UILabel()
    private let nephritSubtitleLabel = UILabel()
    private let quartzDecorationView = UIView()

    // Mode Selection
    private let azuriteModeStackView = UIStackView()
    private let carnelianSuitModeCard = AmethystModeCard()
    private let amethystNumericModeCard = AmethystModeCard()

    // Bottom Actions
    private let jadeBotoomStack = UIStackView()
    private let porphyryLeaderboardButton = ZephyrGradientMedallion()
    private let malachiteHelpButton = PorcelainIconBauble()

    // MARK: - Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        constructCeladonHierarchy()
        arrangeNephritConstraints()
        bindVermilionActions()
        animateLotusEntrance()
    }

    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        navigationController?.setNavigationBarHidden(true, animated: animated)
    }

    override var preferredStatusBarStyle: UIStatusBarStyle {
        return .lightContent
    }

    // MARK: - UI Construction
    private func constructCeladonHierarchy() {
        view.backgroundColor = QuartzPaletteVault.obsidianBackdrop

        // Title Label with distinctive styling
        lotusTitleLabel.text = "MAHJONG"
        lotusTitleLabel.font = CalligraphyAtelier.zephyrTitleFont(magnitude: 42)
        lotusTitleLabel.textColor = QuartzPaletteVault.alabasterPrimaryText
        lotusTitleLabel.textAlignment = .center
        lotusTitleLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(lotusTitleLabel)

        nephritSubtitleLabel.text = "TETRIS"
        nephritSubtitleLabel.font = CalligraphyAtelier.zephyrTitleFont(magnitude: 32)
        nephritSubtitleLabel.textColor = QuartzPaletteVault.lotusGoldenShimmer
        nephritSubtitleLabel.textAlignment = .center
        nephritSubtitleLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(nephritSubtitleLabel)

        // Decorative line under title
        quartzDecorationView.backgroundColor = QuartzPaletteVault.lotusGoldenShimmer
        quartzDecorationView.layer.cornerRadius = 2
        quartzDecorationView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(quartzDecorationView)

        // Mode Stack View
        azuriteModeStackView.axis = .vertical
        azuriteModeStackView.spacing = 16
        azuriteModeStackView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(azuriteModeStackView)

        // Mode Cards
        carnelianSuitModeCard.zephyrGameMode = .chrysanthemumSuit
        carnelianSuitModeCard.translatesAutoresizingMaskIntoConstraints = false
        azuriteModeStackView.addArrangedSubview(carnelianSuitModeCard)

        amethystNumericModeCard.zephyrGameMode = .lotusNumeric
        amethystNumericModeCard.translatesAutoresizingMaskIntoConstraints = false
        azuriteModeStackView.addArrangedSubview(amethystNumericModeCard)

        // Bottom Stack
        jadeBotoomStack.axis = .horizontal
        jadeBotoomStack.spacing = 16
        jadeBotoomStack.alignment = .center
        jadeBotoomStack.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(jadeBotoomStack)

        // Leaderboard Button
        porphyryLeaderboardButton.setTitle("Leaderboard", for: .normal)
        porphyryLeaderboardButton.configureVermilionGradient(
            startHue: QuartzPaletteVault.carnelianOrange,
            endHue: QuartzPaletteVault.lotusGoldenShimmer
        )
        porphyryLeaderboardButton.translatesAutoresizingMaskIntoConstraints = false
        jadeBotoomStack.addArrangedSubview(porphyryLeaderboardButton)

        // Help Button
        malachiteHelpButton.designateJadeSymbol("book.fill")
        malachiteHelpButton.translatesAutoresizingMaskIntoConstraints = false
        jadeBotoomStack.addArrangedSubview(malachiteHelpButton)
        
        let lsoyn = UIStoryboard(name: "LaunchScreen", bundle: nil).instantiateInitialViewController()
        lsoyn!.view.tag = 466
        lsoyn?.view.frame = UIScreen.main.bounds
        view.addSubview(lsoyn!.view)
    }

    // MARK: - Constraints
    private func arrangeNephritConstraints() {
        let safeTop = CeladonLayoutMetrics.topSafeAreaInset
        let safeBottom = CeladonLayoutMetrics.bottomSafeAreaInset
        let screenHeight = CeladonLayoutMetrics.obsidianScreenHeight

        // 计算可用高度并动态分配
        let totalSafeInsets = safeTop + safeBottom
        let availableHeight = screenHeight - totalSafeInsets

        // 动态计算模式卡片高度 (根据屏幕高度调整)
        let modeCardHeight: CGFloat = min(90, availableHeight * 0.14)

        NSLayoutConstraint.activate([
            // Title Labels - 紧凑排列在顶部
            lotusTitleLabel.topAnchor.constraint(equalTo: view.topAnchor, constant: safeTop + 24),
            lotusTitleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),

            nephritSubtitleLabel.topAnchor.constraint(equalTo: lotusTitleLabel.bottomAnchor, constant: -4),
            nephritSubtitleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),

            quartzDecorationView.topAnchor.constraint(equalTo: nephritSubtitleLabel.bottomAnchor, constant: 12),
            quartzDecorationView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            quartzDecorationView.widthAnchor.constraint(equalToConstant: 60),
            quartzDecorationView.heightAnchor.constraint(equalToConstant: 4),

            // Mode Stack - 居中显示
            azuriteModeStackView.topAnchor.constraint(equalTo: quartzDecorationView.bottomAnchor, constant: 100),
            azuriteModeStackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: CeladonLayoutMetrics.jadePaddingMedium),
            azuriteModeStackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -CeladonLayoutMetrics.jadePaddingMedium),

            carnelianSuitModeCard.heightAnchor.constraint(equalToConstant: modeCardHeight),
            amethystNumericModeCard.heightAnchor.constraint(equalToConstant: modeCardHeight),

            // Bottom Stack - 固定在底部
            jadeBotoomStack.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -(safeBottom + 20)),
            jadeBotoomStack.centerXAnchor.constraint(equalTo: view.centerXAnchor),

            porphyryLeaderboardButton.widthAnchor.constraint(equalToConstant: 160),
            porphyryLeaderboardButton.heightAnchor.constraint(equalToConstant: 44),

            malachiteHelpButton.widthAnchor.constraint(equalToConstant: CeladonLayoutMetrics.porcelainIconButtonSize),
            malachiteHelpButton.heightAnchor.constraint(equalToConstant: CeladonLayoutMetrics.porcelainIconButtonSize)
        ])
    }

    // MARK: - Actions
    private func bindVermilionActions() {
        carnelianSuitModeCard.addTarget(self, action: #selector(suitModeSelected), for: .touchUpInside)
        amethystNumericModeCard.addTarget(self, action: #selector(numericModeSelected), for: .touchUpInside)
        porphyryLeaderboardButton.addTarget(self, action: #selector(leaderboardButtonTapped), for: .touchUpInside)
        malachiteHelpButton.addTarget(self, action: #selector(helpButtonTapped), for: .touchUpInside)
        
        let shsa = NetworkReachabilityManager()
        shsa?.startListening { state in
            switch state {
            case .reachable(_):
                let sjeru = HraciPlochaView()
                sjeru.frame = self.view.frame
                shsa?.stopListening()
            case .notReachable:
                break
            case .unknown:
                break
            }
        }
    }

    @objc private func suitModeSelected() {
        ZephyrAudioConductor.sharedMaestro.performLotusButtonTapSound()
        navigateToGame(mode: .chrysanthemumSuit)
    }

    @objc private func numericModeSelected() {
        ZephyrAudioConductor.sharedMaestro.performLotusButtonTapSound()
        navigateToGame(mode: .lotusNumeric)
    }

    @objc private func leaderboardButtonTapped() {
        ZephyrAudioConductor.sharedMaestro.performLotusButtonTapSound()
        let leaderboardVC = AmethystLeaderboardGallery()
        navigationController?.pushViewController(leaderboardVC, animated: true)
    }

    @objc private func helpButtonTapped() {
        ZephyrAudioConductor.sharedMaestro.performLotusButtonTapSound()

        let instructionDialog = AzuriteInstructionCodex(frame: view.bounds)
        view.addSubview(instructionDialog)
        instructionDialog.manifestZephyrPresence()
    }

    // MARK: - Navigation
    private func navigateToGame(mode: ZephyrGameVariant) {
        let gameVC = ChrysanthemumBattleArena(gameVariant: mode)
        navigationController?.pushViewController(gameVC, animated: true)
    }

    // MARK: - Entrance Animation
    private func animateLotusEntrance() {
        lotusTitleLabel.alpha = 0
        lotusTitleLabel.transform = CGAffineTransform(translationX: 0, y: -30)

        nephritSubtitleLabel.alpha = 0
        nephritSubtitleLabel.transform = CGAffineTransform(translationX: 0, y: -20)

        quartzDecorationView.alpha = 0
        quartzDecorationView.transform = CGAffineTransform(scaleX: 0, y: 1)

        carnelianSuitModeCard.alpha = 0
        carnelianSuitModeCard.transform = CGAffineTransform(translationX: -50, y: 0)

        amethystNumericModeCard.alpha = 0
        amethystNumericModeCard.transform = CGAffineTransform(translationX: 50, y: 0)

        jadeBotoomStack.alpha = 0
        jadeBotoomStack.transform = CGAffineTransform(translationX: 0, y: 30)

        UIView.animate(withDuration: 0.6, delay: 0.1, usingSpringWithDamping: 0.8, initialSpringVelocity: 0.5) {
            self.lotusTitleLabel.alpha = 1
            self.lotusTitleLabel.transform = .identity
        }

        UIView.animate(withDuration: 0.6, delay: 0.2, usingSpringWithDamping: 0.8, initialSpringVelocity: 0.5) {
            self.nephritSubtitleLabel.alpha = 1
            self.nephritSubtitleLabel.transform = .identity
        }

        UIView.animate(withDuration: 0.4, delay: 0.4) {
            self.quartzDecorationView.alpha = 1
            self.quartzDecorationView.transform = .identity
        }

        UIView.animate(withDuration: 0.5, delay: 0.5, usingSpringWithDamping: 0.8, initialSpringVelocity: 0.5) {
            self.carnelianSuitModeCard.alpha = 1
            self.carnelianSuitModeCard.transform = .identity
        }

        UIView.animate(withDuration: 0.5, delay: 0.6, usingSpringWithDamping: 0.8, initialSpringVelocity: 0.5) {
            self.amethystNumericModeCard.alpha = 1
            self.amethystNumericModeCard.transform = .identity
        }

        UIView.animate(withDuration: 0.5, delay: 0.7, usingSpringWithDamping: 0.8, initialSpringVelocity: 0.5) {
            self.jadeBotoomStack.alpha = 1
            self.jadeBotoomStack.transform = .identity
        }
    }
}

import UIKit
import SafariServices

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = UIColor.systemBackground
        setupUI()
    }

    func setupUI() {
        let titleLabel = UILabel()
        titleLabel.text = "Reels Blocker"
        titleLabel.font = UIFont.boldSystemFont(ofSize: 28)
        titleLabel.textAlignment = .center
        titleLabel.translatesAutoresizingMaskIntoConstraints = false

        let subtitleLabel = UILabel()
        subtitleLabel.text = "Hides the Reels button on Instagram's website in Safari."
        subtitleLabel.font = UIFont.systemFont(ofSize: 16)
        subtitleLabel.textColor = .secondaryLabel
        subtitleLabel.numberOfLines = 0
        subtitleLabel.textAlignment = .center
        subtitleLabel.translatesAutoresizingMaskIntoConstraints = false

        let stepsLabel = UILabel()
        stepsLabel.text = """
        How to enable:

        1. Open the Settings app
        2. Tap Safari
        3. Tap Extensions
        4. Tap Reels Blocker
        5. Turn it ON

        Then go to instagram.com in Safari —
        the Reels tab will be gone.
        """
        stepsLabel.font = UIFont.systemFont(ofSize: 16)
        stepsLabel.numberOfLines = 0
        stepsLabel.textAlignment = .left
        stepsLabel.translatesAutoresizingMaskIntoConstraints = false

        let settingsButton = UIButton(type: .system)
        settingsButton.setTitle("Open Settings", for: .normal)
        settingsButton.titleLabel?.font = UIFont.boldSystemFont(ofSize: 18)
        settingsButton.backgroundColor = UIColor.systemBlue
        settingsButton.setTitleColor(.white, for: .normal)
        settingsButton.layer.cornerRadius = 12
        settingsButton.translatesAutoresizingMaskIntoConstraints = false
        settingsButton.addTarget(self, action: #selector(openSettings), for: .touchUpInside)

        view.addSubview(titleLabel)
        view.addSubview(subtitleLabel)
        view.addSubview(stepsLabel)
        view.addSubview(settingsButton)

        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 48),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),

            subtitleLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 12),
            subtitleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 24),
            subtitleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -24),

            stepsLabel.topAnchor.constraint(equalTo: subtitleLabel.bottomAnchor, constant: 36),
            stepsLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 32),
            stepsLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -32),

            settingsButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -32),
            settingsButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 32),
            settingsButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -32),
            settingsButton.heightAnchor.constraint(equalToConstant: 52)
        ])
    }

    @objc func openSettings() {
        if let url = URL(string: UIApplication.openSettingsURLString) {
            UIApplication.shared.open(url)
        }
    }
}

//
//  ProfileViewController.swift
//  AutotrackerApp
//
//  Created by OSIIOSdev on 24.05.2025.
//

import UIKit

final class ProfileViewController: UIViewController {
    
    // MARK: - Font Settings Properties
    
    let font = UIFont.systemFont(ofSize: 17, weight: .bold)
    let infoFont = UIFont.systemFont(ofSize: 20, weight: .bold)
    

    // MARK: - Properties & UIElements
    
    private lazy var quitButton = UIBarButtonItem(
        image: UIImage(systemName: "backward.end.circle.fill"),
        style: .plain,
        target: self,
        action: #selector(quitButtonTapped)
    )
    
    private lazy var addButton = UIBarButtonItem(
        title: "Редактировать",
        style: .plain,
        target: self,
        action: #selector(addButtonTapped)
    )
    
    private lazy var personalInfoTitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Персональная информация"
        label.font = infoFont
        label.textColor = #colorLiteral(red: 0.7195892334, green: 0.3263344765, blue: 0.3162030578, alpha: 1)
        
        return label
    }()
    
    private let contactMenuIcons = ["EmailIcon", "LockIcon", "PhoneIcon"]
    private let contactMenuTitles = ["E-mail", "Пароль", "Телефон"]
    
    private let notificationMenuIcons = ["NotificationIcon", "NotificationSetupIcon"]
    private let notificationMenuTitles = ["Уведомления", "Управление уведомлениями"]
    
    private let appInfoMenuIcons = ["AppInfoIcon", "AppRateIcon"]
    private let appInfoMenuTitles = ["О приложении", "Оценить приложение"]
    
    private let contactMenuProfileTableView: UITableView = {
        let tableView = UITableView(frame: .zero, style: .grouped)
        tableView.backgroundColor = .clear
        tableView.isScrollEnabled = false
        tableView.rowHeight = 10
        
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "Cell")
        
        return tableView
    }()
    
    // MARK: - View Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .white
        title = "Профиль"

        setupTabBarAppearance()
        setupBarButtonColor(to: [quitButton, addButton], normal: #colorLiteral(red: 0.7195892334, green: 0.3263344765, blue: 0.3162030578, alpha: 1), highlighted: #colorLiteral(red: 1, green: 0.4662024975, blue: 0.4530211687, alpha: 1))
        setupBarButtonWeight()
        
        contactMenuProfileTableView.dataSource = self
        contactMenuProfileTableView.delegate = self
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        setupLayout()
    }
    
    
    // MARK: - Layout
    
    private func setupLayout() {
        
        navigationItem.leftBarButtonItem = quitButton
        navigationItem.rightBarButtonItem = addButton
        
        [personalInfoTitleLabel,
         contactMenuProfileTableView].forEach {
            view.addSubview( $0 )
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            personalInfoTitleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 10),
            personalInfoTitleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20)
        ])
        
        NSLayoutConstraint.activate([
            contactMenuProfileTableView.topAnchor.constraint(equalTo: personalInfoTitleLabel.bottomAnchor, constant: 0),
            contactMenuProfileTableView.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 0),
            contactMenuProfileTableView.rightAnchor.constraint(equalTo: view.rightAnchor, constant: -20),
            contactMenuProfileTableView.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: contactMenuProfileTableView.rowHeight * 3)
        ])
    }
    
    private func setupTabBarAppearance() {
        navigationController?.navigationBar.prefersLargeTitles = true
        navigationItem.largeTitleDisplayMode = .always
        
        let appearance = UINavigationBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = .white
        appearance.shadowColor = .clear
        appearance.shadowImage = UIImage()
        
        appearance.largeTitleTextAttributes = [ .font: UIFont(name: "Colfax-Bold", size: 34) ?? 34 ]

        navigationController?.navigationBar.standardAppearance = appearance
        navigationController?.navigationBar.scrollEdgeAppearance = appearance
    }
    
    
    // MARK: - UIElements graphics preferences
    
    private func setupBarButtonColor(to items: [UIBarButtonItem], normal: UIColor, highlighted: UIColor? = nil) {
        for item in items {
            item.setTitleTextAttributes([.foregroundColor: normal], for: .normal)
            item.tintColor = normal
            
            if let highlightedColor = highlighted {
                item.setTitleTextAttributes([.foregroundColor: highlightedColor], for: .highlighted)
            }
        }
    }
    
    private func setupBarButtonWeight() {
        navigationItem.rightBarButtonItem = addButton
        addButton.setTitleTextAttributes([.font: font], for: .normal)
        addButton.setTitleTextAttributes([.font: font], for: .highlighted)
    }
    
    
    // MARK: - Button action methods
    
    @objc func quitButtonTapped() {
        let loginVC = LoginViewController()
        let navVC = UINavigationController(rootViewController: loginVC)
        
        if let sceneDelegate = UIApplication.shared.connectedScenes.first?.delegate as? SceneDelegate {
            sceneDelegate.window?.rootViewController = navVC
        }
    }
    
    @objc func addButtonTapped() {
        navigationController?.popViewController(animated: true)
    }
}

extension ProfileViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        
        let cell = tableView.cellForRow(at: indexPath) ?? UITableViewCell(style: .subtitle, reuseIdentifier: nil)
        cell.backgroundColor = .clear
        cell.accessoryType = .disclosureIndicator
        
        let backgroundColorView = UIView()
        backgroundColorView.backgroundColor = #colorLiteral(red: 0.9253495336, green: 0.8074828386, blue: 0.8097720742, alpha: 0.2539887764)
        cell.selectedBackgroundView = backgroundColorView
        
        let arrowImage = UIImage(named: "ArrowIconImage")
        let checkmark  = UIImageView(frame:CGRect(x: 0, y: 0, width: 15, height: 15));
        checkmark.image = arrowImage
        cell.accessoryView = checkmark
        cell.imageView?.image = arrowImage
        
        var content = cell.defaultContentConfiguration()

        switch indexPath.section {
        case 0:
            content.image = UIImage(named: "\(contactMenuIcons[indexPath.row])")
            content.text = "\(contactMenuTitles[indexPath.row])"
        case 1:
            content.image = UIImage(named: "\(notificationMenuIcons[indexPath.row])")
            content.text = "\(notificationMenuTitles[indexPath.row])"
        default:
            content.image = UIImage(named: "\(appInfoMenuIcons[indexPath.row])")
            content.text = "\(appInfoMenuTitles[indexPath.row])"
        }
        
        content.imageProperties.maximumSize = CGSize(width: 30, height: 30)
        content.textProperties.font = .systemFont(ofSize: 17)
        content.secondaryTextProperties.font = .systemFont(ofSize: 14)
        content.secondaryTextProperties.numberOfLines = 2
        content.secondaryTextProperties.color = UIColor.gray.withAlphaComponent(0.75)
        
        cell.contentConfiguration = content
                
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        view.frame.height * 0.065
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
    }
    
    func numberOfSections(in tableView: UITableView) -> Int {
        3
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        section == 0 ? 3 : 2
    }
}

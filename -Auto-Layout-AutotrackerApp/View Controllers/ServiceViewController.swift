//
//  ServiceViewController.swift
//  AutotrackerApp
//
//  Created by OSIIOSdev on 24.05.2025.
//

import UIKit

final class ServiceViewController: UIViewController {
    
    // MARK: - Font Settings Properties
    
    let font = UIFont.systemFont(ofSize: 17, weight: .bold)
    let autoLabelFont = UIFont.systemFont(ofSize: 20, weight: .bold)
    
    
    // MARK: - Properties & UIElements
    
    private lazy var usernameButton = UIBarButtonItem(
        title: "UserName",
        style: .plain,
        target: self,
        action: #selector(usernameButtonTapped)
    )
    
    private lazy var addButton = UIBarButtonItem(
        title: "Добавить",
        style: .plain,
        target: self,
        action: #selector(addButtonTapped)
    )
    
    private lazy var serviceTitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Сервисные центры"
        label.font = autoLabelFont
        label.textColor = #colorLiteral(red: 0.7195892334, green: 0.3263344765, blue: 0.3162030578, alpha: 1)
        
        return label
    }()
    
    private let serviceCentersMenuTableView: UITableView = {
        let tableView = UITableView()
        tableView.backgroundColor = .clear
        tableView.isScrollEnabled = false
        
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "serviceCentersCell")
        
        return tableView
    }()
    
    private let serviceCentersMenuIcons = ["AutopilotLogoImage", "VagTechLogoImage", "AutorusLogoImage"]
    private let serviceCentersMenuTitles = ["Автопилот Енисейская", "ВагТехник", "АВТОРУСЬ Ауди Запад"]
    private let serviceCentersMenuSubTitles = ["Енисейская ул., 7, корп. 3, стр. 5, Москва",
                                 "Декабристов ул., 51, стр. 39, Москва",
                                 "МКАД, 51-й километр, 10, Москва"]
    
    private let partsStoresMenuIcons = ["ExistLogoImage", "AutodocLogoImage", "BlackTyresLogoImage"]
    private let partsStoresMenuTitles = ["EXIST.RU", "AutoDoc.ru", "BlackTyres.ru"]
    private let partsStoresMenuSubTitles = ["ул. Мира, д.30, Мытищи", "ул. Колпакова, 25, Мытищи", "Ярославское ш., 1, Мытищи"]
    
    private lazy var partsStoresTitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Магазины автозапчастей"
        label.font = autoLabelFont
        label.textColor = #colorLiteral(red: 0.7195892334, green: 0.3263344765, blue: 0.3162030578, alpha: 1)
        
        return label
    }()
    
    private let partsStoresTableView: UITableView = {
        let tableView = UITableView()
        tableView.backgroundColor = .clear
        tableView.isScrollEnabled = false
        
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "partsStoresCell")
        
        return tableView
    }()
    
    
    // MARK: - View Lifecycle

    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .white
        title = "Сервис"

        setupTabBarAppearance()
        
        setupBarButtonColor(to: [usernameButton, addButton], normal: #colorLiteral(red: 0.7195892334, green: 0.3263344765, blue: 0.3162030578, alpha: 1), highlighted: #colorLiteral(red: 1, green: 0.4662024975, blue: 0.4530211687, alpha: 1))
        setupBarButtonWeight()
        
        serviceCentersMenuTableView.dataSource = self
        serviceCentersMenuTableView.delegate = self
        
        partsStoresTableView.dataSource = self
        partsStoresTableView.delegate = self
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        setupLayout()
    }
    
    
    // MARK: - Layout
    
    private func setupLayout() {
        [serviceTitleLabel, partsStoresTitleLabel,
         serviceCentersMenuTableView, partsStoresTableView].forEach {
            view.addSubview( $0 )
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            serviceTitleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 10),
            serviceTitleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20)
        ])
        
        NSLayoutConstraint.activate([
            serviceCentersMenuTableView.topAnchor.constraint(equalTo: serviceTitleLabel.bottomAnchor, constant: 20),
            serviceCentersMenuTableView.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 0),
            serviceCentersMenuTableView.rightAnchor.constraint(equalTo: view.rightAnchor, constant: -20),
            serviceCentersMenuTableView.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.065 * 3)
        ])

        NSLayoutConstraint.activate([
            partsStoresTitleLabel.topAnchor.constraint(equalTo: serviceCentersMenuTableView.bottomAnchor, constant: 20),
            partsStoresTitleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20)
        ])
        
        NSLayoutConstraint.activate([
            partsStoresTableView.topAnchor.constraint(equalTo: partsStoresTitleLabel.bottomAnchor, constant: 20),
            partsStoresTableView.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 0),
            partsStoresTableView.rightAnchor.constraint(equalTo: view.rightAnchor, constant: -20),
            partsStoresTableView.heightAnchor.constraint(equalTo: view.heightAnchor, multiplier: 0.065 * 3)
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
        navigationItem.leftBarButtonItem = usernameButton
        usernameButton.setTitleTextAttributes([.font: font], for: .normal)
        usernameButton.setTitleTextAttributes([.font: font], for: .highlighted)
        
        navigationItem.rightBarButtonItem = addButton
        addButton.setTitleTextAttributes([.font: font], for: .normal)
        addButton.setTitleTextAttributes([.font: font], for: .highlighted)
    }
        
        
    // MARK: - Button action methods
    
    @objc func usernameButtonTapped() {
        navigationController?.popViewController(animated: true)
    }
    
    
    @objc func addButtonTapped() {
        navigationController?.popViewController(animated: true)
    }

}

extension ServiceViewController: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.cellForRow(at: indexPath) ?? UITableViewCell(style: .subtitle, reuseIdentifier: nil)
        cell.backgroundColor = .clear
        cell.accessoryType = .disclosureIndicator
        
        let backgroundColorView = UIView()
        backgroundColorView.backgroundColor = #colorLiteral(red: 0.9253495336, green: 0.8074828386, blue: 0.8097720742, alpha: 0.2539887764)
        cell.selectedBackgroundView = backgroundColorView
        
        let ellipsesImage = UIImage(named: "EditEllipsesImage")
        let checkmark  = UIImageView(frame:CGRect(x: 0, y: 0, width: 20, height: 5));
        checkmark.image = ellipsesImage
        cell.accessoryView = checkmark
        cell.imageView?.image = ellipsesImage
        
        var content = cell.defaultContentConfiguration()

        switch tableView {
        case serviceCentersMenuTableView:
            content.image = UIImage(named: "\(serviceCentersMenuIcons[indexPath.row])")
            content.secondaryText = "\(serviceCentersMenuSubTitles[indexPath.row])"
            content.text = "\(serviceCentersMenuTitles[indexPath.row])"
        default:
            content.image = UIImage(named: "\(partsStoresMenuIcons[indexPath.row])")
            content.secondaryText = "\(partsStoresMenuSubTitles[indexPath.row])"
            content.text = "\(partsStoresMenuTitles[indexPath.row])"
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
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        3
    }
}

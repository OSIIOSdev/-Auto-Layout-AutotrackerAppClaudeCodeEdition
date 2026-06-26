//
//  GarageViewController.swift
//  AutotrackerApp
//
//  Created by OSIIOSdev on 24.05.2025.
//

import UIKit

final class GarageViewController: UIViewController {
    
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
    
    private lazy var garageTitleLabel: UILabel = {
        let label = UILabel()
        label.text = "Автомобили в гараже"
        label.font = autoLabelFont
        label.textColor = #colorLiteral(red: 0.7195892334, green: 0.3263344765, blue: 0.3162030578, alpha: 1)
        
        return label
    }()
    
    private let garageMenuTableView: UITableView = {
        let tableView = UITableView()
        tableView.backgroundColor = .clear
        tableView.isScrollEnabled = false
        
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "Cell")
        
        return tableView
    }()
    
    private lazy var carImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(named: "AudiQ8Image")
        imageView.layer.opacity = 0.1
        
        return imageView
    }()
    
    private let menuIcons = ["VWSmallLogoImage", "VWSmallLogoImage", "AudiSmallLogoImage"]
    private let menuTitles = ["VOLKSWAGEN POLO V SEDAN", "VOLKSWAGEN TOUAREG 3.2 V6", "AUDI Q8 45 TDI I"]
    private let menuSubTitles = ["XW8ZZZ61ZEG060237", "WVGZZZ7LZ5D065647", "AUDXXX4GX7K065650"]
    
    
    // MARK: - View Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .white
        title = "Гараж"

        setupTabBarAppearance()
        
        setupBarButtonColor(to: [usernameButton, addButton], normal: #colorLiteral(red: 0.7195892334, green: 0.3263344765, blue: 0.3162030578, alpha: 1), highlighted: #colorLiteral(red: 1, green: 0.4662024975, blue: 0.4530211687, alpha: 1))
        setupBarButtonWeight()
        
        garageMenuTableView.dataSource = self
        garageMenuTableView.delegate = self
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        setupLayout()
    }
    
    
    // MARK: - Layout
    
    private func setupLayout() {
        [carImageView,
         garageTitleLabel,
         garageMenuTableView
        ].forEach {
            view.addSubview( $0 )
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        NSLayoutConstraint.activate([
            garageTitleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 10),
            garageTitleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20)
        ])
        
        NSLayoutConstraint.activate([
            garageMenuTableView.topAnchor.constraint(equalTo: garageTitleLabel.bottomAnchor, constant: 20),
            garageMenuTableView.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 0),
            garageMenuTableView.rightAnchor.constraint(equalTo: view.rightAnchor, constant: -20),
            garageMenuTableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: 0)
        ])
        
        NSLayoutConstraint.activate([
            carImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            carImageView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            carImageView.heightAnchor.constraint(equalTo: carImageView.widthAnchor, multiplier: 0.475),
            carImageView.widthAnchor.constraint(equalTo: view.safeAreaLayoutGuide.widthAnchor, multiplier: 0.85)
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


extension GarageViewController: UITableViewDataSource, UITableViewDelegate {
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
        content.image = UIImage(named: "\(menuIcons[indexPath.row])")
        content.text = "\(menuTitles[indexPath.row])"
        content.secondaryText = "\(menuSubTitles[indexPath.row])"
        content.secondaryTextProperties.color = UIColor.gray.withAlphaComponent(0.75)
        content.imageProperties.maximumSize = CGSize(width: 30, height: 30)
        content.textProperties.font = .systemFont(ofSize: 17)
        content.secondaryTextProperties.font = .systemFont(ofSize: 14)
        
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

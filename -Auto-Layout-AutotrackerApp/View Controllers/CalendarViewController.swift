//
//  CalendarViewController.swift
//  AutotrackerApp
//
//  Created by OSIIOSdev on 24.05.2025.
//

import UIKit

final class CalendarViewController: UIViewController {
    
    let font = UIFont.systemFont(ofSize: 17, weight: .bold)

    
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
    
    private let replacementButtonStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.alignment = .fill
        stackView.distribution = .fillProportionally
        stackView.spacing = 5
        
        return stackView
    }()
    
    private var currentReplacementButton = UIButton()
    private var urgentReplacementButton = UIButton()
    private var controlReplacementButton = UIButton()
    
    
    
    // MARK: - View Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .white
        title = "Календарь"
        
        setupTabBarAppearance()
        setupBarButtonColor(to: [usernameButton, addButton], normal: #colorLiteral(red: 0.7195892334, green: 0.3263344765, blue: 0.3162030578, alpha: 1), highlighted: #colorLiteral(red: 1, green: 0.4662024975, blue: 0.4530211687, alpha: 1))
        setupBarButtonWeight()
        
        currentReplacementButton = setupReplacementButton(title: "Очередная замена", color: #colorLiteral(red: 0.8979792595, green: 0.6354500055, blue: 0.3253667951, alpha: 1))
        urgentReplacementButton = setupReplacementButton(title: "Срочная замена", color: #colorLiteral(red: 0.7020480037, green: 0.3058523834, blue: 0.3021130264, alpha: 1))
        controlReplacementButton = setupReplacementButton(title: "Контроль части", color: #colorLiteral(red: 0.1999511719, green: 0.1999512017, blue: 0.1999511719, alpha: 1))
        setupUIControlPreferences(element: currentReplacementButton, urgentReplacementButton, controlReplacementButton)
        
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        setupLayout()
        
    }
    
    
    // MARK: - Private methods
    
    private func setupReplacementButton(title: String, color: UIColor) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 12.5, weight: .medium)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = color
        button.layer.cornerRadius = 5
        
        button.addTarget(self, action: #selector(usernameButtonTapped), for: .touchUpInside)
        
        return button
    }
    
    
    // MARK: - Layout
    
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
    
    private func setupLayout() {
        [replacementButtonStackView,
         currentReplacementButton, urgentReplacementButton, controlReplacementButton
        ].forEach{
            view.addSubview( $0 )
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        [currentReplacementButton, urgentReplacementButton, controlReplacementButton].forEach {
            replacementButtonStackView.addArrangedSubview( $0 )
        }
        
        NSLayoutConstraint.activate([
            replacementButtonStackView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 10),
            replacementButtonStackView.heightAnchor.constraint(equalToConstant: 25),
            replacementButtonStackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            replacementButtonStackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
        ])
        
        urgentReplacementButton.widthAnchor.constraint(equalTo: currentReplacementButton.widthAnchor, multiplier: 0.875).isActive = true
        controlReplacementButton.widthAnchor.constraint(equalTo: currentReplacementButton.widthAnchor, multiplier: 0.85).isActive = true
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
    
    private func setupUIControlPreferences(element: UIControl...) {
        element.forEach {
            $0.layer.cornerRadius = 10
            $0.clipsToBounds = true
            $0.layer.masksToBounds = false
            
            $0.layer.shadowColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.2).cgColor
            $0.layer.shadowOpacity = 0.5
            $0.layer.shadowRadius = 2.5
            $0.layer.shadowOffset = CGSize(width: 0.0, height: 4.5)
        }
    }
    
    
    // MARK: - Button action methods
    
    @objc func usernameButtonTapped() {
        navigationController?.popViewController(animated: true)
    }
    
    
    @objc func addButtonTapped() {
        navigationController?.popViewController(animated: true)
    }
    
}

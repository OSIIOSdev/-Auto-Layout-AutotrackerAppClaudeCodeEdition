//
//  MainViewController.swift
//  AutotrackerApp
//
//  Created by OSIIOSdev on 22.05.2025.
//

import UIKit

final class MainViewController: UIViewController {

    let font = UIFont.systemFont(ofSize: 17, weight: .bold)
    
    // MARK: - Properties & UIElements
    
    private lazy var usernameButton = UIBarButtonItem(
        title: "UserName",
        style: .plain,
        target: self,
        action: #selector(usernameButtonTapped)
    )
    
    private lazy var infoButton = UIBarButtonItem(
        image: UIImage(systemName: "info.circle.fill"),
        style: .plain,
        target: self,
        action: #selector(infoButtonTapped)
    )
    
    private lazy var megaphoneButton = UIBarButtonItem(
        image: UIImage(systemName: "bell.circle.fill"),
        style: .plain,
        target: self,
        action: #selector(megaphoneButtonTapped)
    )
    
    private let carModelLabel: UILabel = {
        let label = UILabel()
        
        label.text = "Модель:"
        label.font = UIFont.systemFont(ofSize: 17, weight: .semibold)
        label.textColor = .lightGray
        label.textAlignment = .right
        
        return label
    }()
    
    private let vinLabel: UILabel = {
        let label = UILabel()
        
        label.text = "VIN:"
        label.font = UIFont.systemFont(ofSize: 17, weight: .semibold)
        label.textColor = .lightGray
        label.textAlignment = .right
        
        return label
    }()
    
    private let carSmallLogoImageView: UIImageView = {
        let imageView = UIImageView(image: UIImage(named: "AudiSmallLogoImage"))
        
        return imageView
    }()
    
    private let carModelDescriptionLabel: UILabel = {
        let label = UILabel()
        
        label.text = "AUDI Q8 45 TDI I"
        label.font = UIFont.systemFont(ofSize: 17, weight: .medium)
        label.textColor = .black
        
        return label
    }()
    
    private let vinDescriptionLabel: UILabel = {
        let label = UILabel()
        
        label.font = UIFont.systemFont(ofSize: 17, weight: .medium)
        label.textColor = .lightGray
        label.text = "AUDXXX4GX7K065650"
        
        return label
    }()
    
    private let carTranscriptionStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.distribution = .fill
        stackView.alignment = .fill
        stackView.spacing = 8
        
        return stackView
    }()
    
    private let labelStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.alignment = .trailing
        stackView.distribution = .fill
        stackView.spacing = 12
        
        return stackView
    }()
    
    private let descriptionModelStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.alignment = .fill
        stackView.distribution = .fill
        stackView.spacing = 5
        
        return stackView
    }()
    
    private let descriptionStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.alignment = .leading
        stackView.distribution = .fill
        stackView.spacing = 10
        
        return stackView
    }()
    
    private let carImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.image = UIImage(named: "AudiQ8Image")
        
        return imageView
    }()
    
    private lazy var detailsButton: UIButton = {
        let button = UIButton()
        button.backgroundColor = #colorLiteral(red: 0.9251590371, green: 0.8077479005, blue: 0.807875216, alpha: 1)
        button.layer.cornerRadius = 15
        button.clipsToBounds = true
        button.layer.masksToBounds = false
        
        button.layer.shadowColor = UIColor(red: 0, green: 0, blue: 0, alpha: 0.2).cgColor
        button.layer.borderColor = #colorLiteral(red: 0.7195892334, green: 0.3263344765, blue: 0.3162030578, alpha: 1)
        button.layer.borderWidth = 1.25
        button.layer.shadowOpacity = 0.5
        button.layer.shadowRadius = 2.5
        button.layer.shadowOffset = CGSize(width: 0.0, height: 4.5)
        
        button.addTarget(self, action: #selector(showDetails), for: .touchUpInside)
        
        return button
    }()
    
    private let partImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.image = UIImage(named: "UrgentOilFilterImage")
        
        return imageView
    }()
    
    private let partCustomerLogoImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.image = UIImage(named: "AudiSmallLogoImage")
        imageView.layer.cornerRadius = imageView.frame.width / 2
        imageView.clipsToBounds = true
        imageView.layer.masksToBounds = false
        
        return imageView
    }()
    
    private let partDescriptionStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.distribution = .fill
        stackView.spacing = 20
        
        return stackView
    }()
    
    private let partDescriptionFirstStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.distribution = .fill
        stackView.spacing = 2.5
        
        return stackView
    }()
    
    private let partDescriptionSecondStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.distribution = .fill
        stackView.spacing = 2.5
        
        return stackView
    }()
    
    private let partDescriptionLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        label.text = "Фильтр масляный"
        label.textColor = #colorLiteral(red: 0.7195892334, green: 0.3263344765, blue: 0.3162030578, alpha: 1)
        
        return label
    }()
    
    private let partVinLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 14, weight: .regular)
        label.text = "VAG 03C 115 561 H"
        label.textColor = #colorLiteral(red: 0.7195892334, green: 0.3263344765, blue: 0.3162030578, alpha: 1)
        
        return label
    }()
    
    private let partReplacementDateLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 14, weight: .bold)
        label.text = "Срок замены: 08.23"
        label.textColor = #colorLiteral(red: 0.7195892334, green: 0.3263344765, blue: 0.3162030578, alpha: 1)
        
        return label
    }()
    
    private let partReplacementStatusLabel: UILabel = {
        let label = UILabel()
        label.font = UIFont.systemFont(ofSize: 14, weight: .bold)
        label.text = "Срочная замена"
        label.textColor = #colorLiteral(red: 0.6860830188, green: 0.2489426434, blue: 0.2374865115, alpha: 1)
        
        return label
    }()
    
    private let spacingView: UIView = {
        let view = UIView()
        
        return view
    }()
    
    private let carLogoImageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFit
        imageView.image = UIImage(named: "AudiBackgroundLogoImage")
        
        return imageView
    }()
    
    private let mainMenuTableView: UITableView = {
        let tableView = UITableView()
        tableView.backgroundColor = .clear
        tableView.isScrollEnabled = false
        
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "Cell")
        
        return tableView
    }()
    
    private let menuTitles = ["Информация об автомобиле", "Инструкция к автомобилю", "Сроки замены автозапчастей",
                              "Записи и заметки", "История замены комплектующих", "Визитки и контакты"]
    
    private let menuIcons = ["InformationIconImage", "InstructionIconImage", "TimeIconImage",
                             "NoteIconImage", "HistoryIconImage", "CardIconImage"]
    

    // MARK: - View Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .white
        title = "Главная"

        setupTabBarAppearance()
        
        setupBarButtonColor(to: [usernameButton, infoButton, megaphoneButton], normal: #colorLiteral(red: 0.7195892334, green: 0.3263344765, blue: 0.3162030578, alpha: 1), highlighted: #colorLiteral(red: 1, green: 0.4662024975, blue: 0.4530211687, alpha: 1))
        setupBarButtonWeight()
        
        mainMenuTableView.dataSource = self
        mainMenuTableView.delegate = self
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        setupButtonDisplay()
        setupLayout()
    }
    
    
    // MARK: - Private methods
    
    private func setupButtonDisplay() {
        if view.frame.height < 870 {
            [detailsButton,
             partDescriptionStackView, partImageView].forEach { $0.isHidden = true }
            
            spacingView.topAnchor.constraint(equalTo: carImageView.bottomAnchor).isActive = true
        }
    }
    
    
    // MARK: - Layout
    
    private func setupLayout() {
        
        navigationItem.leftBarButtonItem = usernameButton
        navigationItem.rightBarButtonItems = [megaphoneButton, infoButton]
        
        [carTranscriptionStackView, labelStackView, descriptionModelStackView,
         carSmallLogoImageView, carImageView, spacingView, carLogoImageView,
         carModelLabel, vinLabel, carModelDescriptionLabel, vinDescriptionLabel,
         detailsButton,
         partDescriptionFirstStackView, partDescriptionSecondStackView, partDescriptionStackView,
         partImageView, partCustomerLogoImageView,
         partDescriptionLabel, partVinLabel, partReplacementDateLabel, partReplacementStatusLabel,
         mainMenuTableView
         ].forEach {
            view.addSubview( $0 )
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        [labelStackView, descriptionStackView].forEach {
            carTranscriptionStackView.addArrangedSubview( $0 )
        }
        
        [carModelLabel, vinLabel].forEach {
            labelStackView.addArrangedSubview( $0 )
        }
        
        [carSmallLogoImageView, carModelDescriptionLabel].forEach {
            descriptionModelStackView.addArrangedSubview( $0 )
        }
        
        [descriptionModelStackView, vinDescriptionLabel].forEach {
            descriptionStackView.addArrangedSubview( $0 )
        }
        
        [partDescriptionLabel, partVinLabel].forEach {
            partDescriptionFirstStackView.addArrangedSubview( $0 )
        }
        
        [partReplacementDateLabel, partReplacementStatusLabel].forEach {
            partDescriptionSecondStackView.addArrangedSubview( $0 )
        }
        
        [partImageView, partDescriptionFirstStackView, partDescriptionSecondStackView].forEach {
            partDescriptionStackView.addArrangedSubview( $0 )
        }
        
        NSLayoutConstraint.activate([
            carTranscriptionStackView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 10),
            carTranscriptionStackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            carTranscriptionStackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
        ])
        
        descriptionStackView.widthAnchor.constraint(equalTo: carTranscriptionStackView.widthAnchor, multiplier: 0.65).isActive = true
        
        NSLayoutConstraint.activate([
            carSmallLogoImageView.widthAnchor.constraint(equalToConstant: 25),
            carSmallLogoImageView.heightAnchor.constraint(equalToConstant: 25)
        ])
        
        NSLayoutConstraint.activate([
            carImageView.topAnchor.constraint(equalTo: carTranscriptionStackView.bottomAnchor, constant: 20),
            carImageView.heightAnchor.constraint(equalTo: carImageView.widthAnchor, multiplier: 0.475),
            carImageView.widthAnchor.constraint(equalToConstant: 275),
            carImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
        ])
        
        NSLayoutConstraint.activate([
            detailsButton.topAnchor.constraint(equalTo: carImageView.bottomAnchor, constant: 20),
            detailsButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            detailsButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            detailsButton.heightAnchor.constraint(equalToConstant: 75)
        ])
        
        NSLayoutConstraint.activate([
            partImageView.widthAnchor.constraint(equalToConstant: 30),
            partImageView.heightAnchor.constraint(equalToConstant: 40)
        ])
        
        NSLayoutConstraint.activate([
            partCustomerLogoImageView.widthAnchor.constraint(equalToConstant: 25),
            partCustomerLogoImageView.heightAnchor.constraint(equalToConstant: 25),
            partCustomerLogoImageView.centerXAnchor.constraint(equalTo: partImageView.centerXAnchor, constant: 15),
            partCustomerLogoImageView.centerYAnchor.constraint(equalTo: partImageView.centerYAnchor, constant: 15)
        ])
        
        NSLayoutConstraint.activate([
            partDescriptionStackView.centerXAnchor.constraint(equalTo: detailsButton.centerXAnchor),
            partDescriptionStackView.centerYAnchor.constraint(equalTo: detailsButton.centerYAnchor)
        ])
        
        NSLayoutConstraint.activate([
            spacingView.topAnchor.constraint(equalTo: detailsButton.bottomAnchor),
            spacingView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            spacingView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            spacingView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor)
        ])
        
        NSLayoutConstraint.activate([
            mainMenuTableView.topAnchor.constraint(equalTo: carLogoImageView.topAnchor, constant: 0),
            mainMenuTableView.leftAnchor.constraint(equalTo: view.leftAnchor, constant: 0),
            mainMenuTableView.rightAnchor.constraint(equalTo: view.rightAnchor, constant: -20),
            mainMenuTableView.bottomAnchor.constraint(equalTo: carLogoImageView.bottomAnchor, constant: 0)
        ])
        
        NSLayoutConstraint.activate([
            carLogoImageView.widthAnchor.constraint(equalTo: carLogoImageView.heightAnchor, multiplier: 1),
            carLogoImageView.widthAnchor.constraint(equalTo: spacingView.heightAnchor, multiplier: 0.85),
            carLogoImageView.centerXAnchor.constraint(equalTo: spacingView.centerXAnchor),
            carLogoImageView.centerYAnchor.constraint(equalTo: spacingView.centerYAnchor)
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
    }
    
    
    // MARK: - Button action methods
    
    @objc func usernameButtonTapped() { navigationController?.popViewController(animated: true) }
    
    @objc func infoButtonTapped() {  }

    @objc func megaphoneButtonTapped() {  }
    
    @objc func showDetails() {  }
}


extension MainViewController: UITableViewDataSource, UITableViewDelegate {
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "Cell", for: indexPath)
        cell.backgroundColor = .clear
        
        let backgroundColorView = UIView()
        backgroundColorView.backgroundColor = #colorLiteral(red: 0.9254901961, green: 0.8074828386, blue: 0.8097720742, alpha: 0.25)
        cell.selectedBackgroundView = backgroundColorView
        
        let arrowImage = UIImage(named: "ArrowIconImage")
        let checkmark  = UIImageView(frame:CGRect(x: 0, y: 0, width: 15, height: 15));
        checkmark.image = arrowImage
        cell.accessoryView = checkmark
        cell.imageView?.image = arrowImage
        
        var content = cell.defaultContentConfiguration()
        content.image = UIImage(named: "\(menuIcons[indexPath.row])")
        content.imageProperties.maximumSize = CGSize(width: 25, height: 25)
        content.text = "\(menuTitles[indexPath.row])"
        content.textProperties.font = .systemFont(ofSize: 17, weight: .regular)
        
        cell.contentConfiguration = content
        
        return cell
    }
    
    func tableView(_ tableView: UITableView, heightForRowAt indexPath: IndexPath) -> CGFloat {
        mainMenuTableView.frame.height / 6
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        tableView.deselectRow(at: indexPath, animated: true)
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        6
    }
}

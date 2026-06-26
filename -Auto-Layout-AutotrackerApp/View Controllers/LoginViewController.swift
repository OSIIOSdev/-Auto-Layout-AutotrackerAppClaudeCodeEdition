//
//  ViewController.swift
//  -Auto-Layout-AutotrackerApp
//
//  Created by OSIIOSdev on 21.05.2025.
//

import UIKit

final class LoginViewController: UIViewController {
    
    // MARK: - Properties & UIElements
    
    private let login = User.getUser().login
    private let password = User.getUser().password
    
    let detailsImageView: UIImageView = {
        let imageView = UIImageView(image: UIImage(named: "DetailsBackgroundImage"))
        
        imageView.contentMode = .scaleAspectFit
        
        return imageView
    }()
    
    let detailImageView: UIImageView = {
       let imageView = UIImageView(image: UIImage(named: "DetailBackgroundImage"))
        
        imageView.contentMode = .scaleAspectFit
        
        return imageView
    }()
    
    let logoImageView: UIImageView = {
        let imageView = UIImageView(image: UIImage(named: "AutotrackerLogoImage"))
        
        imageView.contentMode = .scaleAspectFit
        
        return imageView
    }()
    
    let loginLabel: UILabel = {
        let label = UILabel()
        
        label.text = "Логин:"
        label.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        label.textAlignment = .right
        
        return label
    }()
    
    let passwordLabel: UILabel = {
        let label = UILabel()
        
        label.text = "Пароль:"
        label.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        label.textAlignment = .right
        
        return label
    }()
    
    let loginTextField: UITextField = {
        let loginTextField = UITextField()
        
        loginTextField.placeholder = "Введите логин"
        loginTextField.borderStyle = .roundedRect
        
        return loginTextField
    }()

    let passwordTextField: UITextField = {
        let passwordTextField = UITextField()
        
        passwordTextField.placeholder = "Введите пароль"
        passwordTextField.isSecureTextEntry = true
        passwordTextField.borderStyle = .roundedRect
        
        return passwordTextField
    }()

    let textAreasStackView: UIStackView = {
        let stackView = UIStackView()
        
        stackView.axis = .horizontal
        stackView.distribution = .fill
        stackView.alignment = .fill
        stackView.spacing = 15
        
        return stackView
    }()
    
    let labelsStackView: UIStackView = {
        let stackView = UIStackView()
        
        stackView.axis = .vertical
        stackView.distribution = .fillEqually
        stackView.alignment = .trailing
        stackView.spacing = 20
        
        return stackView
    }()
    
    let textFieldsStackView: UIStackView = {
        let stackView = UIStackView()
        
        stackView.axis = .vertical
        stackView.distribution = .fillEqually
        stackView.alignment = .fill
        stackView.spacing = 15
        
        return stackView
    }()
    
    private lazy var loginButton: UIButton = {
        let button = UIButton(type: .system)
        button.addTarget(self, action: #selector(showTabBar), for: .touchUpInside)
        
        button.setTitle("Войти", for: .normal)
        button.backgroundColor = #colorLiteral(red: 0.9253495336, green: 0.8074828386, blue: 0.8097720742, alpha: 1)
        button.tintColor = #colorLiteral(red: 0.7195892334, green: 0.3263344765, blue: 0.3162030578, alpha: 1)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        button.layer.cornerRadius = 6
        
        return button
    }()
    
    let registerButton: UIButton = {
        let button = UIButton(type: .system)
        
        button.setTitle("Регистрация", for: .normal)
        button.backgroundColor = .black
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 18, weight: .semibold)
        button.layer.cornerRadius = 6
        
        return button
    }()
    
    let registerButtonStackView: UIStackView = {
        let stackView = UIStackView()
        
        stackView.axis = .vertical
        stackView.distribution = .fillEqually
        stackView.alignment = .fill
        stackView.spacing = 15
        
        return stackView
    }()
    
    let volkswagenLogoImageView: UIImageView = {
        let imageView = UIImageView()
        
        imageView.image = UIImage(named: "VolkswagenLogoImage")
        imageView.contentMode = .scaleAspectFit
        
        return imageView
    }()
    
    let bmwLogoImageView: UIImageView = {
        let imageView = UIImageView()
        
        imageView.image = UIImage(named: "BMWLogoImage")
        imageView.contentMode = .scaleAspectFit
        
        return imageView
    }()
    
    let audiLogoImageView: UIImageView = {
        let imageView = UIImageView()
        
        imageView.image = UIImage(named: "AudiLogoImage")
        imageView.contentMode = .scaleAspectFit
        
        return imageView
    }()
    
    let skodaLogoImageView: UIImageView = {
        let imageView = UIImageView()
        
        imageView.image = UIImage(named: "SkodaLogoImage")
        imageView.contentMode = .scaleAspectFit
        
        return imageView
    }()
    
    let volvoLogoImageView: UIImageView = {
        let imageView = UIImageView()
        
        imageView.image = UIImage(named: "VolvoLogoImage")
        imageView.contentMode = .scaleAspectFit
        
        return imageView
    }()
    
    let carsStackView: UIStackView = {
        let stackView = UIStackView()
        
        stackView.axis = .horizontal
        stackView.distribution = .fill
        stackView.alignment = .fill
        stackView.spacing = 15
        
        return stackView
    }()
    
    let forgotButton: UIButton = {
        let button = UIButton(type: .system)
        
        button.setTitle("Забыли логин или пароль?", for: .normal)
        button.tintColor = #colorLiteral(red: 0.7195892334, green: 0.3263344765, blue: 0.3162030578, alpha: 1)
        
        return button
    }()
    
    let supportButton: UIButton = {
        let button = UIButton(type: .system)
        
        button.setTitle("Связаться с поддержкой", for: .normal)
        button.tintColor = #colorLiteral(red: 0.7195892334, green: 0.3263344765, blue: 0.3162030578, alpha: 1)
        
        return button
    }()
    
    let supportButtonStackView: UIStackView = {
        let stackView = UIStackView()
        
        stackView.axis = .vertical
        stackView.distribution = .fill
        stackView.alignment = .fill
        stackView.spacing = 5
        
        return stackView
    }()
    
    
    // MARK: - View Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        view.backgroundColor = .white
        
        setupUIControlPreferences(element: loginTextField, passwordTextField,
                                  loginButton, registerButton)
        setupFontSettings()
    }
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        setupLayout()
    }
    
    
    // MARK: - Override methods
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        view.endEditing(true)
    }
    
    
    // MARK: - Layout
    
    private func setupLayout() {
        
        [detailsImageView, detailImageView, logoImageView, volkswagenLogoImageView, bmwLogoImageView, audiLogoImageView, skodaLogoImageView, volvoLogoImageView,
         loginLabel, passwordLabel, loginTextField, passwordTextField, loginButton, registerButton,
         textAreasStackView, labelsStackView, textFieldsStackView, registerButtonStackView, supportButtonStackView, carsStackView].forEach {
            view.addSubview( $0 )
            $0.translatesAutoresizingMaskIntoConstraints = false
        }
        
        [loginLabel, passwordLabel].forEach {
            labelsStackView.addArrangedSubview( $0 )
        }
        
        [loginTextField, passwordTextField].forEach {
            textFieldsStackView.addArrangedSubview( $0 )
        }
        
        [labelsStackView, textFieldsStackView].forEach {
            textAreasStackView.addArrangedSubview( $0 )
        }
        
        [loginButton, registerButton].forEach{
            registerButtonStackView.addArrangedSubview( $0 )
        }
        
        [volkswagenLogoImageView, bmwLogoImageView, audiLogoImageView, skodaLogoImageView, volvoLogoImageView].forEach {
            carsStackView.addArrangedSubview( $0 )
        }
        
        [forgotButton, supportButton].forEach {
            supportButtonStackView.addArrangedSubview( $0 )
        }
        
        NSLayoutConstraint.activate([
            detailsImageView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 0),
            detailsImageView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: 0),
            detailsImageView.topAnchor.constraint(equalTo: view.topAnchor, constant: 0),
            detailsImageView.heightAnchor.constraint(equalTo: detailsImageView.widthAnchor, multiplier: 0.2)
        ])
        
        NSLayoutConstraint.activate([
            detailImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            detailImageView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            detailImageView.heightAnchor.constraint(equalTo: detailImageView.widthAnchor, multiplier: 1),
            detailImageView.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.925)
        ])
        
        NSLayoutConstraint.activate([
            logoImageView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            logoImageView.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.6),
            logoImageView.heightAnchor.constraint(equalTo: logoImageView.widthAnchor, multiplier: 0.33),
            logoImageView.bottomAnchor.constraint(equalTo: textAreasStackView.topAnchor, constant: -10)
        ])
        
        NSLayoutConstraint.activate([
            textAreasStackView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            textAreasStackView.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -20),
            textAreasStackView.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.725),
            textAreasStackView.heightAnchor.constraint(equalToConstant: 100)
        ])
        
        textFieldsStackView.widthAnchor.constraint(equalTo: textAreasStackView.widthAnchor, multiplier: 0.65).isActive = true
        
        NSLayoutConstraint.activate([
            registerButtonStackView.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.475),
            registerButtonStackView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            registerButtonStackView.heightAnchor.constraint(equalToConstant: 100),
            registerButtonStackView.topAnchor.constraint(equalTo: textAreasStackView.bottomAnchor, constant: 25)
        ])
        
        NSLayoutConstraint.activate([
            carsStackView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            carsStackView.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.85),
            carsStackView.bottomAnchor.constraint(equalTo: supportButtonStackView.topAnchor, constant: -20),
            volkswagenLogoImageView.widthAnchor.constraint(equalTo: volkswagenLogoImageView.heightAnchor, multiplier: 1),
            bmwLogoImageView.widthAnchor.constraint(equalTo: volkswagenLogoImageView.widthAnchor, multiplier: 1),
            bmwLogoImageView.heightAnchor.constraint(equalTo: volkswagenLogoImageView.heightAnchor, multiplier: 1),
            audiLogoImageView.widthAnchor.constraint(equalTo: bmwLogoImageView.widthAnchor, multiplier: 1),
            audiLogoImageView.heightAnchor.constraint(equalTo: bmwLogoImageView.heightAnchor, multiplier: 1),
            skodaLogoImageView.widthAnchor.constraint(equalTo: audiLogoImageView.widthAnchor, multiplier: 1),
            skodaLogoImageView.heightAnchor.constraint(equalTo: audiLogoImageView.heightAnchor, multiplier: 1),
            volvoLogoImageView.widthAnchor.constraint(equalTo: skodaLogoImageView.widthAnchor, multiplier: 1),
            volvoLogoImageView.heightAnchor.constraint(equalTo: skodaLogoImageView.heightAnchor, multiplier: 1)
        ])
        
        NSLayoutConstraint.activate([
            supportButtonStackView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            supportButtonStackView.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -50)
        ])
    }
    
    
    // MARK: - UIElements graphic preferences
    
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
    
    
    // MARK: - UIElements font preferences
    
    private func setupFontSettings() {
        setupLabelFontSettings(labels: loginLabel, passwordLabel,
                             fontSize: 18, fontFamily: "TTNorms-Medium")
        
        setupButtonFontSettings(buttons: loginButton, registerButton, forgotButton, supportButton,
                              fontSize: 18, fontFamily: "TTNorms-Medium")
        
        setupTextFieldFontSettings(textFields: loginTextField, passwordTextField,
                                   fontSize: 18, fontFamily: "TTNorms-Medium")
    }
    
    private func setupLabelFontSettings(labels: UILabel..., fontSize: CGFloat, fontFamily: String) {
        labels.forEach {
            $0.font = UIFont(name: fontFamily, size: fontSize)
        }
    }
    
    private func setupButtonFontSettings(buttons: UIButton..., fontSize: CGFloat, fontFamily: String) {
        buttons.forEach {
            $0.titleLabel?.font = UIFont(name: fontFamily, size: fontSize)
        }
    }
    
    private func setupTextFieldFontSettings(textFields: UITextField..., fontSize: CGFloat, fontFamily: String) {
        textFields.forEach {
            $0.font = UIFont(name: fontFamily, size: fontSize)
        }
    }
    
    
    // MARK: - Private methods
    
    @objc func showTabBar() {
        
        guard loginTextField.text == login, passwordTextField.text == password else {
            getAlertController(title: "Неверно введены данные пользователя",
                               message: "Введите корректные данные пользователя и повторите попытку")
            
            passwordTextField.text = ""
            
            return
        }
        
        let tabBarController = MainTabBarController()
        tabBarController.modalPresentationStyle = .fullScreen
        tabBarController.preferredTransition = .crossDissolve
        present(tabBarController, animated: true)
    }
    
    private func getAlertController(title: String, message: String, textField: UITextField? = nil) {
        let alertController = UIAlertController(title: title, message: message, preferredStyle: .alert)
        let okAction = UIAlertAction(title: "OK", style: .default) { _ in
            textField?.text = ""
        }
        alertController.addAction(okAction)
        
        present(alertController, animated: true)
    }
}


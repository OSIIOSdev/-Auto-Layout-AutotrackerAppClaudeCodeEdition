//
//  MainTabBarController.swift
//  AutotrackerApp
//
//  Created by OSIIOSdev on 24.05.2025.
//

import UIKit

final class MainTabBarController: UITabBarController {

    // MARK: - View Lifecycle
    
    override func viewDidLoad() {
        super.viewDidLoad()

        let mainViewController = UINavigationController(rootViewController: MainViewController())
        mainViewController.tabBarItem = UITabBarItem(title: "Главная", image: UIImage(systemName: "house"), tag: 0)

        let garageViewController = UINavigationController(rootViewController: GarageViewController())
        garageViewController.tabBarItem = UITabBarItem(title: "Гараж", image: UIImage(systemName: "car"), tag: 1)
        
        let calendarViewController = UINavigationController(rootViewController: CalendarViewController())
        calendarViewController.tabBarItem = UITabBarItem(title: "Календарь", image: UIImage(systemName: "calendar"), tag: 2)
        
        let serviceViewController = UINavigationController(rootViewController: ServiceViewController())
        serviceViewController.tabBarItem = UITabBarItem(title: "Сервис", image: UIImage(systemName: "wrench"), tag: 3)
        
        let profileViewController = UINavigationController(rootViewController: ProfileViewController())
        profileViewController.tabBarItem = UITabBarItem(title: "Профиль", image: UIImage(systemName: "person"), tag: 4)

        viewControllers = [mainViewController, garageViewController, calendarViewController, serviceViewController, profileViewController]
        
        setupTabBarAppearance()
        addTabBarTopBorder()
    }
    
    
    // MARK: - Private Methods
    
    private func setupTabBarAppearance() {
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        appearance.backgroundColor = .white

        appearance.stackedLayoutAppearance.normal.iconColor = .lightGray
        appearance.stackedLayoutAppearance.selected.iconColor = .black
        
        appearance.stackedLayoutAppearance.normal.titleTextAttributes = [.foregroundColor: UIColor.lightGray]
        appearance.stackedLayoutAppearance.selected.titleTextAttributes = [.foregroundColor: UIColor.black]

        tabBar.standardAppearance = appearance
        tabBar.scrollEdgeAppearance = appearance
    }
    
    private func addTabBarTopBorder() {
        let border = UIView()
        border.backgroundColor = .lightGray
        border.translatesAutoresizingMaskIntoConstraints = false
        tabBar.addSubview(border)

        NSLayoutConstraint.activate([
            border.topAnchor.constraint(equalTo: tabBar.topAnchor),
            border.leadingAnchor.constraint(equalTo: tabBar.leadingAnchor),
            border.trailingAnchor.constraint(equalTo: tabBar.trailingAnchor),
            border.heightAnchor.constraint(equalToConstant: 1.25)
        ])
    }
}

//
//  FitnessGymAppApp.swift
//  FitnessGymApp
//
//  Created by Ceren Mutlu on 20.08.2025.
//

import SwiftUI

@main
struct FitnessGymAppApp: App {
    var body: some Scene {
        WindowGroup {
            NavigationView{
                OnBoardingScreen()
                
            }
            .navigationViewStyle(.stack)
        }
    }
}

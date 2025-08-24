//
//  OnboardingPage.swift
//  FeatureOnboarding
//
//  Created by zeekands on 06/07/25.
//


import SwiftUI

public struct OnboardingPage {
  public let imageName: String
  public let title: String
  public let description: String

  public init(imageName: String, title: String, description: String) {
    self.imageName = imageName
    self.title = title
    self.description = description
  }
}

struct OnboardingPageView: View {
  let page: OnboardingPage

  var body: some View {
    VStack(spacing: 32) {
      Spacer()
      Image(systemName: page.imageName)
        .resizable()
        .scaledToFit()
        .frame(height: 180)
        .foregroundColor(.accentColor)
      Text(page.title)
        .font(.largeTitle)
        .fontWeight(.bold)
        .multilineTextAlignment(.center)
      Text(page.description)
        .font(.title3)
        .multilineTextAlignment(.center)
        .foregroundColor(.secondary)
      Spacer()
    }
    .padding()
  }
}

// Untuk kebutuhan ForEach di OnboardingView
extension OnboardingPage: Identifiable {
  public var id: String { title }
}

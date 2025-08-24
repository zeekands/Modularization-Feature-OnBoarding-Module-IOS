//
//  OnboardingViewModel.swift
//  FeatureOnboarding
//
//  Created by zeekands on 06/07/25.
//
import SwiftUI
import SharedDomain

public final class OnboardingViewModel: ObservableObject {
  @Published var currentPage: Int = 0
  let pages: [OnboardingPage]
  private let onFinish: () -> Void
  private let onboardingService: OnboardingPersistenceService
  
  public init(pages: [OnboardingPage], onFinish: @escaping () -> Void, onboardingService: OnboardingPersistenceService) {
    self.pages = pages
    self.onFinish = onFinish
    self.onboardingService = onboardingService
  }
  
  public func finishOnboarding() {
    onboardingService.markOnboardingAsSeen()
    onFinish()
  }
}

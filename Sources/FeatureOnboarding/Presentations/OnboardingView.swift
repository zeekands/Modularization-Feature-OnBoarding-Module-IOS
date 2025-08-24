import SwiftUI

public struct OnboardingView: View {
  @ObservedObject var viewModel: OnboardingViewModel
  
  public init(viewModel: OnboardingViewModel) {
    self.viewModel = viewModel
  }
  
  public var body: some View {
    TabView(selection: $viewModel.currentPage) {
      ForEach(Array(viewModel.pages.enumerated()), id: \.element.id) { index, page in
        OnboardingPageView(page: page)
          .tag(index)
      }
    }
    .tabViewStyle(PageTabViewStyle())
    .indexViewStyle(PageIndexViewStyle(backgroundDisplayMode: .always))
    .ignoresSafeArea()
    .overlay(
      VStack {
        Spacer()
        Button(action: {
          if viewModel.currentPage == viewModel.pages.count - 1 {
            viewModel.finishOnboarding()
          } else {
            viewModel.currentPage += 1
          }
        }) {
          Text(viewModel.currentPage == viewModel.pages.count - 1 ? "Get Started" : "Next")
            .bold()
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color.accentColor)
            .foregroundColor(.white)
            .cornerRadius(12)
            .padding(.horizontal, 32)
            .padding(.bottom, 48)
        }
      }
    )
  }
}

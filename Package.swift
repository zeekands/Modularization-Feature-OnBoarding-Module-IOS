// swift-tools-version: 6.1
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
  name: "FeatureOnboarding",
  platforms: [.iOS(.v17)],
  products: [
    // Products define the executables and libraries a package produces, making them visible to other packages.
    .library(
      name: "FeatureOnboarding",
      targets: ["FeatureOnboarding"]),
  ],
  dependencies: [
    .package(name: "SharedDomainPkg",
        url: "https://github.com/zeekands/Modularization-Domain-Module-IOS.git",
        branch: "main"),
    .package(name: "SharedUIPkg",
        url: "https://github.com/zeekands/Modularization-UI-Module-IOS.git",
        branch: "main"),
  ],
  targets: [
    // Targets are the basic building blocks of a package, defining a module or a test suite.
    // Targets can depend on other targets in this package and products from dependencies.
    .target(
      name: "FeatureOnboarding",
      dependencies: [
        .product(name: "SharedDomain", package: "SharedDomainPkg"),
        .product(name: "SharedUI", package: "SharedUIPkg"),
      ]),
    .testTarget(
      name: "FeatureOnboardingTests",
      dependencies: ["FeatureOnboarding"]
    ),
  ]
)

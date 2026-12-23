// swift-tools-version: 6.0

import Foundation
import PackageDescription

let package = Package(
  name: "ReactNativeFs",
  platforms: [.iOS("15.1")],
  products: [
    .library(name: "ReactNativeFs", targets: ["ReactNativeFs"]),
  ],
  dependencies: [
    .package(name: "ReactNative", path: "../../../../xcframeworks"),
    .package(name: "React-GeneratedCode", path: "../../../ios"),
  ],
  targets: [
    .target(
      name: "ReactNativeFs",
      dependencies: [
        .product(name: "ReactHeaders", package: "ReactNative"),
        .product(name: "ReactNativeHeaders", package: "ReactNative"),
        .product(name: "ReactNativeDependenciesHeaders", package: "ReactNative"),
        .product(name: "ReactAppHeaders", package: "React-GeneratedCode"),
      ],
      path: ".",
      exclude: ["example", "node_modules"].filter {
        FileManager.default.fileExists(atPath: "\(Context.packageDirectory)/\($0)")
      },
      sources: ["ios"],
      publicHeadersPath: "ios",
      cSettings: [
        .define("RCT_NEW_ARCH_ENABLED", to: "1"),
        .headerSearchPath("ios"),
        .headerSearchPath("."),
        .unsafeFlags(["-include", "react-native-spm-prefix.h"]),
      ],
      cxxSettings: [
        .define("RCT_NEW_ARCH_ENABLED", to: "1"),
        .headerSearchPath("ios"),
        .headerSearchPath("."),
        .unsafeFlags(["-include", "react-native-spm-prefix.h"]),
        .define("DEBUG", .when(configuration: .debug)),
        .define("NDEBUG", .when(configuration: .release)),
      ],
      linkerSettings: [
        .linkedFramework("AVFoundation"),
        .linkedFramework("Photos"),
        .linkedFramework("UniformTypeIdentifiers"),
        .linkedFramework("UIKit"),
        .linkedFramework("Foundation"),
        .linkedFramework("CoreGraphics"),
        .linkedFramework("AVFoundation"),
      ]
    ),
  ],
  cxxLanguageStandard: .cxx20
)

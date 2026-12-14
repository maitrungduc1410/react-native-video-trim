// swift-tools-version: 6.0
import PackageDescription

// Swift Package Manager support for React Native's SwiftPM autolinking
// (react-native >= 0.87). CocoaPods users are unaffected; see VideoTrim.podspec.
//
// The React Native packages are resolved by the autolinker relative to
// ios/build/generated/autolinking/libs/VideoTrim in the app.
//
// SwiftPM can't compile Swift and Objective-C++ in one target, so the sources are
// split: VideoTrimSwift (the Swift code) and VideoTrim (the TurboModule in
// VideoTrim.mm, which calls into VideoTrimSwift through ios/swiftpm/include).

// The FFmpegKit package, like FFMPEGKIT_PACKAGE for `pod install`. SwiftPM reads it
// when it resolves packages, so set it in the environment of `react-native spm`,
// `run-ios` or Xcode (e.g. open Xcode with `xed ios` from that shell).
let ffmpegKitPackages = ["min", "https", "audio", "video", "full"]
let ffmpegKitPackage = Context.environment["FFMPEGKIT_PACKAGE"] ?? "min"
guard ffmpegKitPackages.contains(ffmpegKitPackage) else {
    fatalError("FFMPEGKIT_PACKAGE must be one of \(ffmpegKitPackages.joined(separator: ", ")), got '\(ffmpegKitPackage)'")
}
let ffmpegKit = "ffmpeg-kit-spm-\(ffmpegKitPackage)"

let reactHeaders: [Target.Dependency] = [
    .product(name: "ReactHeaders", package: "ReactNative"),
    .product(name: "ReactNativeHeaders", package: "ReactNative"),
    .product(name: "ReactNativeDependenciesHeaders", package: "ReactNative"),
    .product(name: "ReactAppHeaders", package: "React-GeneratedCode"),
]

let package = Package(
    name: "VideoTrim",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "VideoTrim", targets: ["VideoTrim"]),
    ],
    dependencies: [
        .package(name: "ReactNative", path: "../../../../xcframeworks"),
        .package(name: "React-GeneratedCode", path: "../../../ios"),
        // Same version range as the podspec (~> 6.0.6).
        .package(url: "https://github.com/maitrungduc1410/\(ffmpegKit)", .upToNextMinor(from: "6.0.6")),
    ],
    targets: [
        .target(
            name: "VideoTrimSwift",
            dependencies: reactHeaders + [
                .product(name: "FFmpegKit", package: ffmpegKit),
            ],
            path: "ios",
            exclude: ["VideoTrim.mm", "VideoTrim-Bridging-Header.h", "swiftpm"]
        ),
        .target(
            name: "VideoTrim",
            dependencies: reactHeaders + ["VideoTrimSwift"],
            path: "ios",
            sources: ["VideoTrim.mm"],
            publicHeadersPath: "swiftpm/include",
            cxxSettings: [
                // what install_modules_dependencies adds under CocoaPods
                .define("RCT_NEW_ARCH_ENABLED", to: "1"),
                // VideoTrim.mm imports ios/swiftpm/include instead of VideoTrim-Swift.h
                .define("VIDEO_TRIM_SWIFTPM"),
                // match the prebuilt React.framework's C++ ABI
                .define("DEBUG", .when(configuration: .debug)),
                .define("NDEBUG", .when(configuration: .release)),
            ]
        ),
    ],
    swiftLanguageModes: [.v5],
    cxxLanguageStandard: .cxx20
)

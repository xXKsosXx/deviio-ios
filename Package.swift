// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "Deviio",
    platforms: [.iOS(.v16)],
    dependencies: [
        .package(url: "https://github.com/supabase/supabase-swift", from: "2.0.0"),
    ],
    targets: [
        .executableTarget(
            name: "Deviio",
            dependencies: [
                .product(name: "Supabase", package: "supabase-swift"),
            ],
            path: "Deviio"
        ),
    ]
)

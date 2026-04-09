// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
	name: "Microcosm",
	platforms: [.iOS(.v16), .macOS(.v15)],
	products: [
		// Products define the executables and libraries a package produces, making them visible to other packages.
		.library(
			name: "Microcosm",
			targets: ["Microcosm"]
		)
	],
	dependencies: [
		.package(
			url: "https://github.com/nnabeyang/AtprotoTypes.git",
			revision: "dd7c8cb6597d343b91c52a24b991e6cb647a7945"
		),
		.package(
			url: "https://github.com/germ-network/GermConvenience.git",
			from: "0.1.0"
		),
		.package(
			url: "https://github.com/nnabeyang/AtprotoClient.git",
			revision: "a388bd26fbb922689f794318d70c7f890dba8bab"
		),
		.package(url: "https://github.com/apple/swift-http-types.git", from: "1.5.1"),
	],
	targets: [
		// Targets are the basic building blocks of a package, defining a module or a test suite.
		// Targets can depend on other targets in this package and products from dependencies.
		.target(
			name: "Microcosm",
			dependencies: [
				"AtprotoTypes",
				"AtprotoClient",
				"GermConvenience",
				.product(name: "HTTPTypes", package: "swift-http-types"),
			]
		),
		.testTarget(
			name: "MicrocosmTests",
			dependencies: ["Microcosm"]
		),
	]
)

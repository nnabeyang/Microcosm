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
			revision: "7493c7d420d89f04e4cbdad0aee1719201891d46"
		),
		.package(
			url: "https://github.com/nnabeyang/GermConvenience.git",
			revision: "2d26051414ad5e876745ec1caee14aaece55a41e"
		),
		.package(
			url: "https://github.com/nnabeyang/AtprotoClient.git",
			revision: "b0507ac307053356d2814ee1bb8d51944a3ec889"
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

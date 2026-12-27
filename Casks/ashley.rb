cask "ashley" do
	name "Ashley"
	desc "My beloved bluey assistant"
	homepage "https://github.com/balthild/ashley"

	version "0.3.3"
	sha256 "be430e08e820358eb2c29ab33240ad078547ff2384fcc2e21808329a256c1a6e"
	url "https://github.com/balthild/ashley/releases/download/v#{version}/Ashley-v#{version}.dmg"

	depends_on arch: :arm64
	depends_on macos: :sequoia

	app "Ashley.app"

	preflight_steps do
		run "xattr", args: [
			"-rd", "com.apple.quarantine",
			"{{staged_path}}/Ashley.app",
		]
	end
end

cask "ashley" do
	name "Ashley"
	desc "My beloved bluey assistant"
	homepage "https://github.com/balthild/ashley"

	version "0.3.4"
	sha256 "756afc5394faad0aae30fb2ceec8a9e72b9c11e4c26b49f5e6cf1ad9728adf83"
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

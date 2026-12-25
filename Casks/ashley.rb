cask "ashley" do
	name "Ashley"
	desc "My beloved bluey assistant"
	homepage "https://github.com/balthild/ashley"

	version "0.2.2"
	sha256 "8faaef6ab2df4240dddf5cc80f59d1932187fbd344c5b1c71f8449cd5d756dd4"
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

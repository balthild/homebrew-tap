cask "ashley" do
	name "Ashley"
	desc "My beloved bluey assistant"
	homepage "https://github.com/balthild/ashley"

	version "0.4.6"
	sha256 "23490c89fe3489ced22f3cc7736fff4820a4faa02876d329a0893aabcc3a09ee"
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

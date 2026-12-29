cask "ashley" do
	name "Ashley"
	desc "My beloved bluey assistant"
	homepage "https://github.com/balthild/ashley"

	version "0.4.3"
	sha256 "ebc972842a9bbcaf103af239e90ba4d5cc352cf4477f2461e3abf2a413b3f121"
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
